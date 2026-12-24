### Cambios principales

Destiny, Destiny Lite y Destiny Staff incorporan [Destiny Engine 0.3.0-alpha.4](https://github.com/Destiny-Dynasty/Mod-Releases/releases/tag/mod-destiny-engine-0.3.0-alpha.4) para optimizar la lectura de chunks, la iluminación de partículas y el uso de recursos con la ventana minimizada. Se conservan los archivos de 2026.0.1-alpha.14, incluidos Banking y Core.

Actualizá desde el launcher. Si ya habías instalado Engine a mano, mové esa copia fuera de `mods/` antes de jugar. Para comprobar el perfil, usá `/destinyclient status`.

### Requisitos para compilar y jugar

- Para jugar, Minecraft Java 1.20.1, Fabric Loader 0.19.5 y Java 21 mediante el launcher de Destiny Dynasty. El proveedor de Bridge se ejecuta en el servidor. El cliente no necesita instalar el SDK.
- Para generar los manifiestos, PowerShell 7 y las herramientas de `tools/` del repositorio. La compilación de Engine usa JDK 21 y Gradle 8.14.3.

### Contenido de la release

Los manifiestos de [Destiny](https://github.com/Destiny-Dynasty/Modpack/blob/modpack-2026.0.1-alpha.15/manifests/destiny.json), [Lite](https://github.com/Destiny-Dynasty/Modpack/blob/modpack-2026.0.1-alpha.15/manifests/destiny-lite.json) y [Staff](https://github.com/Destiny-Dynasty/Modpack/blob/modpack-2026.0.1-alpha.15/manifests/destiny-staff.json) descargan un solo JAR de Engine en `mods/destiny-engine.jar` desde el canal `destiny-engine`. Esta versión reutiliza las descargas anteriores para los demás archivos.

- [JAR inicial de Engine](https://github.com/Destiny-Dynasty/Mod-Releases/releases/download/mod-destiny-engine-0.3.0-alpha.4/destiny-engine-0.3.0-alpha.4.jar) · 95 150 bytes
- SHA-256 `22e219be228ba1d8ef1a8cc8e2c2ce5f11b58180c418ae850eccb31f33d7662a`
