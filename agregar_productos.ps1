# Script para agregar productos a la Licorera Bar Beer resolviendo IDs de categorías por nombre
Write-Host "Agregando productos a la Licorera Bar Beer..." -ForegroundColor Cyan

$baseUrl = "http://localhost:8080"

# 1) Asegurar categorías (idempotente) y construir mapa Nombre -> Id
$categoriaNombres = @(
    "Cervezas",
    "Licores",
    "Vinos",
    "Whisky",
    "Ron",
    "Vodka",
    "Tequila",
    "Aperitivos"
)

$categoriaMap = @{}
foreach ($nombre in $categoriaNombres) {
    try {
        $payload = @{ nombre = $nombre; activa = $true } | ConvertTo-Json
        $cat = Invoke-RestMethod -Uri "$baseUrl/api/categorias" -Method POST -Body $payload -ContentType "application/json" -ErrorAction Stop
        $categoriaMap[$cat.nombre] = $cat.id
        Write-Host "Categoria OK: $($cat.nombre) -> Id $($cat.id)" -ForegroundColor DarkCyan
    } catch {
        Write-Host "No se pudo asegurar la categoría '$nombre': $($_.Exception.Message)" -ForegroundColor Yellow
    }
}

# 2) Definir productos con categoriaNombre en lugar de IDs fijos
$productos = @(
    @{ nombre = "Corona Mega 1200ml"; descripcion = "Cerveza mexicana tamano familiar"; precio = 12000.00; stock = 50; stockMinimo = 10; categoriaNombre = "Cervezas"; activo = $true },
    @{ nombre = "BBC Chapinero 330ml"; descripcion = "Cerveza artesanal colombiana tipo Porter"; precio = 6500.00; stock = 40; stockMinimo = 10; categoriaNombre = "Cervezas"; activo = $true },
    @{ nombre = "Poker Roja 350ml"; descripcion = "Cerveza colombiana tradicional roja"; precio = 2800.00; stock = 100; stockMinimo = 20; categoriaNombre = "Cervezas"; activo = $true },
    @{ nombre = "Gin Tanqueray 750ml"; descripcion = "Gin ingles premium"; precio = 95000.00; stock = 20; stockMinimo = 5; categoriaNombre = "Licores"; activo = $true },
    @{ nombre = "Malibu 750ml"; descripcion = "Licor de coco caribeno"; precio = 70000.00; stock = 25; stockMinimo = 5; categoriaNombre = "Licores"; activo = $true },
    @{ nombre = "Triple Sec 750ml"; descripcion = "Licor de naranja para cocteles"; precio = 45000.00; stock = 18; stockMinimo = 5; categoriaNombre = "Licores"; activo = $true },
    @{ nombre = "Champagne Moet Chandon 750ml"; descripcion = "Champagne frances premium"; precio = 280000.00; stock = 8; stockMinimo = 2; categoriaNombre = "Vinos"; activo = $true },
    @{ nombre = "Vino Tinto Trivento 750ml"; descripcion = "Vino tinto argentino Malbec"; precio = 35000.00; stock = 30; stockMinimo = 8; categoriaNombre = "Vinos"; activo = $true },
    @{ nombre = "Prosecco Villa Sandi 750ml"; descripcion = "Vino espumoso italiano"; precio = 65000.00; stock = 20; stockMinimo = 5; categoriaNombre = "Vinos"; activo = $true },
    @{ nombre = "Glenfiddich 12 anos 750ml"; descripcion = "Whisky escoces single malt"; precio = 220000.00; stock = 10; stockMinimo = 3; categoriaNombre = "Whisky"; activo = $true },
    @{ nombre = "Something Special 750ml"; descripcion = "Whisky escoces blended"; precio = 75000.00; stock = 15; stockMinimo = 5; categoriaNombre = "Whisky"; activo = $true },
    @{ nombre = "Ballantines Finest 750ml"; descripcion = "Whisky escoces blended"; precio = 80000.00; stock = 18; stockMinimo = 5; categoriaNombre = "Whisky"; activo = $true },
    @{ nombre = "Ron Diplomatico Reserva Exclusiva 750ml"; descripcion = "Ron venezolano ultra premium"; precio = 180000.00; stock = 15; stockMinimo = 5; categoriaNombre = "Ron"; activo = $true },
    @{ nombre = "Ron Viejo de Caldas 750ml"; descripcion = "Ron colombiano tradicional"; precio = 30000.00; stock = 35; stockMinimo = 10; categoriaNombre = "Ron"; activo = $true },
    @{ nombre = "Ron Havana Club 3 anos 750ml"; descripcion = "Ron cubano autentico"; precio = 50000.00; stock = 25; stockMinimo = 8; categoriaNombre = "Ron"; activo = $true },
    @{ nombre = "Vodka Skyy 750ml"; descripcion = "Vodka americano premium"; precio = 50000.00; stock = 25; stockMinimo = 8; categoriaNombre = "Vodka"; activo = $true },
    @{ nombre = "Vodka Eristoff 750ml"; descripcion = "Vodka premium"; precio = 48000.00; stock = 22; stockMinimo = 8; categoriaNombre = "Vodka"; activo = $true },
    @{ nombre = "Tequila Olmeca Reposado 750ml"; descripcion = "Tequila mexicano 100% agave reposado"; precio = 85000.00; stock = 20; stockMinimo = 5; categoriaNombre = "Tequila"; activo = $true },
    @{ nombre = "Tequila 1800 Blanco 750ml"; descripcion = "Tequila mexicano premium"; precio = 140000.00; stock = 12; stockMinimo = 3; categoriaNombre = "Tequila"; activo = $true },
    @{ nombre = "Pernod 750ml"; descripcion = "Aperitivo frances anisado"; precio = 70000.00; stock = 15; stockMinimo = 5; categoriaNombre = "Aperitivos"; activo = $true }
)

$exitosos = 0
$fallidos = 0

foreach ($p in $productos) {
    $catName = $p.categoriaNombre
    $catId = $categoriaMap[$catName]
    if (-not $catId) {
        Write-Host "Saltando '$($p.nombre)' porque no se encontro la categoria '$catName'" -ForegroundColor Yellow
        $fallidos++
        continue
    }

    $payloadProducto = @{
        nombre = $p.nombre
        descripcion = $p.descripcion
        precio = $p.precio
        stock = $p.stock
        stockMinimo = $p.stockMinimo
        activo = $p.activo
        categoria = @{ id = $catId }
    }

    $body = $payloadProducto | ConvertTo-Json -Depth 3
    try {
        $resultado = Invoke-RestMethod -Uri "$baseUrl/api/productos" -Method POST -Body $body -ContentType "application/json" -ErrorAction Stop
        Write-Host "OK: $($resultado.nombre) - Precio: $($resultado.precio) - Categoria: $catName (Id $catId)" -ForegroundColor Green
        $exitosos++
    }
    catch {
        Write-Host "ERROR: $($p.nombre) -> $($_.Exception.Message)" -ForegroundColor Red
        $fallidos++
    }
    Start-Sleep -Milliseconds 200
}

Write-Host "`nResumen:" -ForegroundColor Cyan
Write-Host "Productos agregados: $exitosos" -ForegroundColor Green
Write-Host "Productos fallidos: $fallidos" -ForegroundColor Red

if ($exitosos -gt 0) {
    Write-Host "`nListo! Accede a http://localhost:3000/carta para ver los productos" -ForegroundColor Yellow
}
