$ErrorActionPreference = "Stop"
$Repo = Split-Path -Parent $PSScriptRoot
Set-Location $Repo

Write-Host "Assembling NeuralScale.cpp..."
$srcParts = Get-ChildItem "$Repo\src\chunks\NeuralScale.cpp.part*" | Sort-Object Name
if (-not $srcParts) { throw "NeuralScale.cpp source chunks are missing." }
$cpp = ($srcParts | ForEach-Object { Get-Content $_.FullName -Raw }) -join ""
[IO.File]::WriteAllText("$Repo\src\NeuralScale.cpp", $cpp, [Text.UTF8Encoding]::new($false))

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
if (Test-Path "$aeRoot\Resources\AE_General.r") {
    Copy-Item "$aeRoot\Resources\AE_General.r" "$aeMin\Resources\AE_General.r" -Force
}

Write-Host "Preparing NVIDIA Maxine VFX headers/proxies..."
if (-not (Test-Path "$Repo\extern\Maxine-VFX-SDK")) {
    New-Item -ItemType Directory -Force -Path "$Repo\extern" | Out-Null
    git clone --depth 1 https://github.com/NVIDIA-Maxine/Maxine-VFX-SDK.git "$Repo\extern\Maxine-VFX-SDK"
}

Write-Host "Generating PiPL resource..."
$intDir = "$Repo\build\pipl"
New-Item -ItemType Directory -Force -Path $intDir | Out-Null
$headers = "$aeMin\Headers"
$piplTool = "$aeMin\Resources\PiPLtool.exe"
$src = "$Repo\src\NeuralScalePiPL.r"
$rr = "$intDir\NeuralScalePiPL.rr"
$rrc = "$intDir\NeuralScalePiPL.rrc"
$rc = "$Repo\src\NeuralScalePiPL.rc"
cmd /c "cl /nologo /I `"$headers`" /EP `"$src`" > `"$rr`""
if ($LASTEXITCODE -ne 0) { throw "PiPL preprocessing failed." }
& $piplTool $rr $rrc
if ($LASTEXITCODE -ne 0) { throw "PiPLtool failed." }
cmd /c "cl /nologo /D MSWindows /EP `"$rrc`" > `"$rc`""
if ($LASTEXITCODE -ne 0 -or -not (Test-Path $rc)) { throw "PiPL RC generation failed." }

Write-Host "Preparation complete."
