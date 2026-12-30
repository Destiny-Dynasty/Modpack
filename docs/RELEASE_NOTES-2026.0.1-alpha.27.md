# Destiny, Lite y Staff · 2026.0.1-alpha.27

### Cambios principales

Las tres ediciones incorporan [Destiny Media 0.1.0](https://github.com/Destiny-Dynasty/Mod-Releases/releases/tag/mod-destiny-media-0.1.0). Incluye televisores, marcos, proyectores, altavoces, mando a distancia y cinemáticas.

1. Colocá un proyector frente a una pared y abrí el panel con clic derecho. En **Lista** elegí la demo para probarlo sin pegar un enlace.
2. Pulsá **G** para alinear la rejilla y **V** para revisar la imagen desde el mundo. Podés ajustar distancia, tamaño, posición y ángulos.
3. Para proyectar tu sombra, abrí **Imagen**, dejá el haz por encima del 0 %, activá **Sombras de jugadores** y guardá. Al pausar el vídeo, el haz queda quieto y la silueta sigue tus movimientos. La opción viene apagada en cada proyector.

Cerrá Minecraft y actualizá tu perfil desde el launcher. Si instalaste Destiny Media a mano, mové la copia de prueba fuera de `mods` antes de actualizar. En multijugador, los bloques y las cinemáticas necesitan la misma compilación en el servidor. Las fuentes web se cargan desde el equipo de cada jugador.

### Requisitos para compilar

Los manifiestos se generan con PowerShell 7. Destiny Media se compiló desde `f398b458a79c7c02386daa3d4c43e17dedef05ef` con JDK 25, Gradle 9.7.1, Fabric Loom 1.18.4, Fabric Loader 0.19.5, Fabric API 0.92.12+1.20.1, SDK de Destiny Dynasty Core 1.4.0 y Fabric Permissions API 0.3.1. La preparación del motor en Windows x64 usa Python 3, curl, .NET Framework y el SDK de .NET 8.

### Contenido de la release

- Destiny, Destiny Lite y Destiny Staff mantienen Minecraft 1.20.1, Fabric Loader 0.19.5 y Java 21. El reproductor funciona en clientes Windows y Linux x86-64. La detección web dinámica en Windows usa WebView2.
- El launcher instala [destiny-media-0.1.0.jar](https://github.com/Destiny-Dynasty/Mod-Releases/releases/download/mod-destiny-media-0.1.0/destiny-media-0.1.0.jar) como `mods/destiny-media.jar` y consulta el [canal propio](https://github.com/Destiny-Dynasty/Mod-Releases/blob/main/channels/destiny-media.json). La descarga es de 218 620 592 bytes con SHA-256 `fe88026148eaa7e0874e8b7b90a5b37789c259a262f3336a165b0c38f6cd129b`.
- El resto de los archivos conserva los enlaces y las huellas de beta.26. Las texturas y el código propios de Destiny Media tienen todos los derechos reservados. Las licencias de terceros acompañan al JAR y se detallan en la publicación del mod.
