# Script para ejecutar el frontend
Write-Host "Iniciando Frontend..." -ForegroundColor Cyan

# Navegar al frontend
$frontendPath = "C:\Users\David Barreto\OneDrive - PARKING INTERNATIONAL_SAS\Documentos\Practicas\Proyecto\LICORERA BAR BEER\frontend"
Set-Location $frontendPath

# Verificar que node_modules existe
if (-not (Test-Path "node_modules")) {
    Write-Host "Instalando dependencias..." -ForegroundColor Yellow
    npm install
}

Write-Host "Ejecutando frontend..." -ForegroundColor Green
npm start





