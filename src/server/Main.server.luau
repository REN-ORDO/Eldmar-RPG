-- Punto de entrada del servidor. Roblox lo ejecuta solo al darle Play.
-- Aquí arrancamos cada sistema en orden.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

local Servicios = script.Parent.Servicios
local DatosJugador = require(Servicios.DatosJugador)
local Progreso = require(Servicios.Progreso)

print("[Servidor] ¡Hola desde Eldmar! El código de Rojo está funcionando ✔")

DatosJugador.iniciar()

-- Cuando los datos de un jugador están listos, se los mandamos a su pantalla.
local function alEntrar(jugador: Player)
	if DatosJugador.esperar(jugador) then
		Progreso.enviarAlCliente(jugador)
	end
end
Players.PlayerAdded:Connect(alEntrar)
for _, jugador in Players:GetPlayers() do
	task.spawn(alEntrar, jugador)
end

-- Solo para probar en Studio: el cliente pide XP con la tecla K.
-- En el juego publicado esto no hace nada, así nadie puede hacer trampa.
local PedirXPDePrueba = ReplicatedStorage.Remotos.PedirXPDePrueba :: RemoteEvent
local ultimoPedido: { [Player]: number } = {}

PedirXPDePrueba.OnServerEvent:Connect(function(jugador: Player)
	if not RunService:IsStudio() then
		return
	end
	-- Límite de 1 pedido cada 0,2 s: el servidor nunca confía en el cliente.
	local ahora = os.clock()
	if ultimoPedido[jugador] and ahora - ultimoPedido[jugador] < 0.2 then
		return
	end
	ultimoPedido[jugador] = ahora
	Progreso.darXP(jugador, 40)
end)

Players.PlayerRemoving:Connect(function(jugador)
	ultimoPedido[jugador] = nil
end)
