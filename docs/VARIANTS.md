# Base compartida, variantes y mods independientes

## Repositorios

- **Destiny-Dynasty/Modpack**: catálogo `base/manifest.json`, reglas `variants/*.json`,
  manifiestos completos `manifests/*.json` y assets del pack.
- **Destiny-Dynasty/Mod-Releases**: releases de JAR propios o parcheados y canales
  `channels/<mod-id>.json`. Las fuentes privadas permanecen en su repositorio original.

Las instancias Destiny, Destiny-Lite y Destiny-Staff son independientes. Staff se
muestra únicamente después de verificar el acceso mediante Destiny Bot y Discord.

## Versiones

Formato `AÑO.MAYOR.MENOR[-etapa]`: `2026.0.1-alpha`, `2026.0.1-beta`, `2026.0.1`.
También se admite `rc` e iteraciones como `-alpha.2`. Las tres variantes llevan la
misma versión; las etapas se publican como pre-release en GitHub.
El launcher compara el identificador del pack como texto: no necesita convertirlo
a System.Version. Este cambio no modifica la versión del ejecutable del launcher.

## Composición

`extends` hereda otra variante; `exclude` admite glob de rutas o `mod:<id>` cuando
se declara el ID; `include` añade archivos y `overrides` sustituye rutas existentes.
Las inclusiones que colisionan se rechazan. `fabricLoaderVersion` puede personalizarse
por variante y se hereda. Todas usan actualmente 0.19.5 por los requisitos de los JAR.

Las entradas remotas incluyen path, URL HTTPS, size y sha256. Los archivos locales
van en `extras/<variante>/<directorio-administrado>/...`; `overrides` admite una carpeta
con estructura de instancia. Se rechazan ciclos, rutas inseguras y IDs declarados
duplicados. Las pruebas no sustituyen una partida real para comprobar compatibilidad.

## Aeroworks y herramientas de edición

Las tres variantes instalan `mods/aeroworks.jar` y `mods/chisels-and-bits.jar` desde
los canales `aeroworks` y `chisels-and-bits` de Mod-Releases. Si añadiste a mano
una copia de esos mods con otro nombre, muévela fuera de la carpeta de mods antes de jugar.

Axiom y Destiny Axiom Tools se añaden únicamente en `variants/destiny-staff.json`.
No se necesita una exclusión de Axiom en Lite. The Mighty Architect es independiente.
CustomNPCs descubre un motor Lua incluido en Axiom. Al abrir mundos locales en
Destiny o Lite solo está disponible el motor de JavaScript de CustomNPCs.
Comprueba las campañas que usen scripts de Lua antes de cambiar de edición.

## Limpieza y perfiles existentes

Las tres ediciones usan Cinematic Zoom 1.3. Antes de actualizar un perfil con
Just Zoom 2.1.0 instalado a mano, mueve su JAR fuera de `mods` con el juego
cerrado. Just Zoom necesita Konkrete 1.8.0 o superior y el pack deja de incluirlo.
El launcher respeta los archivos añadidos o modificados por el jugador.

La base ya no incluye los recursos de FancyMenu ni AzureLib, CraftedCore,
Cristel Lib, Konkrete, Melody, Puzzles Lib, ToadLib o UltraLib. Lite ya excluía
esas ocho bibliotecas. Si se incorpora un mod nuevo, revisa sus dependencias
también en Lite antes de añadir de nuevo una biblioteca a la base.

Lite hereda Trinkets 3.7.2 de Destiny. Beachparty 2.0.3 necesita la clase
`dev.emi.trinkets.api.client.TrinketRenderer` al inicializar el cliente,
aunque su manifiesto de Fabric no declara esa dependencia. Para validar Lite
hay que entrar en un mundo además de comprobar la resolución de dependencias.

Lite excluye la configuración de la base y añade una sola línea en
`config/modernfix-mixins.properties`, con `mixin.perf.dynamic_resources=true`.
Esto carga modelos bajo demanda y evita conservarlos todos desde el arranque.
Si ModernFix ya creó el archivo en una instancia de Lite, el launcher conserva
esa copia local. Para aplicar el ajuste ahí, cierra el juego y activa la misma
opción en el archivo existente sin cambiar el resto de las preferencias.

## Mods latest

