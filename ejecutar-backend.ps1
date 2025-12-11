# Script para ejecutar el backend
Write-Host "Iniciando Backend..." -ForegroundColor Cyan

# Configurar Java 17
$env:JAVA_HOME = "C:\Program Files\Java\jdk-17"
$env:PATH = "$env:JAVA_HOME\bin;$env:PATH"

# Navegar al backend
$backendPath = "C:\Users\David Barreto\OneDrive - PARKING INTERNATIONAL_SAS\Documentos\Practicas\Proyecto\LICORERA BAR BEER\backend"
Set-Location $backendPath

# Verificar que el JAR existe
$jarPath = "$backendPath\target\licorera-backend-1.0.0.jar"
if (Test-Path $jarPath) {
    Write-Host "Ejecutando backend desde: $jarPath" -ForegroundColor Green
    java -jar $jarPath
} else {
    Write-Host "ERROR: No se encontró el JAR en: $jarPath" -ForegroundColor Red
    Write-Host "Ejecuta primero: .\mvnw.cmd clean install" -ForegroundColor Yellow
}





