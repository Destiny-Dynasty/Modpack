# Destiny, Lite y Staff · 2026.0.1-beta.23

### Cambios principales

Destiny Combat 0.3.0 integra Blade Physics y Destiny Smooth Combat. El combate clásico sigue disponible. Podés enfrentarte a otro jugador en manual o en clásico. Con una espada larga de hierro o una espada común de hierro o diamante, dejá la otra mano libre y activá el combate con V. La coma alterna entre clásico y manual.

Mantené el botón izquierdo y mové el mouse para guiar el arma. Un trazo lento permite apuntar sin hacer daño. Acelerá el corte para atacar. Mantené el botón derecho para orientar la guardia. Usá el punto para recentrar y O para ajustar el movimiento. Los controles son reasignables y se explican en Novedades → Destiny Combat.

Actualizá el pack desde el launcher. Si agregaste JAR por tu cuenta, mové fuera de la carpeta de mods las copias antiguas de Combat, Blade Physics y Destiny Smooth Combat. Conservá el Combat administrado por el launcher y una sola copia de Smooth Player Animations. Si habías modificado el archivo administrado, usá Reparar después de guardar tu copia. Cliente y servidor necesitan versiones coincidentes de Combat y Core.

### Requisitos para compilar

Combat se compiló con JDK 25, Gradle 9.7.1 y Fabric Loom 1.18 para Minecraft 1.20.1. El ensamblado usa Python 3, Blade Physics 0.1.0-alpha.10 y Destiny Smooth Combat 0.3.0. La revisión de origen de Combat es `c5bc904bed2e33237d9982ce38787e3206546210`. Las definiciones de variantes del pack usan PowerShell 7.

### Contenido de la release

Las tres ediciones usan Minecraft 1.20.1, Fabric Loader 0.19.5 y Java 21. Combat y su dependencia de animación se instalan juntos para que el launcher obtenga las dos versiones compatibles. Se conserva el canal de Core con la referencia verificada de 0.24.7.

- [Destiny Combat 0.3.0](https://raw.githubusercontent.com/Destiny-Dynasty/Mod-Releases/b4dff62835bec2189b45660711b762115c832ccd/artifacts/destiny-combat-0.3.0-ef20.14.17.jar) · 4 163 257 bytes · SHA-256 `c2ef590729981e130257767e7dadef3c54900b0319dc7d182123b5026257d2a2`. Incluye los módulos propios de física y animación. El port de Epic Fight es GPLv3. El juego obtiene los recursos de Epic Fight 20.14.17 por separado de la fuente oficial.
- [Smooth Player Animations 2.1.0 para Fabric](https://modrinth.com/mod/smoothplayeranimations/version/t1Evmtd6) · 769 824 bytes · SHA-256 `5a8c18a96b3022cdf67f50844ea95217943f58642d7a925f175741678003e7e6`. Solo para cliente. El launcher lo obtiene del CDN de Modrinth bajo las condiciones de su autor.
