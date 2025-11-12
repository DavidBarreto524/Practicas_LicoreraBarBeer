# Guía para agregar productos usando la API

## Método 1: Usando PowerShell

```powershell
# Agregar una cerveza artesanal
$body = @{
    nombre = "Corona Mega 1200ml"
    descripcion = "Cerveza mexicana tamaño familiar"
    precio = 12000.00
    stock = 50
    stockMinimo = 10
    categoria = @{ id = 1 }
    activo = $true
} | ConvertTo-Json

Invoke-RestMethod -Uri "http://localhost:8080/api/productos" `
    -Method POST `
    -Body $body `
    -ContentType "application/json"
```

```powershell
# Agregar un whisky premium
$body = @{
    nombre = "Glenfiddich 12 años 750ml"
    descripcion = "Whisky escocés single malt"
    precio = 220000.00
    stock = 10
    stockMinimo = 3
    categoria = @{ id = 4 }
    activo = $true
} | ConvertTo-Json

Invoke-RestMethod -Uri "http://localhost:8080/api/productos" `
    -Method POST `
    -Body $body `
    -ContentType "application/json"
```

```powershell
# Agregar un ron premium
$body = @{
    nombre = "Ron Diplomático Reserva Exclusiva 750ml"
    descripcion = "Ron venezolano ultra premium"
    precio = 180000.00
    stock = 15
    stockMinimo = 5
    categoria = @{ id = 5 }
    activo = $true
} | ConvertTo-Json

Invoke-RestMethod -Uri "http://localhost:8080/api/productos" `
    -Method POST `
    -Body $body `
    -ContentType "application/json"
```

## Método 2: Usando curl (Git Bash o WSL)

```bash
# Agregar una cerveza
curl -X POST http://localhost:8080/api/productos \
  -H "Content-Type: application/json" \
  -d '{
    "nombre": "Corona Mega 1200ml",
    "descripcion": "Cerveza mexicana tamaño familiar",
    "precio": 12000.00,
    "stock": 50,
    "stockMinimo": 10,
    "categoria": {"id": 1},
    "activo": true
  }'
```

## Método 3: Usando el formulario web

1. Inicia el backend: `cd backend && .\mvnw spring-boot:run`
2. Inicia el frontend: `cd frontend && npm start`
3. Accede a: http://localhost:3000/admin
4. Llena el formulario con los datos del producto

## IDs de Categorías disponibles:

1. **Cervezas** (ID: 1)
2. **Licores** (ID: 2)
3. **Vinos** (ID: 3)
4. **Whisky** (ID: 4)
5. **Ron** (ID: 5)
6. **Vodka** (ID: 6)
7. **Tequila** (ID: 7)
8. **Aperitivos** (ID: 8)

## Verificar productos agregados

```powershell
# Ver todos los productos
Invoke-RestMethod -Uri "http://localhost:8080/api/productos" -Method GET

# Ver productos disponibles (stock > 0 y activo = true)
Invoke-RestMethod -Uri "http://localhost:8080/api/productos/disponibles" -Method GET

# Ver productos por categoría (ejemplo: cervezas)
Invoke-RestMethod -Uri "http://localhost:8080/api/productos/categoria/1" -Method GET
```

## Script completo para agregar varios productos

```powershell
# Script para agregar múltiples productos a la vez

$productos = @(
    @{
        nombre = "Aguila Original 355ml"
        descripcion = "Cerveza colombiana clásica"
        precio = 2700.00
        stock = 150
        stockMinimo = 30
        categoria = @{ id = 1 }
        activo = $true
    },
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
        nombre = "Champagne Moët & Chandon 750ml"
        descripcion = "Champagne francés"
        precio = 280000.00
        stock = 8
        stockMinimo = 2
        categoria = @{ id = 3 }
        activo = $true
    }
)

foreach ($producto in $productos) {
    $body = $producto | ConvertTo-Json
    try {
        $resultado = Invoke-RestMethod -Uri "http://localhost:8080/api/productos" `
            -Method POST `
            -Body $body `
            -ContentType "application/json"
        Write-Host "✅ Producto agregado: $($resultado.nombre)" -ForegroundColor Green
    }
    catch {
        Write-Host "❌ Error al agregar producto: $_" -ForegroundColor Red
    }
}
```
