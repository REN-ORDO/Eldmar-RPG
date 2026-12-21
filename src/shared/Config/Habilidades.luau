--!strict
-- Hechizos y técnicas de la v0 (ver "Combate" en el diseño de la v0).
-- `danio` es un multiplicador del daño base del jugador. Todavía no hay código que los use:
-- esta tabla es la que leerá el sistema de combate cuando lo construyamos.

export type Habilidad = {
	nombre: string,
	clase: "Mago" | "Espadachin",
	danio: number?, -- multiplicador del daño base (nil = no hace daño)
	costoMana: number?,
	costoFervor: number?,
	carga: number?, -- segundos recitando antes de lanzar
	cooldown: number, -- segundos
	notas: string,
}

local Habilidades: { [string]: Habilidad } = {
	-- Mago
	BolaDeFuego = {
		nombre = "Bola de Fuego",
		clase = "Mago",
		danio = 2.0,
		costoMana = 25,
		carga = 0.6,
		cooldown = 4,
		notas = "Daño en área, quema 3 s",
	},
	BalaDeAgua = {
		nombre = "Bala de Agua",
		clase = "Mago",
		danio = 1.2,
		costoMana = 10,
		carga = 0.2,
		cooldown = 1,
		notas = "Proyectil rápido, empuja un poco",
	},
	MuroDeTierra = {
		nombre = "Muro de Tierra",
		clase = "Mago",
		costoMana = 30,
		carga = 0.4,
		cooldown = 12,
		notas = "Bloquea proyectiles 5 s",
	},
	CuracionBasica = {
		nombre = "Curación Básica",
		clase = "Mago",
		costoMana = 35,
		carga = 1.0,
		cooldown = 15,
		notas = "Cura 25 % de vida, puede curar a un aliado cercano",
	},

	-- Espadachín
	CorteRelampago = {
		nombre = "Corte Relámpago",
		clase = "Espadachin",
		danio = 2.5,
		costoFervor = 20,
		cooldown = 6,
		notas = "Avance rápido de 8 metros",
	},
	ReflejoDelAgua = {
		nombre = "Reflejo del Agua",
		clase = "Espadachin",
		costoFervor = 15,
		cooldown = 8,
		notas = "Devuelve 150 % del golpe si aciertas la ventana de 0,4 s",
	},
	ColmilloFalso = {
		nombre = "Colmillo Falso",
		clase = "Espadachin",
		danio = 1.8,
		costoFervor = 15,
		cooldown = 7,
		notas = "Finta que rompe el bloqueo enemigo",
	},
}

return Habilidades
