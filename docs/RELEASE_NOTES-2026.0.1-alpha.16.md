### Cambios principales

Destiny, Destiny Lite y Destiny Staff incorporan [Destiny Engine 0.3.0-alpha.5](https://github.com/Destiny-Dynasty/Mod-Releases/releases/tag/mod-destiny-engine-0.3.0-alpha.5). El staff puede abrir un panel con `/enginehud` y cambiar entre Resumen, Ticks, Mundo y Cliente con el ratón, las flechas o las teclas 1 a 4. Para cerrar, usá Escape o la X.

El gráfico de los últimos 60 segundos ayuda a identificar los picos de duración de los ticks. La pestaña Cliente muestra los FPS y el ping de quien abrió el panel. El servidor comprueba el rol de staff al abrirlo y en cada actualización.

### Requisitos para compilar y jugar

- Para jugar, usá Minecraft Java 1.20.1, Fabric Loader 0.19.5 y Java 21 desde el launcher. Si tenías el juego abierto, volvé a iniciarlo desde el launcher. El comando requiere que el servidor también ejecute la nueva versión de Engine.
- Para generar los manifiestos se usa PowerShell 7 con las herramientas de `tools/`. Engine se compila con JDK 21 y Gradle 8.14.3. El cliente no requiere instalar el SDK.

### Contenido de la release

Los manifiestos de [Destiny](https://github.com/Destiny-Dynasty/Modpack/blob/modpack-2026.0.1-alpha.16/manifests/destiny.json), [Lite](https://github.com/Destiny-Dynasty/Modpack/blob/modpack-2026.0.1-alpha.16/manifests/destiny-lite.json) y [Staff](https://github.com/Destiny-Dynasty/Modpack/blob/modpack-2026.0.1-alpha.16/manifests/destiny-staff.json) actualizan `mods/destiny-engine.jar` mediante el canal `destiny-engine`. Se conservan las demás descargas de 2026.0.1-alpha.15.

- [JAR de Engine](https://github.com/Destiny-Dynasty/Mod-Releases/releases/download/mod-destiny-engine-0.3.0-alpha.5/destiny-engine-0.3.0-alpha.5.jar) · 123 821 bytes
- SHA-256 `fb317cadb4fc27a815d1e301b40c7fdc541396308c0f28cf726ac892a89681f1`