Las tres ediciones heredan `mods/destiny-media.jar` de Destiny. El canal
[`destiny-media`](https://github.com/Destiny-Dynasty/Mod-Releases/blob/main/channels/destiny-media.json)
distribuye el mod con el identificador Fabric `destinymedia`. En multijugador
instalá la misma compilación en el servidor para utilizar los bloques y las
cinemáticas. Si instalaste una versión de prueba manual, mové esa copia fuera
de `mods` con Minecraft cerrado antes de actualizar el perfil.

Destiny Dynasty está configurado como override del pack normal y se hereda también en Lite y Staff:

```json
{
  "path": "mods/destiny-dynasty.jar",
  "modId": "destinydynasty",
  "github": {
    "repository": "Destiny-Dynasty/Mod-Releases",
    "release": "latest",
    "channel": "destiny-dynasty",
    "asset": "destiny-dynasty-*.jar"
  }
}
```

El canal es obligatorio para distinguir cada mod en este repositorio compartido.
No utilizar `/releases/latest` del repositorio completo. Las tres ediciones heredan
los canales `destiny-dynasty` y `destinykingdoms` de `variants/destiny.json`.
Beta.26 fija Combat 0.3.2-gestos.4 en `mods/destiny-combat.jar` por URL de commit y SHA-256.
La versión de Smooth Player Animations se fija por URL oficial de Modrinth en la misma definición.
Actualizá ambas referencias juntas y verificá las tres ediciones al cambiar sus versiones.
La referencia de respaldo para el cliente de Core es 0.24.8. El launcher sigue su canal al jugar.
El canal anterior de Combat queda para los perfiles previos a esta migración.
Kingdoms conserva el nombre de archivo
de Factions y el ID de Fabric `destinykingdoms`. Los canales históricos de Combat Lite
y Kingdoms Lite no forman parte de la composición actual.

El compositor genera schemaVersion 2 y una instantánea con URL, tamaño y SHA-256.
Al pulsar Jugar se revisan los mods latest, se agrupan consultas y se usa ETag/304.
El nombre de destino estable permite sustituir el JAR sin duplicarlo. Sin conexión,
se conserva la última resolución instalada. Las modificaciones/eliminaciones locales
siguen protegidas; Reparar restaura explícitamente los archivos administrados.
Publicar en el canal solo builds compatibles con Minecraft, Java, Fabric y dependencias.

Para fijar un mod: usar su tag exacto en `release`, sin `channel`. El compositor
resuelve la URL y el checksum al publicar; no se comprueba latest durante el juego.

## Addons de terceros fijados (alpha.7)

Los manifiestos de `2026.0.1-alpha.7` fijan Create Big Cannons `5.11.4`,
Create: Copycats+ `3.0.10+mc.1.20.1-fabric` y Create Deco `2.0.1-1.20.1-fabric`
a URLs de archivos de versión concretos en Modrinth, con tamaño y SHA-256. No usan
`latest` ni un canal. Para cambiar cualquiera, elegir y revisar expresamente la nueva
versión, URL, licencia y digest en los tres manifiestos generados.

Create Cobblestone `1.5.1+fabric-1.20.1-163` se conserva como asset del pack bajo CC0.
Steam 'n' Rails y Create Railways Navigator ya estaban en el pack con las versiones
fijadas del manifiesto; alpha.7 conserva esos JAR y distribuye también sus avisos de
licencia/fuente en `mods/`.

## Publicar un mod

Desde un checkout limpio y actualizado de **Mod-Releases**:

```powershell
./tools/Publish-ModRelease.ps1 -RepositoryRoot . -ModId destiny-dynasty `
  -Version 0.1.1 -JarPath 'E:/destiny-realms/build/libs/destinydynasty-0.1.1.jar'
```

La versión y la ruta son ejemplos. Se publica un solo JAR, se verifica el digest y
se actualiza el canal únicamente después. Nunca se sobrescriben builds publicadas.
El comando no cambia la versión del pack. También se puede publicar una release estable desde GitHub con tag mod-<id>-<versión> y un único JAR <id>-<versión>.jar: el workflow de Mod-Releases actualiza su canal automáticamente. La sincronización verifica digest y es idempotente. El mismo script está aquí por conveniencia,
pero exige un checkout de Mod-Releases como RepositoryRoot y rechaza Modpack.

El repositorio privado puede usar `templates/publish-private-mod.yml`, adaptando
la selección del JAR cuando hay varios módulos. Necesita el secreto
`MOD_DISTRIBUTION_TOKEN` con Contents: write únicamente sobre Mod-Releases.
La configuración de ese secreto no se hace automáticamente ni se distribuye al cliente.

## Publicar el pack

Desde un checkout actualizado de Modpack, PowerShell 7 y GitHub CLI:

```powershell
./tools/Build-PackVariants.ps1 -RepositoryRoot . -PackDirectory 'E:/Pack-Normal' `
  -ContentDirectory . -Version 2026.0.2-alpha -OutputDirectory 'E:/Builds/2026.0.2-alpha' `
  -ReleaseNotesPath docs/RELEASE_NOTES-2026.0.2-alpha.md
./tools/Publish-PackVariants.ps1 -RepositoryRoot . -PreparedDirectory 'E:/Builds/2026.0.2-alpha'
```

Incluye las notas con `-ReleaseNotesPath`: deben resumir los cambios principales,
los requisitos para compilar y jugar, y el contenido de la release. El publicador
usa esas notas en la descripción de GitHub.

Omitir PackDirectory para regenerar usando el catálogo existente. Al cambiar el
catálogo conservar la ruta estable de Destiny Dynasty para que su override siga aplicando;
no volver a añadir otra copia del mismo mod con el nombre versionado del JAR.
Los assets se publican y verifican antes de actualizar los manifiestos. Las URLs de
archivos sin cambios se reutilizan, por lo que una release usada por un manifiesto
no debe borrarse sin consolidar antes sus assets. La migración inicial sí consolida
todas las referencias antes de retirar las releases anteriores.
