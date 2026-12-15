# GTAIV Definitive Modpack installer. Start it with Install.bat (or: powershell -ExecutionPolicy Bypass -File installer\install.ps1).
# Options: -GamePath <folder with GTAIV.exe>  -DownloadsPath <folder with the downloads>  -CheckOnly (only check the downloads)
#          -Yes (no questions)  -Force (skip the clean-game check: only for a non-Steam copy you know is clean)
param([string]$GamePath, [string]$DownloadsPath, [switch]$CheckOnly, [switch]$Yes, [switch]$Force)

$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
$here = Split-Path -Parent $MyInvocation.MyCommand.Path
$root = Split-Path -Parent $here
$version = (Get-Content (Join-Path $root 'VERSION') -Raw).Trim()
Add-Type -Path (Join-Path $here 'Modpack.cs')

$CLEAN_EXE = '08759a5516f9837920ea504436236bbab89d0826a8e4d04ff106345177b5345d'   # Steam GTA IV Complete Edition 1.2.0.59
$PACK_EXE  = '3d90e7c516fa450ca002e5031e62c0f66b404590f33e6cc9793b0da4fffbfd0f'   # 1.0.8.0 from the Vanilla+ archive

function Say([string]$t, [string]$c = 'Gray') { Write-Host $t -ForegroundColor $c }
function Step([string]$t) { Write-Host ''; Write-Host "== $t" -ForegroundColor Cyan }
$script:started = $false
function Fail([string]$t) {
    Write-Host ''; Write-Host "STOPPED: $t" -ForegroundColor Red
    if ($script:started) { Write-Host 'The game folder was partly changed. Run Uninstall.bat to put it back as it was.' -ForegroundColor Red }
    else { Write-Host 'Nothing in the game folder was changed.' -ForegroundColor Red }
    exit 1
}
function Ask([string]$q) { if ($Yes) { return $true }; $a = Read-Host "$q [Y/N]"; return ($a -match '^(y|yes)$') }
function Read-Json([string]$p) { return (Get-Content -LiteralPath $p -Raw -Encoding UTF8 | ConvertFrom-Json) }
function Ensure-Dir([string]$p) { if (-not (Test-Path -LiteralPath $p)) { New-Item -ItemType Directory -Force -Path $p | Out-Null } }

Write-Host ''
Write-Host "  GTA IV Definitive Modpack $version" -ForegroundColor Yellow
Write-Host '  Vanilla+ (1.0.8.0) + every extra mod, merged and fixed' -ForegroundColor Yellow

