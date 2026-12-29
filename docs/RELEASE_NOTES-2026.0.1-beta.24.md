# Destiny, Lite y Staff · 2026.0.1-beta.24

### Cambios principales

Destiny Combat 0.3.1 incorpora un rival de práctica para ensayar cortes y guardias por puntos. En servidores dedicados la práctica es opcional y requiere un operador de nivel 2 o superior como único jugador conectado. Hay que estar en supervivencia, con PvP y Blade activos. Si entra otra persona, la sesión termina.

En el ejercicio rápido, el rival empieza a avanzar apenas se equipa. También se estabilizaron la respuesta visual de los impactos y el apoyo de los pies.

Para activar el modo manual, equipá una espada de hierro, diamante o larga de hierro y dejá la otra mano libre. Pulsá **V** y después **coma (,)**. Mantené el botón izquierdo mientras acelerás el corte. Con el derecho orientás la guardia.

Buscá piso firme y tres bloques libres al frente. Usá `/sparring rapido` para empezar, `/sparring estado` para consultar el marcador y `/sparring parar` para terminar. También podés elegir `tecnico`, `presion` o `choque` en lugar de `rapido`.

Cerrá el juego y actualizá desde el launcher. Conservá una sola copia de Combat y de Smooth Player Animations. Blade Physics y Destiny Smooth Combat ya vienen dentro de Combat. Si modificaste el JAR administrado, guardá tu copia antes de usar Reparar.

### Requisitos para compilar

Combat se compila con JDK 25, Gradle 9.7.1 y Fabric Loom 1.18 para Minecraft 1.20.1. El ensamblado usa Python 3, Blade Physics 0.1.0-alpha.10 y Destiny Smooth Combat 0.3.0. La revisión de origen de Combat es `7a1f80973bf78df7bf587062bccade3b66643b33`. Las herramientas de composición del pack usan PowerShell 7.

### Contenido de la release

Destiny, Lite y Staff usan Minecraft 1.20.1, Fabric Loader 0.19.5 y Java 21. Se mantiene el canal de Core y se actualiza la referencia de respaldo a 0.24.8. Cliente y servidor deben usar versiones coincidentes de Combat y Core.

- [Destiny Combat 0.3.1](https://raw.githubusercontent.com/Destiny-Dynasty/Mod-Releases/5f96a0f98257b9aa77102daafa658af48dd09e20/artifacts/destiny-combat-0.3.1-ef20.14.17.jar) · 4 197 893 bytes · SHA-256 `1068da2a85caebb721b06f41431a97cddafede001d5a7c30398ac78187db4f06`. El port de Epic Fight es GPLv3 e incluye Forge Config API Port 8.0.0 bajo MPL-2.0. El juego obtiene los recursos de Epic Fight 20.14.17 por separado de la fuente oficial.
- [Smooth Player Animations 2.1.0 para Fabric](https://modrinth.com/mod/smoothplayeranimations/version/t1Evmtd6) · 769 824 bytes · SHA-256 `5a8c18a96b3022cdf67f50844ea95217943f58642d7a925f175741678003e7e6`. El launcher obtiene esta dependencia de cliente desde Modrinth bajo las condiciones de su autor.
- [Core 0.24.8 para cliente](https://github.com/Destiny-Dynasty/Mod-Releases/releases/download/mod-destiny-dynasty-0.24.8/destiny-dynasty-0.24.8.jar) · 47 912 854 bytes · SHA-256 `d4c3493035103abd7ec5a4845ffccf76c7a513c5665a555690b00517e7f95c60`. El launcher comprueba el canal de Core al jugar.
