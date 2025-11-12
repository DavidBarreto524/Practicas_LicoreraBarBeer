# Script para iniciar el backend en segundo plano
Write-Host "Iniciando backend en segundo plano..." -ForegroundColor Cyan

$backendPath = "C:\Users\David Barreto\OneDrive - PARKING INTERNATIONAL_SAS\Documentos\Practicas\Proyecto\LICORERA BAR BEER\backend"

Start-Process powershell -ArgumentList @(
    "-NoExit",
    "-Command",
    "cd '$backendPath'; .\mvnw.cmd spring-boot:run"
) -WindowStyle Normal

Write-Host "Backend iniciando en ventana separada..." -ForegroundColor Green
Write-Host "Espera 20 segundos antes de agregar productos" -ForegroundColor Yellow
