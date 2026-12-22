# Uninstall.ps1 - Removes Real Florida Overhaul (all Real Miami Suite mods) from a VISE runner folder.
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
foreach ($dirRel in @('scripts\real_apps_vi_icons', 'scripts\real_south_florida_blips', 'scripts\real_miami_radio', 'scripts\real_south_florida_icons', 'mods\stream\real-miami-roads', 'mods\stream\real-miami-storefronts', 'mods\textures\real-miami', 'mods\textures\real-brands', 'mods\textures\real-south-florida', 'mods\textures\real-apps')) {
    $d = Join-Path $target $dirRel
    if (Test-Path -LiteralPath $d) { Remove-Item -LiteralPath $d -Recurse -Force; Write-Host "Removed $d" }
}

# The Big W
foreach ($rel in @('scripts\the_big_w.luau', 'scripts\lib\big_w_config.luau', 'scripts\lib\big_w_layout.luau',
        'scripts\big_w\patio_loop.wav', 'scripts\big_w\drink.wav', 'scripts\big_w\eat.wav', 'scripts\big_w\big_w_icon.png', 'scripts\big_w\music\README.txt')) {
    $p = Join-Path $target $rel
    if (Test-Path -LiteralPath $p) { Remove-Item -LiteralPath $p -Force; Write-Host "Removed $p" }
}
foreach ($f in @(Get-ChildItem -Path (Join-Path $target 'mods\stream\addon\bigw_*') -ErrorAction SilentlyContinue)) {
    Remove-Item -LiteralPath $f.FullName -Force; Write-Host "Removed $($f.FullName)"
}
# Folders go only when they are empty, so your own music stays
foreach ($rel in @('scripts\big_w\music', 'scripts\big_w', 'mods\stream\addon')) {
    $d = Join-Path $target $rel
    if ((Test-Path -LiteralPath $d) -and -not (Get-ChildItem -LiteralPath $d -Force)) { Remove-Item -LiteralPath $d -Force }
}

Write-Host 'Real Florida Overhaul cleanly uninstalled. Stock GTA VI files were never modified.' -ForegroundColor Green
