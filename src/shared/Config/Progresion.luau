--!strict
-- Curva de experiencia y estadísticas por nivel (ver "Progresión y economía" en el diseño de la v0).
-- Todo es un punto de partida para ajustar en pruebas.

local Progresion = {}

Progresion.NIVEL_MAXIMO = 25
Progresion.NIVEL_ELEGIR_CLASE = 16

-- Estadísticas: valor en nivel 1 y cuánto sube por nivel.
Progresion.Base = {
	vida = { inicial = 100, porNivel = 12 },
	mana = { inicial = 80, porNivel = 8 },
	danio = { inicial = 10, porNivel = 2 },
	estamina = { inicial = 100, porNivel = 0 },
	fervorMaximo = 100,
}

-- XP necesaria para pasar del nivel `nivel` al siguiente: 50 × nivel^1,5
function Progresion.xpParaSubir(nivel: number): number
	return math.floor(50 * nivel ^ 1.5)
end

-- Valor de una estadística (vida, mana, danio, estamina) en un nivel.
function Progresion.estadistica(nombre: string, nivel: number): number
	local datos = (Progresion.Base :: any)[nombre]
	assert(datos and datos.inicial, "Estadística desconocida: " .. nombre)
	return datos.inicial + datos.porNivel * (nivel - 1)
end

-- XP que da un enemigo al morir: 10 + 3 × nivel
function Progresion.xpDeEnemigo(nivelEnemigo: number): number
	return 10 + 3 * nivelEnemigo
end

-- Monedas: 100 cobre = 1 plata
function Progresion.formatearMonedas(cobre: number): string
	local plata = cobre // 100
	local resto = cobre % 100
	if plata > 0 then
		return string.format("%d plata, %d cobre", plata, resto)
	end
	return string.format("%d cobre", resto)
end

return Progresion
