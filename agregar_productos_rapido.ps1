# Script para agregar productos rápidamente a la Licorera Bar Beer
# Ejecutar: .\agregar_productos_rapido.ps1

Write-Host "🍺 Agregando productos a la Licorera Bar Beer..." -ForegroundColor Cyan

$productos = @(
    # Cervezas adicionales
    @{
        nombre = "Corona Mega 1200ml"
        descripcion = "Cerveza mexicana tamaño familiar"
        precio = 12000.00
        stock = 50
        stockMinimo = 10
        categoria = @{ id = 1 }
        activo = $true
    },
    @{
        nombre = "BBC Chapinero 330ml"
        descripcion = "Cerveza artesanal colombiana tipo Porter"
        precio = 6500.00
        stock = 40
        stockMinimo = 10
        categoria = @{ id = 1 }
        activo = $true
    },
    @{
        nombre = "Poker Roja 350ml"
        descripcion = "Cerveza colombiana tradicional roja"
        precio = 2800.00
        stock = 100
        stockMinimo = 20
        categoria = @{ id = 1 }
        activo = $true
    },
    
    # Licores adicionales
    @{
        nombre = "Gin Tanqueray 750ml"
        descripcion = "Gin inglés premium"
        precio = 95000.00
        stock = 20
        stockMinimo = 5
        categoria = @{ id = 2 }
        activo = $true
    },
    @{
        nombre = "Malibu 750ml"
        descripcion = "Licor de coco caribeño"
        precio = 70000.00
        stock = 25
        stockMinimo = 5
        categoria = @{ id = 2 }
        activo = $true
    },
    @{
        nombre = "Triple Sec 750ml"
        descripcion = "Licor de naranja para cócteles"
        precio = 45000.00
        stock = 18
        stockMinimo = 5
        categoria = @{ id = 2 }
        activo = $true
    },
    
    # Vinos adicionales
    @{
        nombre = "Champagne Moët & Chandon 750ml"
        descripcion = "Champagne francés premium"
        precio = 280000.00
        stock = 8
        stockMinimo = 2
        categoria = @{ id = 3 }
        activo = $true
    },
    @{
        nombre = "Vino Tinto Trivento 750ml"
        descripcion = "Vino tinto argentino Malbec"
        precio = 35000.00
        stock = 30
        stockMinimo = 8
        categoria = @{ id = 3 }
        activo = $true
    },
    @{
        nombre = "Prosecco Villa Sandi 750ml"
        descripcion = "Vino espumoso italiano"
        precio = 65000.00
        stock = 20
        stockMinimo = 5
        categoria = @{ id = 3 }
        activo = $true
    },
    
    # Whiskys adicionales
    @{
        nombre = "Glenfiddich 12 años 750ml"
        descripcion = "Whisky escocés single malt"
        precio = 220000.00
        stock = 10
        stockMinimo = 3
        categoria = @{ id = 4 }
        activo = $true
    },
    @{
        nombre = "Something Special 750ml"
        descripcion = "Whisky escocés blended"
        precio = 75000.00
        stock = 15
        stockMinimo = 5
        categoria = @{ id = 4 }
        activo = $true
    },
    @{
        nombre = "Ballantines Finest 750ml"
        descripcion = "Whisky escocés blended"
        precio = 80000.00
        stock = 18
        stockMinimo = 5
        categoria = @{ id = 4 }
        activo = $true
    },
    
    # Rones adicionales
    @{
        nombre = "Ron Diplomático Reserva Exclusiva 750ml"
        descripcion = "Ron venezolano ultra premium"
        precio = 180000.00
        stock = 15
        stockMinimo = 5
        categoria = @{ id = 5 }
        activo = $true
    },
    @{
        nombre = "Ron Viejo de Caldas 750ml"
        descripcion = "Ron colombiano tradicional"
        precio = 30000.00
        stock = 35
        stockMinimo = 10
        categoria = @{ id = 5 }
        activo = $true
    },
    @{
        nombre = "Ron Havana Club 3 años 750ml"
        descripcion = "Ron cubano auténtico"
        precio = 50000.00
        stock = 25
        stockMinimo = 8
        categoria = @{ id = 5 }
        activo = $true
    },
    
    # Vodkas adicionales
    @{
        nombre = "Vodka Skyy 750ml"
        descripcion = "Vodka americano premium"
        precio = 50000.00
        stock = 25
        stockMinimo = 8
        categoria = @{ id = 6 }
        activo = $true
    },
    @{
        nombre = "Vodka Eristoff 750ml"
        descripcion = "Vodka premium"
        precio = 48000.00
        stock = 22
        stockMinimo = 8
        categoria = @{ id = 6 }
        activo = $true
    },
    
    # Tequilas adicionales
    @{
        nombre = "Tequila Olmeca Reposado 750ml"
        descripcion = "Tequila mexicano 100% agave reposado"
        precio = 85000.00
        stock = 20
        stockMinimo = 5
        categoria = @{ id = 7 }
        activo = $true
    },
    @{
        nombre = "Tequila 1800 Blanco 750ml"
        descripcion = "Tequila mexicano premium"
        precio = 140000.00
        stock = 12
        stockMinimo = 3
        categoria = @{ id = 7 }
        activo = $true
    },
    
    # Aperitivos adicionales
    @{
        nombre = "Pernod 750ml"
        descripcion = "Aperitivo francés anisado"
        precio = 70000.00
        stock = 15
        stockMinimo = 5
        categoria = @{ id = 8 }
        activo = $true
    },
    @{
        nombre = "Ouzo 750ml"
        descripcion = "Aperitivo griego tradicional"
        precio = 65000.00
        stock = 12
        stockMinimo = 5
        categoria = @{ id = 8 }
        activo = $true
    }
)

$exitosos = 0
$fallidos = 0

foreach ($producto in $productos) {
    $body = $producto | ConvertTo-Json
    try {
        $resultado = Invoke-RestMethod -Uri "http://localhost:8080/api/productos" `
            -Method POST `
            -Body $body `
            -ContentType "application/json" `
            -ErrorAction Stop
        
        Write-Host "✅ Agregado: $($resultado.nombre) - Precio: $($resultado.precio) - Stock: $($resultado.stock)" -ForegroundColor Green
        $exitosos++
    }
    catch {
        Write-Host "❌ Error al agregar: $($producto.nombre)" -ForegroundColor Red
        Write-Host "   Detalle: $_" -ForegroundColor Red
        $fallidos++
    }
    
    # Pequeña pausa para no saturar el servidor
    Start-Sleep -Milliseconds 200
}

Write-Host "`n📊 Resumen:" -ForegroundColor Cyan
Write-Host "   ✅ Productos agregados: $exitosos" -ForegroundColor Green
Write-Host "   ❌ Productos fallidos: $fallidos" -ForegroundColor Red

if ($exitosos -gt 0) {
    Write-Host "`n🎉 Listo! Los productos ya estan disponibles en la carta." -ForegroundColor Green
    Write-Host "   Accede a: http://localhost:3000/carta para verlos" -ForegroundColor Yellow
}
