# Documentación de API - Licorera Bar Beer

## Base URL
```
http://localhost:8080/api
```

## Endpoints de Productos

### Obtener Todos los Productos Activos
```http
GET /api/productos
```

**Respuesta:**
```json
[
  {
    "id": 1,
    "nombre": "Cerveza Premium",
    "descripcion": "Cerveza artesanal",
    "precio": 15000.00,
    "stock": 50,
    "stockMinimo": 5,
    "categoria": {
      "id": 1,
      "nombre": "Cervezas"
    },
    "imagenUrl": "https://example.com/imagen.jpg",
    "activo": true
  }
]
```

### Obtener Productos Disponibles (con stock)
```http
GET /api/productos/disponibles
```

**Respuesta:** Lista de productos con `stock > 0`

### Obtener Producto por ID
```http
GET /api/productos/{id}
```

**Parámetros:**
- `id` (path): ID del producto

**Respuesta:**
```json
{
  "id": 1,
  "nombre": "Cerveza Premium",
  "descripcion": "Cerveza artesanal",
  "precio": 15000.00,
  "stock": 50,
  "stockMinimo": 5,
  "categoria": {
    "id": 1,
    "nombre": "Cervezas"
  },
  "imagenUrl": "https://example.com/imagen.jpg",
  "activo": true
}
```

### Obtener Productos por Categoría
```http
GET /api/productos/categoria/{categoriaId}
```

**Parámetros:**
- `categoriaId` (path): ID de la categoría

### Obtener Productos con Stock Bajo
```http
GET /api/productos/stock-bajo
```

**Respuesta:** Lista de productos donde `stock <= stockMinimo`

## Endpoints de Pedidos

### Obtener Todos los Pedidos
```http
GET /api/pedidos
```

**Respuesta:**
```json
[
  {
    "id": 1,
    "usuario": {
      "id": 1,
      "nombre": "Juan Pérez",
      "email": "juan@example.com"
    },
    "estado": "PENDIENTE",
    "total": 45000.00,
    "direccionEntrega": "Calle 123",
    "telefono": "3001234567",
    "notas": "Entregar antes de las 6pm",
    "fechaCreacion": "2024-01-15T10:30:00",
    "detalles": [
      {
        "id": 1,
        "producto": {
          "id": 1,
          "nombre": "Cerveza Premium"
        },
        "cantidad": 3,
        "precioUnitario": 15000.00,
        "subtotal": 45000.00
      }
    ]
  }
]
```

### Obtener Pedido por ID
```http
GET /api/pedidos/{id}
```

**Parámetros:**
- `id` (path): ID del pedido

### Obtener Pedidos por Usuario
```http
GET /api/pedidos/usuario/{usuarioId}
```

**Parámetros:**
- `usuarioId` (path): ID del usuario

### Crear Nuevo Pedido
```http
POST /api/pedidos
```

**Body:**
```json
{
  "usuario": {
    "id": 1
  },
  "estado": "PENDIENTE",
  "total": 45000.00,
  "direccionEntrega": "Calle 123",
  "telefono": "3001234567",
  "notas": "Entregar antes de las 6pm",
  "detalles": [
    {
      "producto": {
        "id": 1
      },
      "cantidad": 3,
      "precioUnitario": 15000.00,
      "subtotal": 45000.00
    }
  ]
}
```

**Respuesta:** Pedido creado con ID asignado

### Actualizar Estado de Pedido
```http
PUT /api/pedidos/{id}/estado
```

**Parámetros:**
- `id` (path): ID del pedido

**Body:**
```json
"COMPLETADO"
```

**Estados válidos:**
- `PENDIENTE`
- `EN_PROCESO`
- `COMPLETADO`
- `CANCELADO`

## Códigos de Estado HTTP

- `200 OK`: Solicitud exitosa
- `201 Created`: Recurso creado exitosamente
- `400 Bad Request`: Solicitud inválida
- `404 Not Found`: Recurso no encontrado
- `500 Internal Server Error`: Error del servidor

## Ejemplos de Uso

### cURL

```bash
# Obtener productos disponibles
curl http://localhost:8080/api/productos/disponibles

# Crear pedido
curl -X POST http://localhost:8080/api/pedidos \
  -H "Content-Type: application/json" \
  -d '{
    "usuario": {"id": 1},
    "estado": "PENDIENTE",
    "total": 45000.00,
    "detalles": [
      {
        "producto": {"id": 1},
        "cantidad": 3,
        "precioUnitario": 15000.00,
        "subtotal": 45000.00
      }
    ]
  }'
```

### JavaScript (Fetch)

```javascript
// Obtener productos
fetch('http://localhost:8080/api/productos/disponibles')
  .then(response => response.json())
  .then(data => console.log(data));

// Crear pedido
fetch('http://localhost:8080/api/pedidos', {
  method: 'POST',
  headers: {
    'Content-Type': 'application/json',
  },
  body: JSON.stringify({
    usuario: { id: 1 },
    estado: 'PENDIENTE',
    total: 45000.00,
    detalles: [
      {
        producto: { id: 1 },
        cantidad: 3,
        precioUnitario: 15000.00,
        subtotal: 45000.00
      }
    ]
  })
})
.then(response => response.json())
.then(data => console.log(data));
```

## Notas

- Todos los endpoints soportan CORS desde `http://localhost:3000`
- Las fechas están en formato ISO 8601
- Los precios están en formato decimal con 2 decimales
- El stock se actualiza automáticamente al crear pedidos (pendiente de implementación)

