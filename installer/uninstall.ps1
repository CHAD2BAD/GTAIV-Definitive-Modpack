# Puts the game folder back the way it was before install.ps1 ran. Your saves (GTAIV\Savefiles) are kept.
param([string]$GamePath, [switch]$Yes)
$ErrorActionPreference = 'Stop'

function Say([string]$t, [string]$c = 'Gray') { Write-Host $t -ForegroundColor $c }
function Fail([string]$t) { Write-Host ''; Write-Host "STOPPED: $t" -ForegroundColor Red; exit 1 }

if (-not $GamePath) {
    foreach ($k in 'HKCU:\Software\Valve\Steam', 'HKLM:\SOFTWARE\WOW6432Node\Valve\Steam') {
        try {
            $sp = (Get-ItemProperty $k -ErrorAction Stop).SteamPath
            $libs = @($sp)
            $vdf = Join-Path $sp 'steamapps\libraryfolders.vdf'
            if (Test-Path $vdf) { foreach ($m in [regex]::Matches((Get-Content $vdf -Raw), '"path"\s+"([^"]+)"')) { $libs += $m.Groups[1].Value.Replace('\\', '\') } }
            foreach ($l in $libs) {
                $p = Join-Path $l 'steamapps\common\Grand Theft Auto IV\GTAIV'
                if (Test-Path (Join-Path (Split-Path -Parent $p) 'GTAIV-modpack-backup')) { $GamePath = $p; break }
            }
        } catch {}
        if ($GamePath) { break }
    }
}
if (-not $GamePath) { Fail 'Could not find the game. Run: Uninstall.bat -GamePath "...\Grand Theft Auto IV\GTAIV"' }
$game = (Resolve-Path -LiteralPath $GamePath).Path.TrimEnd('\')
$state = Join-Path (Split-Path -Parent $game) 'GTAIV-modpack-backup'
if (-not (Test-Path -LiteralPath (Join-Path $state 'added.txt'))) { Fail "No modpack backup found next to $game" }
if (Get-Process -Name GTAIV, PlayGTAIV -ErrorAction SilentlyContinue) { Fail 'GTA IV is running. Close it first.' }

Say "Game folder: $game"
Say 'This deletes every file the modpack added and puts back every file it replaced. Saves in GTAIV\Savefiles stay.' White
if (-not $Yes) { if ((Read-Host 'Uninstall now? [Y/N]') -notmatch '^(y|yes)$') { Fail 'Cancelled.' } }

$work = Join-Path (Split-Path -Parent $game) 'GTAIV-modpack-work'
if (Test-Path -LiteralPath $work) { Remove-Item -LiteralPath $work -Recurse -Force }
$dirs = New-Object System.Collections.Generic.HashSet[string]
foreach ($rel in (Get-Content -LiteralPath (Join-Path $state 'added.txt') | Where-Object { $_ })) {
    $p = Join-Path $game ($rel -replace '/', '\')
    if (Test-Path -LiteralPath $p) { Remove-Item -LiteralPath $p -Force }
    if (Test-Path -LiteralPath "$p.modpack-new") { Remove-Item -LiteralPath "$p.modpack-new" -Force }
    [void]$dirs.Add((Split-Path -Parent $p))
}
$bk = Join-Path $state 'files'
$n = 0
if (Test-Path -LiteralPath $bk) {
    foreach ($f in (Get-ChildItem -LiteralPath $bk -Recurse -File)) {
        $rel = $f.FullName.Substring($bk.Length + 1)
        $dst = Join-Path $game $rel
        if (Test-Path -LiteralPath "$dst.modpack-new") { Remove-Item -LiteralPath "$dst.modpack-new" -Force }
        Copy-Item -LiteralPath $f.FullName -Destination $dst -Force; $n++
    }
}
# remove folders the modpack created that are now empty (deepest first)
foreach ($d in ($dirs | Sort-Object Length -Descending)) {
    $cur = $d
    while ($cur.Length -gt $game.Length -and (Test-Path -LiteralPath $cur) -and -not (Get-ChildItem -LiteralPath $cur -Force)) {
        Remove-Item -LiteralPath $cur -Force; $cur = Split-Path -Parent $cur
    }
}
Remove-Item -LiteralPath $state -Recurse -Force
Say "Done: $n file(s) restored. Some files the mods made while you played (logs, settings) may be left in plugins, IVSDKDotNet, update; delete those folders too for a fully clean game, or run Steam Verify." Green
