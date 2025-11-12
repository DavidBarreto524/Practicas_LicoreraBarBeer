# Script mejorado para crear categorias
Write-Host "Creando categorias..." -ForegroundColor Cyan

# Opcion 1: Intentar con docker exec si el contenedor existe
$containerName = "licorera-postgres"
$dockerRunning = docker ps --filter "name=$containerName" --format "{{.Names}}" 2>$null

if ($dockerRunning -eq $containerName) {
    Write-Host "Usando contenedor Docker: $containerName" -ForegroundColor Green
    
    $sqlCommands = @"
INSERT INTO categorias (nombre, descripcion, activa) VALUES
('Cervezas', 'Variedad de cervezas nacionales e importadas', true),
('Licores', 'Licores de alta calidad', true),
('Vinos', 'Vinos tintos, blancos y espumosos', true),
('Whisky', 'Whisky nacional e importado', true),
('Ron', 'Ron de diferentes marcas y anejos', true),
('Vodka', 'Vodka premium', true),
('Tequila', 'Tequila 100% agave', true),
('Aperitivos', 'Aperitivos y digestivos', true)
ON CONFLICT (nombre) DO NOTHING;

SELECT id, nombre FROM categorias ORDER BY id;
"@
    
    docker exec -i $containerName psql -U licorera_user -d licorera_db -c "$sqlCommands"
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host "`nCategorias creadas! Ahora ejecuta: .\agregar_productos.ps1" -ForegroundColor Green
    }
} else {
    # Opcion 2: Buscar psql local
    $psqlPaths = @(
        "C:\Program Files\PostgreSQL\16\bin\psql.exe",
        "C:\Program Files\PostgreSQL\15\bin\psql.exe",
        "C:\Program Files\PostgreSQL\14\bin\psql.exe"
    )
    
    $psql = $null
    foreach ($path in $psqlPaths) {
        if (Test-Path $path) {
            $psql = $path
            break
        }
    }
    
    if ($psql) {
        $env:PGPASSWORD = "licorera_pass"
        $scriptPath = Join-Path $PSScriptRoot "database\crear_categorias.sql"
        & $psql -U licorera_user -d licorera_db -f $scriptPath
    } else {
        Write-Host "ERROR: No se encontro Docker ni PostgreSQL local" -ForegroundColor Red
        Write-Host "`nOpciones:" -ForegroundColor Yellow
        Write-Host "1. Inicia Docker y ejecuta: docker-compose up -d postgres" -ForegroundColor Cyan
        Write-Host "2. Usa pgAdmin 4 y ejecuta: database\crear_categorias.sql" -ForegroundColor Cyan
    }
}
