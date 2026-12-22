# Install.ps1 - Installs Real Florida Overhaul v2.0.0 (Complete Real Miami Suite: 187 .dgtex + 10 Map Blips + 18 Phone Apps & Wallpapers) into a VISE 0.9.5+ runner folder.
[CmdletBinding()]
param([string]$RunnerDir)
$ErrorActionPreference = 'Stop'

function Find-ViseDir([string]$hint) {
    $candidates = @()
    if ($hint) { $candidates += $hint }
    $vodkaCfg = Join-Path $env:APPDATA 'app.skuza.vodka\launcher-config.json'
    if (Test-Path -LiteralPath $vodkaCfg) {
        try {
            $exe = (Get-Content -LiteralPath $vodkaCfg -Raw | ConvertFrom-Json).paths.larpExe
            if ($exe) { $candidates += (Split-Path -Parent $exe) }
        } catch {}
    }
    $candidates += (Join-Path $env:LOCALAPPDATA 'VODKA')
    foreach ($c in $candidates) {
        if (-not $c) { continue }
        foreach ($d in @($c, (Join-Path $c 'bin'))) {
            if (Test-Path -LiteralPath (Join-Path $d 'vise_core.dll')) {
                return (Resolve-Path -LiteralPath $d).Path
            }
        }
    }
    return $null
}

$target = Find-ViseDir $RunnerDir
if (-not $target) {
    $inputDir = Read-Host 'Enter your VISE / VODKA runner folder (the folder with vodka.exe and vise_core.dll)'
    $target = Find-ViseDir $inputDir
    if (-not $target) {
        throw 'Could not find vise_core.dll in that folder. Install VISE 0.9.5+ first.'
    }
}

Write-Host "Installing Real Florida Overhaul v2.0.0 (Complete Real Miami Suite: 187 .dgtex + 10 Blips + 18 Apps & Wallpapers!) into: $target" -ForegroundColor Cyan

# 1. Install Luau scripts, configs, custom map blips & phone app assets
$scriptsSrc = Join-Path $PSScriptRoot 'bin\scripts'
$scriptsDst = Join-Path $target 'scripts'
$libDst     = Join-Path $scriptsDst 'lib'
$iconsDst   = Join-Path $scriptsDst 'real_apps_vi_icons'
$blipsDst   = Join-Path $scriptsDst 'real_south_florida_blips'
New-Item -ItemType Directory -Force -Path $scriptsDst, $libDst, $iconsDst, $blipsDst | Out-Null

foreach ($s in @('real_south_florida.luau', 'real_apps_vi.luau', 'real_brands_vi.luau')) {
    Copy-Item -LiteralPath (Join-Path $scriptsSrc $s) -Destination (Join-Path $scriptsDst $s) -Force
}
foreach ($l in @('real_south_florida_places.luau', 'real_apps_vi_config.luau', 'real_brands_vi_config.luau')) {
    Copy-Item -LiteralPath (Join-Path $scriptsSrc "lib\$l") -Destination (Join-Path $libDst $l) -Force
}
Get-ChildItem -Path (Join-Path $scriptsSrc 'real_apps_vi_icons') -Filter '*.png' | ForEach-Object {
    Copy-Item -LiteralPath $_.FullName -Destination (Join-Path $iconsDst $_.Name) -Force
}
Get-ChildItem -Path (Join-Path $scriptsSrc 'real_south_florida_blips') -Filter '*.png' | ForEach-Object {
    Copy-Item -LiteralPath $_.FullName -Destination (Join-Path $blipsDst $_.Name) -Force
}
Write-Host "  [OK] Installed Real South Florida v1.3.0 (154 places, parks & roads + 10 custom Miami map blips)" -ForegroundColor Green
Write-Host "  [OK] Installed Real Apps VI v1.3.0 (100% home screen: 18 apps / 36 icons + in-app branding + Miami wallpapers)" -ForegroundColor Green
Write-Host "  [OK] Installed Real Brands VI v1.3.0 (Compact HUD: 45 car makes + 46 iconic car models + 41 firearms)" -ForegroundColor Green

