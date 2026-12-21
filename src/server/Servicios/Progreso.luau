--!strict
-- Da experiencia y sube de nivel. Avisa al cliente de cada cambio.

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local DatosJugador = require(script.Parent.DatosJugador)
local Progresion = require(ReplicatedStorage.Compartido.Config.Progresion)
local Razas = require(ReplicatedStorage.Compartido.Config.Razas)

local Remotos = ReplicatedStorage:WaitForChild("Remotos")
local DatosActualizados = Remotos:WaitForChild("DatosActualizados") :: RemoteEvent

local Progreso = {}

-- Manda al cliente lo que necesita mostrar en pantalla.
function Progreso.enviarAlCliente(jugador: Player)
	local datos = DatosJugador.obtener(jugador)
	if not datos then
		return
	end
	DatosActualizados:FireClient(jugador, {
		nivel = datos.nivel,
		xp = datos.xp,
		xpParaSubir = Progresion.xpParaSubir(datos.nivel),
		cobre = datos.cobre,
	})
end

function Progreso.darXP(jugador: Player, cantidad: number)
	local datos = DatosJugador.obtener(jugador)
	if not datos or cantidad <= 0 then
		return
	end

	local raza = datos.raza and Razas[datos.raza]
	if raza then
		cantidad = math.floor(cantidad * raza.multXP)
	end

	datos.xp += cantidad
	while datos.nivel < Progresion.NIVEL_MAXIMO and datos.xp >= Progresion.xpParaSubir(datos.nivel) do
		datos.xp -= Progresion.xpParaSubir(datos.nivel)
		datos.nivel += 1
		print(string.format("[Progreso] ¡%s subió al nivel %d!", jugador.Name, datos.nivel))
	end
	if datos.nivel >= Progresion.NIVEL_MAXIMO then
		datos.xp = 0
	end

	Progreso.enviarAlCliente(jugador)
end

return Progreso
