# Eldmar RPG

RPG de fantasía para Roblox. Este repositorio guarda **el código** del juego. El mapa, los modelos y la interfaz los haces en Roblox Studio; el código lo escribimos aquí y **Rojo** lo copia a Studio automáticamente.

Diseño de la v0: [Diseño detallado de la v0](https://claude.ai/artifact/K5ugN98XJ2QJB4SJgF3geU).

---

## Qué hay aquí

```
Eldmar-RPG/
├── default.project.json   ← le dice a Rojo dónde va cada carpeta dentro de Studio
├── rokit.toml             ← qué versión de Rojo usa el proyecto
└── src/
    ├── server/            → ServerScriptService > Servidor  (código que corre en el servidor)
    │   ├── Main.server.luau          script principal del servidor
    │   └── Servicios/
    │       ├── DatosJugador.luau     guardar y cargar el progreso (DataStore)
    │       └── Progreso.luau         dar XP y subir de nivel
    ├── client/            → StarterPlayerScripts > Cliente  (código que corre en la PC de cada jugador)
    │   └── Main.client.luau          muestra tu nivel en pantalla, tecla K de prueba
    └── shared/            → ReplicatedStorage > Compartido  (lo pueden leer servidor y cliente)
        └── Config/
            ├── Razas.luau            Humano, Sylvari, Feral y sus bonus
            ├── Progresion.luau       curva de XP y estadísticas por nivel
            └── Habilidades.luau      hechizos y técnicas con sus números
```

Además, Rojo crea en `ReplicatedStorage > Remotos` los RemoteEvents que usan el servidor y el cliente para hablar.

**Regla del nombre de archivo:** `.server.luau` se convierte en un *Script*, `.client.luau` en un *LocalScript* y `.luau` a secas en un *ModuleScript*.

---

## Instalación en Windows (solo la primera vez)

### 1. Bajar el código a tu computadora

La forma más fácil es con **GitHub Desktop**:

1. Descarga e instala [GitHub Desktop](https://desktop.github.com/) e inicia sesión con tu cuenta de GitHub.
2. Menú **File > Clone repository**, pestaña **GitHub.com**, elige `REN-ORDO/Eldmar-RPG` y pulsa **Clone**.
3. Anota la carpeta donde quedó (por defecto `Documentos\GitHub\Eldmar-RPG`).

### 2. Instalar Rokit (el instalador de herramientas)

1. Pulsa la tecla Windows, escribe **PowerShell** y ábrelo.
2. Copia y pega esta línea y pulsa Enter:

   ```powershell
   Invoke-RestMethod https://raw.githubusercontent.com/rojo-rbx/rokit/main/scripts/install.ps1 | Invoke-Expression
   ```

3. Cuando termine, **cierra PowerShell y ábrelo de nuevo** (si no, no encuentra el comando).

### 3. Instalar Rojo

En PowerShell, entra a la carpeta del proyecto e instala las herramientas:

```powershell
cd "$HOME\Documents\GitHub\Eldmar-RPG"
rokit install
```

Si te pregunta si confías en `rojo-rbx/rojo`, responde que sí (`y`). Para comprobar que quedó bien:

```powershell
rojo --version
```

Debe decir `Rojo 7.8.1`.

### 4. Instalar el plugin de Rojo en Studio

Con Studio **cerrado**, escribe en PowerShell:

```powershell
rojo plugin install
```

Así el plugin queda con la misma versión que Rojo. (Si ya lo instalaste desde la tienda de Studio, no pasa nada: este comando lo deja en la versión correcta.)

---

## Cada vez que vayas a trabajar

1. Abre PowerShell en la carpeta del proyecto y arranca Rojo:

   ```powershell
   cd "$HOME\Documents\GitHub\Eldmar-RPG"
   rojo serve
   ```

   Verás algo como `Rojo server listening on port 34872`. **Deja esa ventana abierta** mientras trabajas.

2. Abre Roblox Studio y tu lugar (o un **Baseplate** nuevo).
3. Ve a la pestaña **Plugins** y pulsa **Rojo**. Se abre un panel: pulsa **Connect**.
4. Listo: en el **Explorador** aparecen `ServerScriptService > Servidor`, `ReplicatedStorage > Compartido` y `Remotos`, y `StarterPlayer > StarterPlayerScripts > Cliente`.

Cuando cambias un archivo en `src/` y lo guardas, Studio se actualiza solo en uno o dos segundos.

> ⚠️ No edites esos scripts dentro de Studio: Rojo los sobrescribe con lo que hay en `src/`. El código se cambia en los archivos; el mapa y los modelos, en Studio.

---

## Probar que todo funciona

1. Con Rojo conectado, abre la ventana **Salida** (pestaña **Vista > Salida**, o *View > Output*).
2. Pulsa **Play** (F5).
3. En Salida deberías ver:

   ```
   [Servidor] ¡Hola desde Eldmar! El código de Rojo está funcionando ✔
   [Datos] ...
   [Cliente] ¡Hola, TuNombre! El cliente está funcionando ✔
   [Cliente] Modo prueba: pulsa K para ganar 40 XP
   [Cliente] Nivel 1 · 0/50 XP · 0 cobre
   ```

   Y arriba a la izquierda de la pantalla aparece un cartel con tu nivel.
4. Pulsa **K** varias veces: ganas 40 XP cada vez y ves `¡TuNombre subió al nivel 2!`.

### Probar que el progreso se guarda

Al principio verás un aviso amarillo `[Datos] No se puede guardar...`. Es normal: Studio no deja usar el guardado hasta que lo actives.

1. Publica el lugar: **Archivo > Publicar en Roblox** (*File > Publish to Roblox*) y créalo como juego nuevo.
2. Ve a **Inicio > Configuración del juego** (*Home > Game Settings*) **> Seguridad** (*Security*).
3. Activa **Enable Studio Access to API Services** y pulsa **Save**.
4. Dale Play, sube un par de niveles con K, detén el juego y vuelve a darle Play. Si sigues en el mismo nivel, ¡el guardado funciona! En Salida verás `[Datos] Guardado activado ✔`.

---

## Problemas comunes

| Problema | Solución |
|---|---|
| `rokit` o `rojo` "no se reconoce como comando" | Cierra y vuelve a abrir PowerShell. Si sigue, reinicia la computadora. |
| El plugin dice que no se puede conectar | Revisa que la ventana con `rojo serve` siga abierta y sin errores. |
| El plugin habla de versiones distintas | Cierra Studio y corre `rojo plugin install` otra vez. |
| No veo nada en Salida | Abre **Vista > Salida** antes de darle Play. |
| La tecla K no hace nada | Haz clic dentro de la ventana del juego para que tenga el foco. |

---

## Qué sigue

El orden de construcción está en la lista de piezas del [diseño de la v0](https://claude.ai/artifact/K5ugN98XJ2QJB4SJgF3geU). Esta estructura cubre la parte **1. Base técnica**; lo próximo es el combate (vida, maná, estamina y el primer hechizo).
