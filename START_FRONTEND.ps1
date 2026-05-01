$ErrorActionPreference = "Stop"

Set-Location $PSScriptRoot

if (-not (Test-Path ".\frontend\.env")) {
  Copy-Item ".\frontend\.env.example" ".\frontend\.env"
}

if (-not (Test-Path ".\frontend\node_modules")) {
  Push-Location ".\frontend"
  npm install
  Pop-Location
}

$port = Get-NetTCPConnection -LocalPort 5173 -State Listen -ErrorAction SilentlyContinue
if ($port) {
  Stop-Process -Id $port.OwningProcess -Force
}

Set-Location ".\frontend"
npm run dev
