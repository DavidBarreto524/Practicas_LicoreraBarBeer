# Script PowerShell para cargar todos los datos en PostgreSQL
# Licorera Bar Beer - Carga de datos iniciales

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Carga de Datos - Licorera Bar Beer" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Configuración de la base de datos
$DB_HOST = "localhost"
$DB_PORT = "5432"
$DB_NAME = "licorera_db"
$DB_USER = "licorera_user"
$DB_PASSWORD = "licorera_pass"

# Verificar si Docker está corriendo
Write-Host "Verificando contenedor de PostgreSQL..." -ForegroundColor Yellow
$container = docker ps --filter "name=licorera-postgres" --format "{{.Names}}"

if (-not $container) {
    Write-Host "ERROR: El contenedor de PostgreSQL no está corriendo." -ForegroundColor Red
    Write-Host "Por favor, inicia el contenedor con: docker-compose up -d postgres" -ForegroundColor Yellow
    exit 1
}

Write-Host "Contenedor encontrado: $container" -ForegroundColor Green
Write-Host ""

# Ruta del archivo de datos
$scriptPath = Split-Path -Parent $MyInvocation.MyCommand.Path
$dataFile = Join-Path $scriptPath "data.sql"

if (-not (Test-Path $dataFile)) {
    Write-Host "ERROR: No se encontró el archivo data.sql en: $dataFile" -ForegroundColor Red
    exit 1
}

Write-Host "Cargando datos desde: $dataFile" -ForegroundColor Yellow
Write-Host ""

# Cargar datos usando docker exec
$env:PGPASSWORD = $DB_PASSWORD
$command = "docker exec -i licorera-postgres psql -U $DB_USER -d $DB_NAME"

try {
    Get-Content $dataFile | & docker exec -i licorera-postgres psql -U $DB_USER -d $DB_NAME
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host ""
        Write-Host "========================================" -ForegroundColor Green
        Write-Host "Datos cargados exitosamente!" -ForegroundColor Green
        Write-Host "========================================" -ForegroundColor Green
        Write-Host ""
        Write-Host "Resumen de datos cargados:" -ForegroundColor Cyan
        Write-Host "- Usuarios: 8 (1 admin, 5 clientes, 2 empleados)" -ForegroundColor White
        Write-Host "- Categorías: 8" -ForegroundColor White
        Write-Host "- Productos: ~50 productos" -ForegroundColor White
        Write-Host "- Pedidos: 8 pedidos de ejemplo" -ForegroundColor White
        Write-Host "- Detalles de pedidos: Múltiples detalles" -ForegroundColor White
        Write-Host "- Movimientos de inventario: Historial completo" -ForegroundColor White
        Write-Host ""
    } else {
        Write-Host ""
        Write-Host "ERROR: Hubo un problema al cargar los datos." -ForegroundColor Red
        Write-Host "Código de salida: $LASTEXITCODE" -ForegroundColor Red
        exit 1
    }
} catch {
    Write-Host ""
    Write-Host "ERROR: No se pudo ejecutar el comando." -ForegroundColor Red
    Write-Host $_.Exception.Message -ForegroundColor Red
    exit 1
} finally {
    Remove-Item Env:\PGPASSWORD -ErrorAction SilentlyContinue
}

Write-Host ""
Write-Host "Para verificar los datos, puedes ejecutar:" -ForegroundColor Yellow
Write-Host "docker exec -it licorera-postgres psql -U $DB_USER -d $DB_NAME" -ForegroundColor White
Write-Host ""
Write-Host "Consultas útiles:" -ForegroundColor Yellow
Write-Host "  SELECT COUNT(*) FROM usuarios;" -ForegroundColor White
Write-Host "  SELECT COUNT(*) FROM productos;" -ForegroundColor White
Write-Host "  SELECT COUNT(*) FROM pedidos;" -ForegroundColor White
Write-Host ""

