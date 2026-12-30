# Actualiza solo las referencias de reserva locales. El canal y los releases no se escriben.
[CmdletBinding()]
param(
    [string]$ChannelPath,
    [switch]$Check
)
$ErrorActionPreference = 'Stop'
$repo = Join-Path $PSScriptRoot '..'
$paths = 'base/manifest.json', 'manifests/destiny.json', 'manifests/destiny-lite.json', 'manifests/destiny-staff.json'
$entries = foreach ($relative in $paths) {
    $file = Join-Path $repo $relative
    $text = [IO.File]::ReadAllText($file)
    $mods = @(($text | ConvertFrom-Json).files | Where-Object { $_.modId -eq 'destinydynasty' })
    if ($mods.Count -ne 1 -or $mods[0].path -cne 'mods/destiny-dynasty.jar') {
        throw "Se esperaba una entrada de Core en $relative."
    }
    [pscustomobject]@{Path=$file; Text=$text; Mod=$mods[0]}
}

# La validación habitual es reproducible sin depender de la disponibilidad de GitHub.
if ($Check -and !$ChannelPath) {
    $target = $entries[0].Mod
} else {
    $channel = if ($ChannelPath) {
        Get-Content -Raw -LiteralPath $ChannelPath | ConvertFrom-Json
    } else {
        Invoke-RestMethod 'https://raw.githubusercontent.com/Destiny-Dynasty/Mod-Releases/main/channels/destiny-dynasty.json'
    }
    if ($channel.draft -ne $false -or $channel.prerelease -ne $false -or
        $channel.tag_name -cnotmatch '^mod-destiny-dynasty-(\d+\.\d+\.\d+)$') {
        throw 'El canal debe identificar una versión estable publicada de Core.'
    }
    $name = "destiny-dynasty-$($Matches[1]).jar"
    $url = "https://github.com/Destiny-Dynasty/Mod-Releases/releases/download/$($channel.tag_name)/$name"
    $asset = $channel.assets[0]
    if ($channel.assets.Count -ne 1 -or $asset.name -cne $name -or
        $asset.browser_download_url -cne $url -or $asset.digest -cnotmatch '^sha256:([0-9a-f]{64})$') {
        throw 'El archivo del canal no corresponde a la versión publicada.'
    }
    $target = @{url=$url; size=[long]$asset.size; sha256=$Matches[1]}
}
if ($target.size -le 0 -or $target.sha256 -cnotmatch '^[0-9a-f]{64}$' -or
    $target.url -cnotmatch '^https://github\.com/Destiny-Dynasty/Mod-Releases/releases/download/mod-destiny-dynasty-(\d+\.\d+\.\d+)/destiny-dynasty-\1\.jar$') {
    throw 'La referencia de reserva de Core es inválida.'
}
$changes = foreach ($entry in $entries) {
    $text = $entry.Text
    foreach ($field in 'url','size','sha256') {
        $old = $entry.Mod.$field
        $new = $target.$field
        if ($old -ceq $new) { continue }
        if ($Check) { throw "Core desactualizado en $($entry.Path) ($field). Ejecute tools/Sync-CoreFallback.ps1." }
        # Cambiar solo los valores de Core y conservar formato y saltos de línea.
        $old = ConvertTo-Json -Compress -InputObject $old
        $new = ConvertTo-Json -Compress -InputObject $new
        $pattern = [regex]::new('("' + $field + '"\s*:\s*)' + [regex]::Escape($old) + '(?=\s*[,}])')
        if ($pattern.Matches($text).Count -ne 1) { throw "Referencia ambigua en $($entry.Path)" }
        $text = $pattern.Replace($text, { param($m) $m.Groups[1].Value + $new })
    }
    if ($text -cne $entry.Text) { [pscustomobject]@{Path=$entry.Path; Text=$text} }
}
foreach ($change in $changes) { [IO.File]::WriteAllText($change.Path, $change.Text, [Text.UTF8Encoding]::new($false)) }
Write-Output "Core verificado en la base y las tres variantes · $($target.url)"
