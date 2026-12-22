# Uninstall.ps1 - Removes Real Florida Overhaul (all 5 Real Miami Suite mods) from a VISE runner folder.
[CmdletBinding()]
param([string]$RunnerDir)
$ErrorActionPreference = 'Stop'

$target = $RunnerDir
if (-not $target) {
    $vodkaCfg = Join-Path $env:APPDATA 'app.skuza.vodka\launcher-config.json'
    if (Test-Path -LiteralPath $vodkaCfg) {
        try { $target = Split-Path -Parent (Get-Content -LiteralPath $vodkaCfg -Raw | ConvertFrom-Json).paths.larpExe } catch {}
    }
}
if (-not $target -or -not (Test-Path -LiteralPath $target)) {
    $target = Read-Host 'Enter your VISE / VODKA runner folder'
}

$files = @(
    'scripts\real_south_florida.luau',
    'scripts\lib\real_south_florida_places.luau',
    'scripts\lib\real_south_florida_i18n.luau',
    'scripts\real_apps_vi.luau',
    'scripts\lib\real_apps_vi_config.luau',
    'scripts\lib\real_apps_vi_i18n.luau',
    'scripts\real_brands_vi.luau',
    'scripts\lib\real_brands_vi_config.luau',
    'scripts\real_miami_radio.luau',
    'scripts\lib\real_miami_radio_config.luau',
    'scripts\lib\real_miami_radio_tracks.luau'
)
foreach ($rel in $files) {
    $p = Join-Path $target $rel
    if (Test-Path -LiteralPath $p) { Remove-Item -LiteralPath $p -Force; Write-Host "Removed $p" }
}
foreach ($dirRel in @('scripts\real_apps_vi_icons', 'scripts\real_south_florida_blips', 'scripts\real_miami_radio', 'mods\textures\real-miami', 'mods\textures\real-brands', 'mods\textures\real-south-florida', 'mods\textures\real-apps')) {
    $d = Join-Path $target $dirRel
    if (Test-Path -LiteralPath $d) { Remove-Item -LiteralPath $d -Recurse -Force; Write-Host "Removed $d" }
}

Write-Host 'Real Florida Overhaul cleanly uninstalled. Stock GTA VI files were never modified.' -ForegroundColor Green
