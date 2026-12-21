-- Punto de entrada del cliente (corre en la computadora de cada jugador).
-- Por ahora solo escucha los datos del servidor y los muestra en Salida y en pantalla.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local ContextActionService = game:GetService("ContextActionService")

local jugador = Players.LocalPlayer
local Remotos = ReplicatedStorage:WaitForChild("Remotos")
local DatosActualizados = Remotos:WaitForChild("DatosActualizados") :: RemoteEvent
local PedirXPDePrueba = Remotos:WaitForChild("PedirXPDePrueba") :: RemoteEvent

print("[Cliente] ¡Hola, " .. jugador.Name .. "! El cliente está funcionando ✔")

-- Un texto sencillo arriba a la izquierda. Más adelante lo reemplaza la interfaz real.
local pantalla = Instance.new("ScreenGui")
pantalla.Name = "PruebaNivel"
pantalla.ResetOnSpawn = false

local etiqueta = Instance.new("TextLabel")
etiqueta.Size = UDim2.fromOffset(320, 60)
etiqueta.Position = UDim2.fromOffset(12, 12)
etiqueta.BackgroundTransparency = 0.3
etiqueta.BackgroundColor3 = Color3.fromRGB(40, 28, 18)
etiqueta.TextColor3 = Color3.fromRGB(255, 230, 180)
etiqueta.Font = Enum.Font.GothamBold
etiqueta.TextScaled = true
etiqueta.Text = "Cargando datos..."
etiqueta.Parent = pantalla
pantalla.Parent = jugador:WaitForChild("PlayerGui")

DatosActualizados.OnClientEvent:Connect(function(datos)
	local texto = string.format("Nivel %d · %d/%d XP · %d cobre", datos.nivel, datos.xp, datos.xpParaSubir, datos.cobre)
	etiqueta.Text = texto
	print("[Cliente] " .. texto)
end)

-- Tecla K (solo en Studio): pide 40 XP de prueba para ver la subida de nivel y el guardado.
if RunService:IsStudio() then
	ContextActionService:BindAction("XPDePrueba", function(_, estado)
		if estado == Enum.UserInputState.Begin then
			PedirXPDePrueba:FireServer()
		end
		return Enum.ContextActionResult.Sink
	end, false, Enum.KeyCode.K)
	print("[Cliente] Modo prueba: pulsa K para ganar 40 XP")
end
