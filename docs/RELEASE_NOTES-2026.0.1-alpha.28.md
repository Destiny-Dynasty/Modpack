# Destiny, Lite y Staff · 2026.0.1-alpha.28

### Cambios principales

Destiny Media se encarga de los televisores, proyectores y cinemáticas en las tres ediciones. Retiramos WaterFrames, WaterMedia, WaterMedia YouTube Plugin, WaterVision y AuroraMedia, junto con la traducción de WaterFrames donde se incluía.

Con [Destiny Media 0.1.1](https://github.com/Destiny-Dynasty/Mod-Releases/releases/tag/mod-destiny-media-0.1.1) podés proyectar hasta 64 bloques de alto y elegir tu calidad local con `/dmclient quality 1080`. También podés elegir 480p o 720p. La lectura de vídeo en Windows mejora a resoluciones altas.

Cerrá Minecraft y actualizá tu perfil desde el launcher. Si agregaste alguno de los mods retirados a mano, mové esas copias fuera de `mods`. Antes de abrir un mundo con bloques de WaterFrames, guardá una copia de seguridad. Esta actualización no convierte esos bloques a Destiny Media.

### Requisitos para compilar

Los manifiestos se generan con PowerShell 7 a partir del catálogo común y las definiciones de cada perfil. Para jugar se mantienen Minecraft 1.20.1, Fabric Loader 0.19.5 y Java 21.

### Contenido de la release

- Destiny incluye 366 archivos, Lite 166 y Staff 369.
- Los tres perfiles usan `mods/destiny-media.jar` y el [canal de Destiny Media](https://github.com/Destiny-Dynasty/Mod-Releases/blob/main/channels/destiny-media.json). El servidor debe usar la misma versión.
- Se reutilizan las descargas existentes. Los demás archivos conservan los enlaces y las huellas de alpha.27.
