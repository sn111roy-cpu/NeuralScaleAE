$ErrorActionPreference = "Stop"
$Repo = Split-Path -Parent $PSScriptRoot
Set-Location $Repo

Write-Host "Assembling OpenScale.cpp..."
$parts = Get-ChildItem "$Repo\src\open_chunks\OpenScale.cpp.part*" | Sort-Object Name
if (-not $parts) { throw "OpenScale source chunks missing." }
$cpp = ($parts | ForEach-Object { Get-Content $_.FullName -Raw }) -join ""
[IO.File]::WriteAllText("$Repo\src\OpenScale.cpp", $cpp, [Text.UTF8Encoding]::new($false))

Write-Host "Preparing After Effects SDK build files..."
$aeRoot = "$Repo\extern\ae-sdk-community"
if (-not (Test-Path $aeRoot)) {
    git clone --depth 1 https://github.com/LeoChabrier/after-effects-python.git $aeRoot
}
$aeMin = "$Repo\ae_sdk\ae_min"
New-Item -ItemType Directory -Force -Path "$aeMin\Headers","$aeMin\Util","$aeMin\Resources" | Out-Null
Copy-Item "$aeRoot\Headers\*" "$aeMin\Headers\" -Recurse -Force
Copy-Item "$aeRoot\Util\*" "$aeMin\Util\" -Recurse -Force
Copy-Item "$aeRoot\Resources\PiPLtool.exe" "$aeMin\Resources\PiPLtool.exe" -Force

Write-Host "Generating Open GPU PiPL resource..."
$intDir = "$Repo\build\open\pipl"
New-Item -ItemType Directory -Force -Path $intDir | Out-Null
$headers = "$aeMin\Headers"
$piplTool = "$aeMin\Resources\PiPLtool.exe"
$src = "$Repo\src\OpenScalePiPL.r"
$rr = "$intDir\OpenScalePiPL.rr"
$rrc = "$intDir\OpenScalePiPL.rrc"
$rc = "$Repo\src\OpenScalePiPL.rc"
cmd /c "cl /nologo /I `"$headers`" /EP `"$src`" > `"$rr`""
if ($LASTEXITCODE -ne 0) { throw "PiPL preprocessing failed." }
& $piplTool $rr $rrc
if ($LASTEXITCODE -ne 0) { throw "PiPLtool failed." }
cmd /c "cl /nologo /D MSWindows /EP `"$rrc`" > `"$rc`""
if ($LASTEXITCODE -ne 0 -or -not (Test-Path $rc)) { throw "PiPL RC generation failed." }