# ---------------------------------------------------------------- game folder
Step 'Finding the game'
function Find-Game {
    $roots = New-Object System.Collections.Generic.List[string]
    foreach ($k in 'HKCU:\Software\Valve\Steam', 'HKLM:\SOFTWARE\WOW6432Node\Valve\Steam') {
        try {
            $sp = (Get-ItemProperty $k -ErrorAction Stop).SteamPath
            if (-not $sp) { $sp = (Get-ItemProperty $k -ErrorAction Stop).InstallPath }
            if ($sp) {
                $roots.Add($sp)
                $vdf = Join-Path $sp 'steamapps\libraryfolders.vdf'
                if (Test-Path $vdf) {
                    foreach ($m in [regex]::Matches((Get-Content $vdf -Raw), '"path"\s+"([^"]+)"')) { $roots.Add($m.Groups[1].Value.Replace('\\', '\')) }
                }
            }
        } catch {}
    }
    foreach ($r in ($roots | Select-Object -Unique)) {
        $p = Join-Path $r 'steamapps\common\Grand Theft Auto IV\GTAIV'
        if (Test-Path (Join-Path $p 'GTAIV.exe')) { return (Resolve-Path $p).Path }
    }
    return $null
}
if (-not $GamePath) { $GamePath = Find-Game }
if (-not $GamePath) {
    Say 'Could not find the Steam copy of GTA IV. Pick the folder that contains GTAIV.exe.' Yellow
    Add-Type -AssemblyName System.Windows.Forms
    $dlg = New-Object System.Windows.Forms.FolderBrowserDialog
    $dlg.Description = 'Folder that contains GTAIV.exe (usually ...\Grand Theft Auto IV\GTAIV)'
    if ($dlg.ShowDialog() -ne 'OK') { Fail 'No game folder chosen.' }
    $GamePath = $dlg.SelectedPath
}
$game = (Resolve-Path -LiteralPath $GamePath).Path.TrimEnd('\')
if (-not (Test-Path -LiteralPath (Join-Path $game 'GTAIV.exe'))) { Fail "GTAIV.exe is not in $game" }
Say "Game folder: $game"
$state = Join-Path (Split-Path -Parent $game) 'GTAIV-modpack-backup'
$work = Join-Path (Split-Path -Parent $game) 'GTAIV-modpack-work'

# ---------------------------------------------------------------- downloads
Step 'Checking the downloads'
$downloads = Read-Json (Join-Path $here 'downloads.json')
$ownDl = Join-Path $root 'downloads'
Ensure-Dir $ownDl
$dirs = New-Object System.Collections.Generic.List[string]
if ($DownloadsPath) { $dirs.Add($DownloadsPath) }
$dirs.Add($ownDl)
try { $dirs.Add((New-Object -ComObject Shell.Application).NameSpace('shell:Downloads').Self.Path) } catch {}
$dirs.Add((Join-Path $env:USERPROFILE 'Downloads'))
$candidates = @()
foreach ($d in ($dirs | Select-Object -Unique)) {
    if (Test-Path -LiteralPath $d) { $candidates += Get-ChildItem -LiteralPath $d -File -ErrorAction SilentlyContinue; $candidates += Get-ChildItem -LiteralPath $d -Directory -ErrorAction SilentlyContinue | ForEach-Object { Get-ChildItem -LiteralPath $_.FullName -File -ErrorAction SilentlyContinue } }
}
# hash cache so a second run does not re-read 15 GB
$cacheFile = Join-Path $ownDl '.hashes.json'
$cache = @{}
if (Test-Path $cacheFile) { (Read-Json $cacheFile).PSObject.Properties | ForEach-Object { $cache[$_.Name] = $_.Value } }
function Get-Sha256Cached($f) {
    $key = "$($f.FullName)|$($f.Length)|$($f.LastWriteTimeUtc.Ticks)"
    if (-not $cache.ContainsKey($key)) {
        if ($f.Length -gt 200MB) { Say ("  checking {0} ({1:N1} GB)..." -f $f.Name, ($f.Length / 1GB)) }
        $cache[$key] = [Modpack]::Sha256($f.FullName)
        $cache | ConvertTo-Json | Set-Content -LiteralPath $cacheFile -Encoding UTF8
    }
    return $cache[$key]
}
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$found = @{}; $missing = @(); $wrong = @()
foreach ($d in $downloads) {
    $hit = $null; $sameSize = @($candidates | Where-Object { $_.Length -eq $d.size })
    foreach ($f in $sameSize) { if ((Get-Sha256Cached $f) -eq $d.sha256) { $hit = $f.FullName; break } }
    if (-not $hit -and $d.direct) {
        $dest = Join-Path $ownDl $d.file
        Say "  downloading $($d.file) from GitHub..."
        try {
            Invoke-WebRequest -UseBasicParsing -Uri $d.direct -OutFile $dest
            if ([Modpack]::Sha256($dest) -eq $d.sha256) { $hit = $dest } else { Remove-Item -LiteralPath $dest; Say "  $($d.file) on GitHub has changed since this modpack was made." Yellow }
        } catch { Say "  download failed: $($_.Exception.Message)" Yellow }
    }
    if ($hit) { $found[$d.id] = $hit; Say ("  OK  {0}" -f $d.name) Green }
    else {
        $missing += $d
        $byName = @($candidates | Where-Object { $_.Name -eq $d.file })
        if ($byName.Count -gt 0) { $wrong += $d }
        Say ("  --  {0}" -f $d.name) Red
    }
}
if ($missing.Count -gt 0) {
    Write-Host ''
    Say "$($missing.Count) download(s) missing. Get these (exact versions) and put them in your Downloads folder or in:" Yellow
    Say "  $ownDl" Yellow
    foreach ($d in $missing) { Write-Host ''; Say "  $($d.name)" White; Say "    from: $(if ($d.get) { $d.get } else { $d.page })"; Say "    file: $($d.file)  ($('{0:N0}' -f $d.size) bytes)" }
    if ($wrong.Count -gt 0) { Write-Host ''; Say ('A file with the right name but different contents was found for: ' + (($wrong | ForEach-Object { $_.id }) -join ', ') + '. The mod was probably updated; this modpack needs the version listed in the README.') Yellow }
    Write-Host ''
    if (-not $Yes -and (Ask 'Open the download pages in your browser now?')) { foreach ($d in $missing) { Start-Process ($d.page) } }
    Fail 'Run Install.bat again when the downloads are there.'
}
Say 'All downloads present and verified.' Green
if ($CheckOnly) { exit 0 }

# ---------------------------------------------------------------- checks
Step 'Checking the game and this PC'
if (Get-Process -Name GTAIV, PlayGTAIV -ErrorAction SilentlyContinue) { Fail 'GTA IV is running. Close it first.' }
if (Test-Path -LiteralPath (Join-Path $state 'installed.json')) { Fail "The modpack is already installed (see $state). Run Uninstall.bat first to start over." }
$exe = [Modpack]::Sha256((Join-Path $game 'GTAIV.exe'))
if ($exe -eq $PACK_EXE) { Fail 'This game is already downgraded / modded. The modpack must go on a clean copy: uninstall GTA IV in Steam, delete what is left of its folder, install it again, then run this.' }
if ($exe -ne $CLEAN_EXE -and -not $Force) { Fail 'GTAIV.exe is not the current Steam version (1.2.0.59). Make it clean (Steam: Properties > Installed Files > Verify), or use -Force if you are sure it is a clean copy.' }
if (Test-Path -LiteralPath (Join-Path $game 'plugins')) { if (-not $Force) { Fail 'The game folder already has a plugins folder (other mods?). Start from a clean copy, or use -Force.' } }
$tar = Join-Path $env:SystemRoot 'System32\tar.exe'
$seven = @("$env:ProgramFiles\7-Zip\7z.exe", "${env:ProgramFiles(x86)}\7-Zip\7z.exe") | Where-Object { Test-Path $_ } | Select-Object -First 1
if (-not (Test-Path $tar) -and -not $seven) { Fail 'Neither Windows tar.exe nor 7-Zip was found. Install 7-Zip (7-zip.org) and run this again.' }
$csc = Join-Path $env:WINDIR 'Microsoft.NET\Framework\v4.0.30319\csc.exe'
if (-not (Test-Path $csc)) { Fail '.NET Framework 4 (csc.exe) is missing. It is part of Windows 10/11; enable ".NET Framework 4.8" in Windows Features.' }
$drive = Get-PSDrive -Name ($game.Substring(0, 1))
$needGB = 22
if ($drive.Free -lt $needGB * 1GB) { Fail ("The game drive needs about {0} GB free (it has {1:N1} GB): ~12 GB stays (mods), ~3 GB backup, the rest is temporary." -f $needGB, ($drive.Free / 1GB)) }
Say ("Clean game, {0:N0} GB free, tools OK." -f ($drive.Free / 1GB)) Green

Write-Host ''
Say 'Ready. This will:' White
Say "  - back up every game file it replaces to $state"
Say '  - install the Vanilla+ archive (downgrades the game to 1.0.8.0, restores the cut radio songs)'
Say '  - add all the extra mods, the merges and the fixes, then check every file'
Say '  - install the Microsoft Visual C++ 2005 x86 runtime if it is missing (needs admin, Windows asks)'
Say 'It takes 10-30 minutes, mostly unpacking. Do not run Steam "Verify" afterwards: that undoes the downgrade.' Yellow
if (-not (Ask 'Install now?')) { Fail 'Cancelled.' }

# ---------------------------------------------------------------- plan
$files = Read-Json (Join-Path $here 'files.json')
$packFiles = Get-Content (Join-Path $here 'pack-files.txt') | Where-Object { $_ }
$needed = @{}   # archive id -> set of members
function Need($a, $m) { if (-not $needed.ContainsKey($a)) { $needed[$a] = New-Object System.Collections.Generic.HashSet[string] }; [void]$needed[$a].Add($m) }
$uses = @{}
foreach ($f in $files) {
    switch ($f.op) {
        'copy'  { Need $f.archive $f.member; $k = "$($f.archive)|$($f.member)"; $uses[$k] = 1 + [int]$uses[$k] }
        'patch' { $p = Read-Json (Join-Path $here $f.patch); Need $p.base.archive $p.base.member; $f | Add-Member -NotePropertyName data -NotePropertyValue $p }
        'build' { $r = Read-Json (Join-Path $here $f.recipe); foreach ($s in $r.sources) { Need $s.archive $s.member }; $f | Add-Member -NotePropertyName data -NotePropertyValue $r }
        'charswitch-dll' { Need 'charswitch' 'scripts/CharacterSwitch.cs' }
    }
}

# ---------------------------------------------------------------- backup
Step 'Backing up the files that will be replaced'
Ensure-Dir $state
$script:started = $true
$added = New-Object System.Collections.Generic.List[string]
$touched = @($packFiles) + @($files | ForEach-Object { $_.path }) | Select-Object -Unique
$n = 0
foreach ($rel in $touched) {
    $src = Join-Path $game ($rel -replace '/', '\')
    if (Test-Path -LiteralPath $src) {
        $dst = Join-Path $state ('files\' + ($rel -replace '/', '\'))
        Ensure-Dir (Split-Path -Parent $dst)
        Copy-Item -LiteralPath $src -Destination $dst -Force; $n++
    } else { $added.Add($rel) }
}
$added | Set-Content -LiteralPath (Join-Path $state 'added.txt') -Encoding UTF8
Say "$n file(s) backed up, $($added.Count) new file(s) will be added." Green

# ---------------------------------------------------------------- runtime
Step 'Visual C++ 2005 x86 runtime'
$vc = Get-ChildItem 'HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall', 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall' -ErrorAction SilentlyContinue |
      ForEach-Object { (Get-ItemProperty $_.PSPath -ErrorAction SilentlyContinue).DisplayName } | Where-Object { $_ -match 'Visual C\+\+ 2005 Redistributable' -and $_ -notmatch 'x64' }
if ($vc) { Say 'Already installed.' Green }
else {
    $wg = Get-Command winget -ErrorAction SilentlyContinue
    if ($wg) {
        & winget install --id Microsoft.VCRedist.2005.x86 -e --accept-package-agreements --accept-source-agreements | Out-Host
        if ($LASTEXITCODE -ne 0) { Say 'winget could not install it: install "Visual C++ 2005 Redistributable (x86)" by hand, otherwise the game shows "Error" at start.' Yellow }
    }
    else { Say 'winget not found: install "Visual C++ 2005 Redistributable (x86)" from Microsoft by hand, otherwise the game shows "Error" at start.' Yellow }
}

# ---------------------------------------------------------------- unpack
function Expand-Archive2([string]$archive, [string]$dest, [string[]]$members) {
    Ensure-Dir $dest
    $ok = $false
    if (Test-Path $tar) {
        if ($members) { & $tar -xf $archive -C $dest -- $members } else { & $tar -xf $archive -C $dest }
        $ok = ($LASTEXITCODE -eq 0)
    }
    if (-not $ok -and $seven) {
        Say '  Windows tar could not read it, trying 7-Zip...' Yellow
        if ($members) { & $seven x -y "-o$dest" $archive $members | Out-Null } else { & $seven x -y "-o$dest" $archive | Out-Null }
        $ok = ($LASTEXITCODE -eq 0)
    }
    if (-not $ok) { Fail "Could not unpack $archive" }
}
Step 'Installing the Vanilla+ archive (5.4 GB, takes a while)'
Expand-Archive2 $found['pack'] $game $null
Say 'Done.' Green

Step 'Unpacking the extra mods'
if (Test-Path -LiteralPath $work) { Remove-Item -LiteralPath $work -Recurse -Force }
Ensure-Dir $work
# pack files used as a base: take them from the game folder now, before anything changes them
foreach ($m in $needed['pack']) {
    $dst = Join-Path $work ('pack\' + ($m -replace '/', '\')); Ensure-Dir (Split-Path -Parent $dst)
    Copy-Item -LiteralPath (Join-Path $game ($m -replace '/', '\')) -Destination $dst
}
foreach ($a in $needed.Keys) {
    if ($a -eq 'pack') { continue }
    Say "  $a"
    Expand-Archive2 $found[$a] (Join-Path $work $a) ([string[]]$needed[$a])
}
function Member-Path($a, $m) {
    $p = Join-Path $work ($a + '\' + ($m -replace '/', '\'))
    if (-not (Test-Path -LiteralPath $p)) { Fail "Expected file missing after unpacking: $a : $m" }
    return $p
}

# ---------------------------------------------------------------- apply
Step 'Installing mods, merges and fixes'
foreach ($f in $files) {
    $dst = Join-Path $game ($f.path -replace '/', '\')
    Ensure-Dir (Split-Path -Parent $dst)
    $tmp = "$dst.modpack-new"
    switch ($f.op) {
        'copy' {
            $src = Member-Path $f.archive $f.member
            if ($uses["$($f.archive)|$($f.member)"] -eq 1) { Move-Item -LiteralPath $src -Destination $tmp -Force } else { Copy-Item -LiteralPath $src -Destination $tmp -Force }
        }
        'file'  { Copy-Item -LiteralPath $found[$f.download] -Destination $tmp -Force }
        'write' { [Modpack]::WriteText($tmp, $f.text) }
        'patch' {
            $base = Member-Path $f.data.base.archive $f.data.base.member
            if ([Modpack]::Sha1($base) -ne $f.data.base.sha1) { Fail "Unexpected base file for $($f.path)" }
            $lines = [Modpack]::Lines($base)
            $ops = @($f.data.ops)
            for ($i = $ops.Count - 1; $i -ge 0; $i--) {
                $o = $ops[$i]; $a = [int]$o[0]; $b = [int]$o[1]
                $lines.RemoveRange($a, $b - $a)
                if ($o[2]) { $lines.InsertRange($a, [string[]]@($o[2])) }
            }
            [Modpack]::WriteLines($tmp, $lines)
        }
        'build' {
            $r = $f.data
            $srcs = [string[]]@($r.sources | ForEach-Object { Member-Path $_.archive $_.member })
            $kind = New-Object int[] $r.ops.Count; $si = New-Object int[] $r.ops.Count; $off = New-Object long[] $r.ops.Count; $len = New-Object long[] $r.ops.Count
            for ($i = 0; $i -lt $r.ops.Count; $i++) {
                $o = $r.ops[$i]
                if ($o[0] -eq 'L') { $kind[$i] = 0; $len[$i] = [long]$o[1] } else { $kind[$i] = 1; $si[$i] = [int]$o[1]; $off[$i] = [long]$o[2]; $len[$i] = [long]$o[3] }
            }
            [Modpack]::Build($tmp, $srcs, $kind, $si, $off, $len, $r.literal_z)
        }
        'charswitch-dll' {
            $p = Read-Json (Join-Path $here 'patches\CharacterSwitch.cs.json')
            $base = Member-Path 'charswitch' 'scripts/CharacterSwitch.cs'
            if ([Modpack]::Sha1($base) -ne $p.base.sha1) { Fail 'Unexpected CharacterSwitch.cs in the Character Switch download.' }
            $lines = [Modpack]::Lines($base); $ops = @($p.ops)
            for ($i = $ops.Count - 1; $i -ge 0; $i--) { $o = $ops[$i]; $a = [int]$o[0]; $b = [int]$o[1]; $lines.RemoveRange($a, $b - $a); if ($o[2]) { $lines.InsertRange($a, [string[]]@($o[2])) } }
            $cs = Join-Path $work 'CharacterSwitch.cs'
            [Modpack]::WriteLines($cs, $lines)
            if ([Modpack]::Sha1($cs) -ne $p.sha1) { Fail 'The Character Switch patch did not apply cleanly.' }
            & $csc -nologo -nowarn:0169,0414 -platform:x86 -target:library -optimize "-out:$tmp" "-r:$(Join-Path $game 'IVSDKDotNetWrapper.dll')" -r:System.Numerics.dll $cs | Out-Host
            if ($LASTEXITCODE -ne 0) { Fail 'Building the Character Switch script failed (see above).' }
        }
    }
    if ($f.op -ne 'charswitch-dll') {
        $h = [Modpack]::Sha1($tmp)
        if ($h -ne $f.sha1) { Remove-Item -LiteralPath $tmp -Force; Fail "Check failed for $($f.path) (got $h). Please report this." }
    }
    Move-Item -LiteralPath $tmp -Destination $dst -Force
    Say "  $($f.path)" DarkGray
}

# ---------------------------------------------------------------- finish
Step 'Cleaning up'
Remove-Item -LiteralPath $work -Recurse -Force
@{ version = $version; date = (Get-Date).ToString('s'); game = $game } | ConvertTo-Json | Set-Content -LiteralPath (Join-Path $state 'installed.json') -Encoding UTF8
Write-Host ''
Say "Installed: GTA IV Definitive Modpack $version" Green
Say 'Next (see the README, "After installing"):' White
Say '  1. Start the game from Steam (or PlayGTAIV.exe), never through the Rockstar Games Launcher.'
Say '  2. Settings > Graphics: Graphics API = Vulkan (if it crashes, delete d3d9.cfg in the game folder and leave it).'
Say '  3. Traffic Density 100. Start a NEW game (old 1.2 saves need converting, see README).'
Say '  4. Never run Steam "Verify integrity" - it undoes the downgrade. To remove the modpack use Uninstall.bat.'