# 2. Install all Real Miami Signs .dgtex overrides + 82 3D Car Badge .dgtex overrides
$texSrc = Join-Path $PSScriptRoot 'bin\mods\textures\real-miami'
$texDst = Join-Path $target 'mods\textures\real-miami'
New-Item -ItemType Directory -Force -Path $texDst | Out-Null
$oldMall = Join-Path $texDst 'landmarks\aventura_mall_sign.dgtex'
if (Test-Path -LiteralPath $oldMall) { Remove-Item -LiteralPath $oldMall -Force }

$dgtexFiles = Get-ChildItem -Path $texSrc -Recurse -Filter '*.dgtex'
foreach ($f in $dgtexFiles) {
    $rel = $f.FullName.Substring($texSrc.Length).TrimStart('\')
    $dest = Join-Path $texDst $rel
    New-Item -ItemType Directory -Force -Path (Split-Path -Parent $dest) | Out-Null
    Copy-Item -LiteralPath $f.FullName -Destination $dest -Force
}
Write-Host "  [OK] Installed Real Miami Signs ($($dgtexFiles.Count) .dgtex texture overrides)" -ForegroundColor Green

$badgeSrc = Join-Path $PSScriptRoot 'bin\mods\textures\real-brands'
$badgeDst = Join-Path $target 'mods\textures\real-brands'
if (Test-Path -LiteralPath $badgeSrc) {
    if (Test-Path -LiteralPath $badgeDst) { Remove-Item -LiteralPath $badgeDst -Recurse -Force }
    New-Item -ItemType Directory -Force -Path $badgeDst | Out-Null
    Copy-Item -Path (Join-Path $badgeSrc '*') -Destination $badgeDst -Recurse -Force
    $bCnt = (Get-ChildItem -Path $badgeDst -Recurse -Filter '*.dgtex').Count
    Write-Host "  [OK] Installed Real Brands .dgtex Pack ($bCnt overrides: 82 car badges + Chevy gauge, 8 ammo boxes, 8 Miami jerseys/Rolex)" -ForegroundColor Green
}

# 3. Ensure vise-textures.asi can find data\ttdb on VODKA setups where vodka.exe lives outside the game folder
$runnerTtdb = Join-Path $target 'data\ttdb'
$siblingTtdb = Join-Path (Split-Path -Parent $target) 'game\data\ttdb'
if (-not (Test-Path -LiteralPath $runnerTtdb) -and -not (Test-Path -LiteralPath $siblingTtdb)) {
    $gameDir = $null
    $vodkaCfg = Join-Path $env:APPDATA 'app.skuza.vodka\launcher-config.json'
    if (Test-Path -LiteralPath $vodkaCfg) {
        try {
            $gameDir = (Get-Content -LiteralPath $vodkaCfg -Raw | ConvertFrom-Json).paths.gameDir
        } catch {}
    }
    if (-not $gameDir -or -not (Test-Path -LiteralPath (Join-Path $gameDir 'data\ttdb'))) {
        $gameDir = Read-Host 'Enter your GTA VI game folder (the folder containing data\ttdb) so vise-textures.asi can hook it'
    }
    $gameTtdb = Join-Path $gameDir 'data\ttdb'
    if (Test-Path -LiteralPath $gameTtdb) {
        New-Item -ItemType Directory -Force -Path (Join-Path $target 'data') | Out-Null
        New-Item -ItemType Junction -Path $runnerTtdb -Target $gameTtdb | Out-Null
        Write-Host "  [OK] Linked $runnerTtdb -> $gameTtdb (zero-byte junction for vise-textures.asi)" -ForegroundColor Cyan
    } else {
        Write-Host "  [WARN] Could not find data\ttdb in '$gameDir'. vise-textures.asi will stay in standby until <runner>\data\ttdb exists." -ForegroundColor Yellow
    }
}

# 4. Warn about conflicting legacy memory-patching ASIs
foreach ($legacy in @('mods\RealPlaces_BySFXenzo.asi', 'mods\RealBrands_BySFXenzo.asi')) {
    $lp = Join-Path $target $legacy
    if (Test-Path -LiteralPath $lp) {
        Write-Host ""
        Write-Host "NOTE: Legacy $legacy detected!" -ForegroundColor Yellow
        Write-Host "Rename it to $legacy.disabled (or remove it) so it does not conflict or cause 0xC0000005 crashes." -ForegroundColor Yellow
    }
}

Write-Host ""
Write-Host "Real Florida Overhaul v2.0.0 installed cleanly! Launch GTA VI and enjoy South Florida." -ForegroundColor Green
