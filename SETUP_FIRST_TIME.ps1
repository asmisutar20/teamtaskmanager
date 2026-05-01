$ErrorActionPreference = "Stop"

Set-Location $PSScriptRoot

if (-not (Get-Command node -ErrorAction SilentlyContinue)) {
  Write-Host "Node.js is not installed. Install Node.js LTS from https://nodejs.org and run this again."
  exit 1
}

if (-not (Get-Command npm -ErrorAction SilentlyContinue)) {
  Write-Host "npm is not available. Reinstall Node.js LTS from https://nodejs.org and run this again."
  exit 1
}

$mongoService = Get-Service MongoDB -ErrorAction SilentlyContinue
if (-not $mongoService) {
  Write-Host "MongoDB service was not found."
  Write-Host "Install it with: winget install MongoDB.Server"
  exit 1
}

if ($mongoService.Status -ne "Running") {
  Start-Service MongoDB
}

if (-not (Test-Path ".\backend\.env")) {
  Copy-Item ".\backend\.env.example" ".\backend\.env"
}

if (-not (Test-Path ".\frontend\.env")) {
  Copy-Item ".\frontend\.env.example" ".\frontend\.env"
}

Push-Location ".\backend"
npm install
Pop-Location

Push-Location ".\frontend"
npm install
Pop-Location

Write-Host ""
Write-Host "Setup complete."
Write-Host "Open two PowerShell terminals:"
Write-Host "Terminal 1: .\START_BACKEND.ps1"
Write-Host "Terminal 2: .\START_FRONTEND.ps1"
