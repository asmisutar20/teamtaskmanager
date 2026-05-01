$ErrorActionPreference = "Stop"

Set-Location $PSScriptRoot

$mongoService = Get-Service MongoDB -ErrorAction SilentlyContinue
if (-not $mongoService) {
  Write-Host "MongoDB is not installed. Run: winget install MongoDB.Server"
  exit 1
}

if ($mongoService.Status -ne "Running") {
  Start-Service MongoDB
}

if (-not (Test-Path ".\backend\.env")) {
  Copy-Item ".\backend\.env.example" ".\backend\.env"
}

if (-not (Test-Path ".\backend\node_modules")) {
  Push-Location ".\backend"
  npm install
  Pop-Location
}

$port = Get-NetTCPConnection -LocalPort 5000 -State Listen -ErrorAction SilentlyContinue
if ($port) {
  Stop-Process -Id $port.OwningProcess -Force
}

Set-Location ".\backend"
node src/server.js
