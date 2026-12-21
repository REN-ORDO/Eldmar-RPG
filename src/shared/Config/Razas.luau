--!strict
-- Razas de la v0 y sus bonus (ver "Combate > Estadísticas base" en el diseño de la v0).
-- Los números son multiplicadores: 1.10 = +10 %, 0.90 = -10 %.

export type Raza = {
	nombre: string,
	descripcion: string,
	multXP: number,
	multVida: number,
	multMana: number,
	multVelocidad: number,
}

local Razas: { [string]: Raza } = {
	Humano = {
		nombre = "Humano",
		descripcion = "Versátiles y tenaces. Aprenden más rápido.",
		multXP = 1.10,
		multVida = 1.00,
		multMana = 1.00,
		multVelocidad = 1.00,
	},
	Sylvari = {
		nombre = "Sylvari",
		descripcion = "Nacidos del bosque. Mucho maná, cuerpo frágil.",
		multXP = 1.00,
		multVida = 0.90,
		multMana = 1.20,
		multVelocidad = 1.00,
	},
	Feral = {
		nombre = "Feral",
		descripcion = "Rápidos e instintivos. Poco maná.",
		multXP = 1.00,
		multVida = 1.00,
		multMana = 0.85,
		multVelocidad = 1.15,
	},
}

return Razas
