$ErrorActionPreference = "Stop"
$Repo = Split-Path -Parent $PSScriptRoot
Set-Location $Repo
& "$PSScriptRoot\prepare.ps1"
msbuild "$Repo\NeuralScale.vcxproj" /m /p:Configuration=Release /p:Platform=x64
if (-not (Test-Path "$Repo\build\Release\NeuralScaleRTX.aex")) { throw "Build completed without expected .aex output." }
Write-Host "Built: $Repo\build\Release\NeuralScaleRTX.aex"
