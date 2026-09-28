$ErrorActionPreference = "Stop"
$Repo = Split-Path -Parent $PSScriptRoot
Set-Location $Repo
& "$PSScriptRoot\prepare-open.ps1"
msbuild "$Repo\NeuralScaleOpen.vcxproj" /m /p:Configuration=Release /p:Platform=x64
if (-not (Test-Path "$Repo\build\open\Release\NeuralScaleOpenGPU.aex")) { throw "Expected Open GPU .aex was not built." }
