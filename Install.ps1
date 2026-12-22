# Install.ps1 - Installs Real Florida Overhaul v2.2.0 (Complete 5-Mod Real Miami Suite: 673 Labels in 10 Languages + 265 Native .dgtex Overrides + 5 Native Miami Radio Stations!)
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

function Ensure-ViseTextStoreConfig([string]$viseDir) {
    $iniPath = Join-Path $viseDir 'vise.ini'
    $lines = New-Object System.Collections.Generic.List[string]
    if (Test-Path -LiteralPath $iniPath) { foreach ($ln in (Get-Content -LiteralPath $iniPath)) { [void]$lines.Add([string]$ln) } } else { [void]$lines.Add('[vise]') }
    $inVise = $false; $viseEnd = -1; $hasMax = $false; $hasKib = $false; $changed = $false
    for ($i = 0; $i -lt $lines.Count; $i++) {
        $t = $lines[$i].Trim()
        if ($t -match '^\[(.+)\]$') {
            if ($inVise) { $viseEnd = $i; break }
            if ($Matches[1].ToLower() -eq 'vise') { $inVise = $true }
        } elseif ($inVise) {
            if ($t -match '^text_label_max_overrides\s*=\s*(\d+)') {
                $hasMax = $true
                if ([int]$Matches[1] -lt 1024) { $lines[$i] = 'text_label_max_overrides = 1024'; $changed = $true }
            } elseif ($t -match '^text_label_store_kib\s*=\s*(\d+)') {
                $hasKib = $true
                if ([int]$Matches[1] -lt 1024) { $lines[$i] = 'text_label_store_kib = 1024'; $changed = $true }
            }
        }
    }
    if (-not $inVise) {
        $lines.Insert(0, '[vise]'); $viseEnd = 1; $changed = $true
    } elseif ($viseEnd -lt 0) {
        $viseEnd = $lines.Count
    }
    if (-not $hasKib) { $lines.Insert($viseEnd, 'text_label_store_kib = 1024'); $changed = $true }
    if (-not $hasMax) { $lines.Insert($viseEnd, 'text_label_max_overrides = 1024'); $changed = $true }
    if ($changed) {
        [System.IO.File]::WriteAllLines($iniPath, $lines, (New-Object System.Text.UTF8Encoding($false)))
        Write-Host '  [OK] Configured vise.ini [vise]: text_label_max_overrides = 1024, text_label_store_kib = 1024 (+1,024 dedicated text slots!)' -ForegroundColor Cyan
    }
}

$target = Find-ViseDir $RunnerDir
if (-not $target) {
    $inputDir = Read-Host 'Enter your VISE / VODKA runner folder (the folder with vodka.exe and vise_core.dll)'
    $target = Find-ViseDir $inputDir
    if (-not $target) { throw 'Could not find vise_core.dll in that folder. Install VISE 0.9.5+ first.' }
}

Write-Host "Installing Real Florida Overhaul v2.2.0 (673 Labels in 10 Languages + 265 Native .dgtex + 5 Miami Radio Stations!) into: $target" -ForegroundColor Cyan

# 1. Install Luau scripts, configs, 10-language i18n modules & Real Miami Radio assets
$scriptsSrc = Join-Path $PSScriptRoot 'bin\scripts'
$scriptsDst = Join-Path $target 'scripts'
$libDst     = Join-Path $scriptsDst 'lib'
New-Item -ItemType Directory -Force -Path $scriptsDst, $libDst | Out-Null

foreach ($s in @('real_south_florida.luau', 'real_apps_vi.luau', 'real_brands_vi.luau', 'real_miami_radio.luau')) {
    Copy-Item -LiteralPath (Join-Path $scriptsSrc $s) -Destination (Join-Path $scriptsDst $s) -Force
}
foreach ($l in @('real_south_florida_places.luau', 'real_south_florida_i18n.luau', 'real_apps_vi_config.luau', 'real_apps_vi_i18n.luau', 'real_brands_vi_config.luau', 'real_miami_radio_config.luau')) {
    Copy-Item -LiteralPath (Join-Path $scriptsSrc "lib\$l") -Destination (Join-Path $libDst $l) -Force
}

