# Destiny Dynasty — Modpacks

Release de assets y manifiestos del launcher: **2026.0.1-beta.21** · Minecraft **1.20.1** · Fabric Loader **0.19.5** · Java **21**.


Destiny, Destiny Lite y Destiny Staff se generan desde una base común. Lite aplica
exclusiones y archivos específicos; Staff requiere autorización de Discord en el launcher.

- [Release actual](https://github.com/Destiny-Dynasty/Modpack/releases/tag/modpack-2026.0.1-beta.21)

- [Destiny](https://raw.githubusercontent.com/Destiny-Dynasty/Modpack/main/manifests/destiny.json)
- [Destiny Lite](https://raw.githubusercontent.com/Destiny-Dynasty/Modpack/main/manifests/destiny-lite.json)
- [Destiny Staff](https://raw.githubusercontent.com/Destiny-Dynasty/Modpack/main/manifests/destiny-staff.json)
- [Mods propios y builds parcheadas](https://github.com/Destiny-Dynasty/Mod-Releases)

Las tres variantes incorporan [Destiny UI 0.1.17](https://github.com/Destiny-Dynasty/Mod-Releases/releases/tag/mod-destiny-ui-0.1.17).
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

Los mods propios se publican en **Mod-Releases**, cada uno con su canal. Destiny Dynasty usa
`latest` en `channels/destiny-dynasty.json` y se comprueba al pulsar Jugar. Se comparte
la misma build de Destiny Dynasty entre las tres variantes. Combat se comparte entre las tres variantes y sigue `latest` del canal `destiny-combat`; su snapshot actual es 0.1.1+ef20.14.17. Kingdoms conserva sus
builds específicas por variante y están fijados a sus assets publicados.

Cinematic Interactions está incluido en Destiny y Staff mediante el canal propio
`cinematic-interactions` con `latest`; Destiny Lite lo excluye.

Staff incluye Destiny Axiom Tools **0.4.0-alpha.2** y mantiene Axiom **6.1.5** y The Mighty Architectury **2.1.1** para Fabric 1.20.1,
sin actualizaciones flotantes de esos dos mods.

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

Destiny Banking **1.0.0-rc.4** está disponible en las tres ediciones con Destiny Dynasty **0.24.2**. El launcher comprueba el canal `destiny-banking` al jugar. Para abrir el banco escribí `/banco` en el servidor.

Las tres ediciones incluyen [Destiny Engine 0.3.0-alpha.5](https://github.com/Destiny-Dynasty/Mod-Releases/releases/tag/mod-destiny-engine-0.3.0-alpha.5). El launcher revisa el canal `destiny-engine` al jugar y administra `mods/destiny-engine.jar`. Si instalaste Engine manualmente, guardá el JAR anterior fuera de `mods/` antes de actualizar. El staff puede abrir el panel de métricas con `/enginehud` y elegir entre Resumen, Ticks, Mundo y Cliente. Para consultar el modo y los contadores usá `/destinyclient status`. La integración con Destiny Bridge se ejecuta en el servidor. Para jugar alcanza con el modpack.

## Mantenimiento

Consulta [la guía de variantes y publicación](docs/VARIANTS.md).
La [auditoría histórica de licencias](docs/LICENSE_AUDIT_2026-10-12.md) conserva
los avisos, atribuciones y revisión de permisos de la distribución inicial; su
inventario no describe necesariamente la composición actual. Cada binario mantiene
su licencia y avisos originales. Las autorizaciones privadas no se publican aquí.
