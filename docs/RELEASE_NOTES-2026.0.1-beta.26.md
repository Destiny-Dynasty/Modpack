# Destiny, Lite y Staff · 2026.0.1-beta.26

### Cambios principales

Destiny Combat 0.3.2-gestos.4 permite activar el combate manual desde el chat, incluso si otro mod usa la misma tecla. Cada jugador recibe su respuesta en privado y puede cambiar de modo sin permisos de operador.

1. Equipá una espada de hierro, una de diamante o la espada larga de hierro de Epic Fight. Dejá libre la mano secundaria.
2. Si estás en exploración, activá el combate clásico con **V**. Esperá a que termine la acción actual y soltá los botones del mouse.
3. Escribí `/dmc on` y esperá la confirmación. Para atacar, mantené el botón izquierdo y mové el mouse. El botón derecho dirige la guardia.
4. Para volver al combate clásico, soltá los botones y escribí `/dmc off`.

| Comando | Qué hace |
| --- | --- |
| `/dmc` | Alterna entre combate clásico y manual. |
| `/dmc on` | Solicita el modo manual. Si ya está activo, lo conserva. |
| `/dmc off` | Solicita el modo clásico. Si ya está activo, lo conserva. |
| `/dmc status` | Muestra el modo confirmado, si hay una solicitud pendiente y, cuando se conoce, qué impide el cambio. |

Los comandos de Fabric se ejecutan en el cliente y sólo afectan a tu personaje. El servidor confirma los cambios. Las órdenes se escriben dentro del juego, sin indicar nombres ni selectores. Si usás otra distribución, necesitás Combat 0.3.2-gestos.4 en tu cliente y un servidor compatible con el protocolo manual `manual_v3`.

**Controles y Axiom.** La tecla **coma (,)** sigue alternando el modo. Con **O** podés cambiarlo desde las opciones. Si jugás en creativo con Axiom 6.1.5, ya podés activar el combate manual con el editor cerrado y las herramientas de construcción desactivadas. Si el modo no cambia, comprobá que el juego tenga el foco y consultá `/dmc status`.

Cerrá Minecraft y actualizá tu perfil desde el launcher. Conservá una sola copia de Combat y de Smooth Player Animations. Blade Physics y Destiny Smooth Combat ya vienen dentro de Combat.

### Requisitos para compilar

La revisión de origen de Combat es `4ff8ba9334603d219ba952179f2cf8e9be4cc6dc`. La compilación usa JDK 25, Gradle 9.7.1 y Fabric Loom 1.18. El ensamblado usa Python 3, Blade Physics 0.1.0-alpha.10 y Destiny Smooth Combat 0.3.0. Para componer las variantes del pack se usa PowerShell 7.

### Contenido de la release

Las tres ediciones usan Minecraft 1.20.1, Fabric Loader 0.19.5 y Java 21. Sólo cambia la referencia de Combat. El launcher sigue el canal de Core, que apunta a 0.24.9 al preparar esta versión. Los manifiestos conservan 0.24.8 como respaldo para el cliente.

- [Destiny Combat 0.3.2-gestos.4](https://raw.githubusercontent.com/Destiny-Dynasty/Mod-Releases/78ee29cae382f560ffb119c9b642dd97e9832a5a/artifacts/destiny-combat-0.3.2-gestos.4-ef20.14.17.jar) · 4 223 297 bytes · SHA-256 `0ae570617a9f3a426df3da2a9c916b122cf75fa2953474490ece67f40d6d8c11`. El port de Epic Fight es GPLv3 e incluye Forge Config API Port 8.0.0 bajo MPL-2.0. Los recursos de Epic Fight 20.14.17 se obtienen por separado de la fuente oficial.
- [Smooth Player Animations 2.1.0 para Fabric](https://modrinth.com/mod/smoothplayeranimations/version/t1Evmtd6) · 769 824 bytes · SHA-256 `5a8c18a96b3022cdf67f50844ea95217943f58642d7a925f175741678003e7e6`. El launcher obtiene esta dependencia de cliente desde Modrinth bajo las condiciones de su autor.
- [Respaldo de Core 0.24.8 para cliente](https://github.com/Destiny-Dynasty/Mod-Releases/releases/download/mod-destiny-dynasty-0.24.8/destiny-dynasty-0.24.8.jar) · 47 912 854 bytes · SHA-256 `d4c3493035103abd7ec5a4845ffccf76c7a513c5665a555690b00517e7f95c60`.
