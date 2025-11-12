# Script para crear las categorias primero
Write-Host "Creando categorias..." -ForegroundColor Cyan

$categorias = @(
    @{ nombre = "Cervezas"; descripcion = "Variedad de cervezas nacionales e importadas"; activa = $true },
    @{ nombre = "Licores"; descripcion = "Licores de alta calidad"; activa = $true },
    @{ nombre = "Vinos"; descripcion = "Vinos tintos, blancos y espumosos"; activa = $true },
    @{ nombre = "Whisky"; descripcion = "Whisky nacional e importado"; activa = $true },
    @{ nombre = "Ron"; descripcion = "Ron de diferentes marcas y anejos"; activa = $true },
    @{ nombre = "Vodka"; descripcion = "Vodka premium"; activa = $true },
    @{ nombre = "Tequila"; descripcion = "Tequila 100% agave"; activa = $true },
    @{ nombre = "Aperitivos"; descripcion = "Aperitivos y digestivos"; activa = $true }
)

$exitosos = 0
$fallidos = 0

foreach ($categoria in $categorias) {
    $body = $categoria | ConvertTo-Json -Depth 3
    try {
        $resultado = Invoke-RestMethod -Uri "http://localhost:8080/api/categorias" -Method POST -Body $body -ContentType "application/json" -ErrorAction Stop
        Write-Host "OK: $($categoria.nombre)" -ForegroundColor Green
        $exitosos++
    }
    catch {
        Write-Host "ERROR: $($categoria.nombre) - $_" -ForegroundColor Red
        $fallidos++
    }
    Start-Sleep -Milliseconds 100
}

Write-Host "`nResumen Categorias:" -ForegroundColor Cyan
Write-Host "Creadas: $exitosos" -ForegroundColor Green
Write-Host "Fallidas: $fallidos" -ForegroundColor Red

if ($exitosos -gt 0) {
    Write-Host "`nAhora puedes ejecutar: .\agregar_productos.ps1" -ForegroundColor Yellow
}
