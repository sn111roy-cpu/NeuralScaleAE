$ErrorActionPreference = "Stop"
$Repo = Split-Path -Parent $PSScriptRoot
Set-Location $Repo

Write-Host "Reconstructing Adobe AE SDK subset..."
New-Item -ItemType Directory -Force -Path "$Repo\ae_sdk" | Out-Null
$parts = Get-ChildItem "$Repo\vendor\ae_sdk_min.b64.part*" | Sort-Object Name
if (-not $parts) { throw "Adobe SDK base64 parts are missing." }
$b64 = ($parts | ForEach-Object { Get-Content $_.FullName -Raw }) -join ""
$bytes = [Convert]::FromBase64String($b64)
$zip = "$Repo\ae_sdk\ae_sdk_min.zip"
[IO.File]::WriteAllBytes($zip, $bytes)
Expand-Archive -Path $zip -DestinationPath "$Repo\ae_sdk" -Force

if (-not (Test-Path "$Repo\extern\Maxine-VFX-SDK")) {
    New-Item -ItemType Directory -Force -Path "$Repo\extern" | Out-Null
    git clone --depth 1 https://github.com/NVIDIA-Maxine/Maxine-VFX-SDK.git "$Repo\extern\Maxine-VFX-SDK"
}

Write-Host "Generating PiPL resource..."
$intDir = "$Repo\build\pipl"
New-Item -ItemType Directory -Force -Path $intDir | Out-Null
$headers = "$Repo\ae_sdk\ae_min\Headers"
$piplTool = "$Repo\ae_sdk\ae_min\Resources\PiPLtool.exe"
$src = "$Repo\src\NeuralScalePiPL.r"
$rr = "$intDir\NeuralScalePiPL.rr"
$rrc = "$intDir\NeuralScalePiPL.rrc"
$rc = "$Repo\src\NeuralScalePiPL.rc"
cmd /c "cl /nologo /I `"$headers`" /EP `"$src`" > `"$rr`""
& $piplTool $rr $rrc
cmd /c "cl /nologo /D MSWindows /EP `"$rrc`" > `"$rc`""
if (-not (Test-Path $rc)) { throw "PiPL RC generation failed." }
Write-Host "Preparation complete."
