# Destiny Dynasty — Modpacks

**Destiny Modpacks 2026.0.1-alpha.28** · Minecraft **1.20.1** · Fabric Loader **0.19.5** · Java **21**.


Destiny, Destiny Lite y Destiny Staff se generan desde una base común. Lite aplica
exclusiones y archivos específicos; Staff requiere autorización de Discord en el launcher.

- [Release actual](docs/RELEASE_NOTES-2026.0.1-alpha.28.md)

- [Destiny](https://raw.githubusercontent.com/Destiny-Dynasty/Modpack/main/manifests/destiny.json)
- [Destiny Lite](https://raw.githubusercontent.com/Destiny-Dynasty/Modpack/main/manifests/destiny-lite.json)
- [Destiny Staff](https://raw.githubusercontent.com/Destiny-Dynasty/Modpack/main/manifests/destiny-staff.json)
- [Mods propios y builds parcheadas](https://github.com/Destiny-Dynasty/Mod-Releases)

**Destiny Media** se encarga de las pantallas y cinemáticas en Destiny, Lite y Staff. Cada jugador puede elegir hasta 1080p con `/dmclient quality 1080`. El launcher instala
`mods/destiny-media.jar` desde el [canal de Destiny Media](https://github.com/Destiny-Dynasty/Mod-Releases/blob/main/channels/destiny-media.json).
Si instalaste una copia de prueba manualmente, movela fuera de `mods` con el juego cerrado.
Para probar el proyector, reproducí la demo en **Lista**. En **Imagen** podés activar
**Sombras de jugadores** con el haz encendido. Vienen desactivadas por defecto.

**Destiny Combat 0.3.2-gestos.4**. Equipá una espada de hierro,
una de diamante o una larga de hierro. Con la otra mano libre y el combate clásico
activo (**V**), usá `/dmc on` para entrar al modo manual y `/dmc off` para salir.
La coma o `/dmc` alternan el modo. Consultá `/dmc status` si el cambio no se confirma.
Estos comandos son privados y se pueden usar sin permisos de operador. En creativo
con Axiom, cerrá el editor y desactivá las herramientas de construcción antes de jugar.

Mantené el botón izquierdo y mové el mouse rápido desde la postura vertical.
Hacia adelante hacés una estocada y hacia vos, un corte descendente. Para encadenar
cortes laterales, invertí el movimiento al terminar de cruzar el filo. Con **O**
podés graduar o desactivar la cámara de corte.

En un servidor que habilite la práctica, un operador de nivel 2 o superior puede
usar `/sparring rapido` cuando esté solo en supervivencia, con PvP y Blade activos.
La sesión se cierra con `/sparring parar` o al entrar otro jugador.

Las tres ediciones conservan Smooth Player Animations 2.1.0 para Fabric. Blade Physics
y Destiny Smooth Combat están integrados en `mods/destiny-combat.jar`. Si instalaste
copias por tu cuenta, movelas fuera de `mods` antes de actualizar desde el launcher.
Encontrarás los controles en Novedades → Destiny Combat.

Las tres variantes incorporan [Destiny UI](https://github.com/Destiny-Dynasty/Mod-Releases/blob/main/channels/destiny-ui.json).
El launcher mantiene actualizado `mods/destiny-ui.jar` desde el canal `destiny-ui`.
Si instalaste una versión de prueba manualmente, mueve esa copia fuera de `mods` antes de actualizar.

## Versionado

`AÑO.MAYOR.MENOR[-etapa]`, por ejemplo `2026.0.1-alpha`, `2026.0.1-beta` o `2026.0.1`.
La etapa es opcional: alpha, beta o rc; admite iteraciones como `-alpha.2`.
Las tres variantes comparten el número de release. La versión interna de cada mod
es independiente. El launcher tiene también su propio versionado, sin cambios.

## Distribución

Los archivos del pack se publican en una release compartida; las URLs no dependen
de releases anteriores. Tamaño y SHA-256 verifican cada descarga. Las versiones
previas al primer lanzamiento oficial se retiraron después de consolidar sus archivos.
No se publica código privado ni se necesitan credenciales de GitHub en el launcher.

Las tres variantes comparten los canales `latest` de **Mod-Releases** para Destiny Dynasty
(`destiny-dynasty`) y Kingdoms / Factions (`destinykingdoms`).
El launcher los comprueba al pulsar Jugar. Lite hereda ambos de Destiny.
Combat y Smooth Player Animations se actualizan juntos mediante la versión del pack.
Los antiguos canales `destiny-combat-lite` y `dynasty-kingdoms-lite` ya no intervienen.

Cinematic Interactions está incluido en Destiny y Staff mediante el canal propio
`cinematic-interactions` con `latest`. Destiny Lite lo excluye.
Las tres ediciones incluyen Cinematic Zoom 1.3. Si instalaste Just Zoom 2.1.0
a mano, retira su JAR de `mods` al actualizar. Requiere Konkrete, que ya no
forma parte del pack. Consulta la [guía para perfiles existentes](docs/VARIANTS.md#limpieza-y-perfiles-existentes).

Las tres ediciones siguen los canales `aeroworks` y `chisels-and-bits` de Mod-Releases.
Solo Staff incluye Axiom **6.1.5** y Destiny Axiom Tools
**0.4.0-alpha.2**. The Mighty Architect **2.1.1** sigue en las tres ediciones.

Solo Destiny Staff instala [Destiny Aeronautics Manager](https://github.com/Destiny-Dynasty/Mod-Releases/blob/main/channels/destiny-aeronautics-manager.json).
El launcher comprueba su canal `latest` al jugar y administra `mods/destiny-aeronautics-manager.jar`.
Si tienes una copia manual con otro nombre, muévela fuera de `mods` antes de actualizar.
El panel `/flota` requiere el mod en el servidor y permisos de administración.

Alpha.7 añade Create Cobblestone **1.5.1**, y fija Create Big Cannons **5.11.4**,
Create: Copycats+ **3.0.10** y Create Deco **2.0.1** a sus archivos upstream concretos.
Copycats, Big Cannons y Deco no usan `latest`; cambiar estas versiones requiere editar
los manifiestos de forma explícita. Los avisos y licencias correspondientes se instalan
en `mods/` junto a los addons.

Las preferencias, mundos, capturas y mods de terceros del jugador se conservan.
Reparar es la acción explícita para restaurar archivos modificados o borrados.

Las tres ediciones incluyen Destiny Banking. El launcher comprueba el canal `destiny-banking` al jugar. Para abrir el banco escribe `/banco` en el servidor.

Las tres ediciones incluyen [Destiny Engine 0.3.0-alpha.5](https://github.com/Destiny-Dynasty/Mod-Releases/releases/tag/mod-destiny-engine-0.3.0-alpha.5). El launcher revisa el canal `destiny-engine` al jugar y administra `mods/destiny-engine.jar`. Si instalaste Engine manualmente, guardá el JAR anterior fuera de `mods/` antes de actualizar. El staff puede abrir el panel de métricas con `/enginehud` y elegir entre Resumen, Ticks, Mundo y Cliente. Para consultar el modo y los contadores usá `/destinyclient status`. La integración con Destiny Bridge se ejecuta en el servidor. Para jugar alcanza con el modpack.

## Mantenimiento

Consulta [la guía de variantes y publicación](docs/VARIANTS.md).
La [auditoría histórica de licencias](docs/LICENSE_AUDIT_2026-10-12.md) conserva
los avisos, atribuciones y revisión de permisos de la distribución inicial; su
inventario no describe necesariamente la composición actual. Cada binario mantiene
su licencia y avisos originales. Las autorizaciones privadas no se publican aquí.
