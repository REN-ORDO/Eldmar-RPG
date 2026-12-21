--!strict
-- Guarda y carga los datos de cada jugador con DataStoreService.
--
-- Cómo funciona:
--   1. Cuando un jugador entra, cargamos sus datos (con reintentos si Roblox falla).
--   2. Mientras juega, los datos viven en memoria (en la tabla `sesiones`).
--   3. Guardamos cada 2 minutos, cuando sale y cuando el servidor se apaga.
--
-- En Studio solo funciona si activas "Enable Studio Access to API Services"
-- (ver README). Si no, el juego sigue andando pero sin guardar, y lo avisa en Salida.

local DataStoreService = game:GetService("DataStoreService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local NOMBRE_ALMACEN = "DatosJugador_v1" -- cambia la versión solo si quieres empezar de cero
local INTERVALO_AUTOGUARDADO = 120 -- segundos
local INTENTOS = 3

export type Datos = {
	version: number,
	nivel: number,
	xp: number,
	cobre: number,
	raza: string?,
	clase: string?, -- nil hasta el nivel 16
	inventario: { [string]: number }, -- objeto -> cantidad
	misiones: { [string]: number }, -- misión -> paso actual
	maestria: { [string]: number }, -- habilidad -> usos
}

local function datosNuevos(): Datos
	return {
		version = 1,
		nivel = 1,
		xp = 0,
		cobre = 0,
		raza = nil,
		clase = nil,
		inventario = {},
		misiones = {},
		maestria = {},
	}
end

-- Rellena campos que falten (por ejemplo, si agregamos uno nuevo en una actualización).
local function completarDatos(guardados: any): Datos
	local datos = datosNuevos()
	if typeof(guardados) == "table" then
		for clave, valor in guardados do
			(datos :: any)[clave] = valor
		end
	end
	return datos
end

local DatosJugador = {}

local almacen: DataStore? = nil
local guardadoActivo = false
local sesiones: { [Player]: Datos } = {}

-- Intenta algo varias veces, esperando un poco más cada vez.
local function conReintentos<T>(descripcion: string, funcion: () -> T): (boolean, T | string)
	local ultimoError: any = nil
	for intento = 1, INTENTOS do
		local ok, resultado = pcall(funcion)
		if ok then
			return true, resultado
		end
		ultimoError = resultado
		warn(string.format("[Datos] %s falló (intento %d/%d): %s", descripcion, intento, INTENTOS, tostring(resultado)))
		task.wait(intento * 2)
	end
	return false, tostring(ultimoError)
end

local function clave(jugador: Player): string
	return "jugador_" .. jugador.UserId
end

function DatosJugador.iniciar()
	local ok, resultado = pcall(function()
		local a = DataStoreService:GetDataStore(NOMBRE_ALMACEN)
		-- Lectura de prueba: en Studio sin acceso a API esto falla al instante.
		a:GetAsync("prueba_conexion")
		return a
	end)

	if ok then
		almacen = resultado
		guardadoActivo = true
		print("[Datos] Guardado activado ✔")
	else
		warn("[Datos] No se puede guardar: " .. tostring(resultado))
		if RunService:IsStudio() then
			warn("[Datos] En Studio: Archivo > Configuración del juego > Seguridad > activa 'Enable Studio Access to API Services'. Mientras tanto, los datos se pierden al salir.")
		end
	end

	Players.PlayerAdded:Connect(DatosJugador.cargar)
	Players.PlayerRemoving:Connect(function(jugador)
		DatosJugador.guardar(jugador)
		sesiones[jugador] = nil
	end)
	-- Jugadores que entraron antes de que corriera este script (pasa en Studio).
	for _, jugador in Players:GetPlayers() do
		task.spawn(DatosJugador.cargar, jugador)
	end

	-- Autoguardado
	task.spawn(function()
		while true do
			task.wait(INTERVALO_AUTOGUARDADO)
			for jugador in sesiones do
				task.spawn(DatosJugador.guardar, jugador)
			end
		end
	end)

	-- Cuando el servidor se apaga, guardar a todos antes de cerrar.
	game:BindToClose(function()
		local pendientes = 0
		for jugador in sesiones do
			pendientes += 1
			task.spawn(function()
				DatosJugador.guardar(jugador)
				pendientes -= 1
			end)
		end
		while pendientes > 0 do
			task.wait(0.1)
		end
	end)
end

function DatosJugador.cargar(jugador: Player)
	if sesiones[jugador] then
		return
	end

	local datos: Datos
	if guardadoActivo and almacen then
		local tienda = almacen
		local ok, resultado = conReintentos("Cargar " .. jugador.Name, function()
			return tienda:GetAsync(clave(jugador))
		end)
		if not ok then
			-- Si no pudimos leer, es mejor sacarlo que arriesgar a sobrescribir su progreso.
			jugador:Kick("No pudimos cargar tu progreso. Vuelve a entrar en un momento.")
			return
		end
		datos = completarDatos(resultado)
	else
		datos = datosNuevos()
	end

	-- El jugador pudo haber salido mientras cargábamos.
	if jugador.Parent ~= Players then
		return
	end
	sesiones[jugador] = datos
	print(string.format("[Datos] %s cargado: nivel %d, %d XP, %d cobre", jugador.Name, datos.nivel, datos.xp, datos.cobre))
end

function DatosJugador.guardar(jugador: Player)
	local datos = sesiones[jugador]
	if not datos or not guardadoActivo or not almacen then
		return
	end
	local tienda = almacen
	local ok = conReintentos("Guardar " .. jugador.Name, function()
		tienda:UpdateAsync(clave(jugador), function()
			return datos
		end)
		return true
	end)
	if ok then
		print("[Datos] Guardado " .. jugador.Name)
	end
end

-- Devuelve los datos en memoria del jugador (o nil si aún no cargaron).
function DatosJugador.obtener(jugador: Player): Datos?
	return sesiones[jugador]
end

-- Espera hasta que los datos del jugador estén cargados (máximo 15 s).
function DatosJugador.esperar(jugador: Player): Datos?
	local inicio = os.clock()
	while not sesiones[jugador] and jugador.Parent == Players and os.clock() - inicio < 15 do
		task.wait(0.1)
	end
	return sesiones[jugador]
end

return DatosJugador