# Copy Real Miami Radio tiles & default station_id.wav bumpers (preserving any existing user music tracks!)
$radioDst = Join-Path $scriptsDst 'real_miami_radio'
New-Item -ItemType Directory -Force -Path (Join-Path $radioDst 'tiles') | Out-Null
Copy-Item -Path (Join-Path $scriptsSrc 'real_miami_radio\tiles\*') -Destination (Join-Path $radioDst 'tiles') -Force
foreach ($st in (Get-ChildItem -LiteralPath (Join-Path $scriptsSrc 'real_miami_radio\stations') -Directory)) {
    $dstSt = Join-Path $radioDst ("stations\" + $st.Name)
    New-Item -ItemType Directory -Force -Path $dstSt | Out-Null
    Copy-Item -Path (Join-Path $st.FullName '*') -Destination $dstSt -Force
}
if (Test-Path -LiteralPath (Join-Path $PSScriptRoot 'Sync-Radio-Tracks.ps1')) {
    & (Join-Path $PSScriptRoot 'Sync-Radio-Tracks.ps1') -RunnerDir $target
} else {
    Copy-Item -LiteralPath (Join-Path $scriptsSrc 'lib\real_miami_radio_tracks.luau') -Destination (Join-Path $libDst 'real_miami_radio_tracks.luau') -Force
}

# Clean up legacy picture_bind PNG folders (now delivered natively as .dgtex with 0 picture_bind slots!)
foreach ($oldDir in @('real_apps_vi_icons', 'real_south_florida_blips')) {
    $od = Join-Path $scriptsDst $oldDir
    if (Test-Path -LiteralPath $od) { Remove-Item -LiteralPath $od -Recurse -Force }
}
Write-Host "  [OK] Installed Real South Florida v1.5.0 (312 places/roads in 10 languages + 10 native .dgtex map blips)" -ForegroundColor Green
Write-Host "  [OK] Installed Real Apps VI v1.5.0 (79 phone labels in 10 languages + 48 native .dgtex icons, in-app & wallpapers)" -ForegroundColor Green
Write-Host "  [OK] Installed Real Brands VI v1.5.0 (282 car/model/firearm labels + 109 native .dgtex badges, ammo & Wave 1+2 Miami jerseys)" -ForegroundColor Green
Write-Host "  [OK] Installed Real Miami Radio v1.0.0 (5 native Miami radio wheel stations: Power 96, Y100, 99 JAMZ, El Zol 106.7, Miami Vice 80s)" -ForegroundColor Green

# 2. Install all 4 modular .dgtex packs (245 total overrides — 0 picture_bind slots!)
$totalDgtex = 0
foreach ($pack in @('real-miami', 'real-brands', 'real-south-florida', 'real-apps')) {
    $src = Join-Path $PSScriptRoot "bin\mods\textures\$pack"
    $dst = Join-Path $target "mods\textures\$pack"
    if (Test-Path -LiteralPath $src) {
        if (Test-Path -LiteralPath $dst) { Remove-Item -LiteralPath $dst -Recurse -Force }
        New-Item -ItemType Directory -Force -Path $dst | Out-Null
        Copy-Item -Path (Join-Path $src '*') -Destination $dst -Recurse -Force
        $cnt = (Get-ChildItem -Path $dst -Recurse -Filter '*.dgtex').Count
        $totalDgtex += $cnt
        Write-Host "  [OK] Installed mods\textures\$pack ($cnt .dgtex)" -ForegroundColor Green
    }
}
Write-Host "  [OK] Total native .dgtex texture overrides installed: $totalDgtex" -ForegroundColor Cyan

# 3. Configure vise.ini for 1,024-slot dedicated VISE::_SET_TEXT_LABEL store
Ensure-ViseTextStoreConfig $target

# 4. Ensure vise-textures.asi can find data\ttdb on VODKA setups
$runnerTtdb = Join-Path $target 'data\ttdb'
$siblingTtdb = Join-Path (Split-Path -Parent $target) 'game\data\ttdb'
if (-not (Test-Path -LiteralPath $runnerTtdb) -and -not (Test-Path -LiteralPath $siblingTtdb)) {
    $gameDir = $null
    $vodkaCfg = Join-Path $env:APPDATA 'app.skuza.vodka\launcher-config.json'
    if (Test-Path -LiteralPath $vodkaCfg) {
        try { $gameDir = (Get-Content -LiteralPath $vodkaCfg -Raw | ConvertFrom-Json).paths.gameDir } catch {}
    }
    if (-not $gameDir -or -not (Test-Path -LiteralPath (Join-Path $gameDir 'data\ttdb'))) {
        $gameDir = Read-Host 'Enter your GTA VI game folder (the folder containing data\ttdb) so vise-textures.asi can hook it'
    }
    $gameTtdb = Join-Path $gameDir 'data\ttdb'
    if (Test-Path -LiteralPath $gameTtdb) {
        New-Item -ItemType Directory -Force -Path (Join-Path $target 'data') | Out-Null
        New-Item -ItemType Junction -Path $runnerTtdb -Target $gameTtdb | Out-Null
        Write-Host "  [OK] Linked $runnerTtdb -> $gameTtdb (zero-byte junction for vise-textures.asi)" -ForegroundColor Cyan
    }
}

# 5. Warn about conflicting legacy memory-patching ASIs
foreach ($legacy in @('mods\RealPlaces_BySFXenzo.asi', 'mods\RealBrands_BySFXenzo.asi')) {
    $lp = Join-Path $target $legacy
    if (Test-Path -LiteralPath $lp) {
        Write-Host ""
        Write-Host "NOTE: Legacy $legacy detected! Rename it to $legacy.disabled or remove it so it cannot conflict or crash." -ForegroundColor Yellow
    }
}

Write-Host ""
Write-Host "Real Florida Overhaul v2.2.0 installed cleanly! 673/1,024 native text slots (10 languages) + $totalDgtex .dgtex overrides + 5 Miami radio stations (0 gameui slots, 0 picture_bind slots!)." -ForegroundColor Green
