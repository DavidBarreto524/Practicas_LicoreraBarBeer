# Arquitectura del Sistema - Licorera Bar Beer

## Visión General

El sistema está diseñado con una arquitectura de tres capas:

1. **Frontend**: Interfaz de usuario responsiva en React
2. **Backend**: API REST en Spring Boot (Java)
3. **Base de Datos**: PostgreSQL
4. **Automatización**: Scripts Python para ETL y reportes

## Diagrama de Arquitectura

```
┌─────────────────┐
│   Frontend      │
│   (React)       │
│   Puerto: 3000  │
└────────┬────────┘
         │ HTTP/REST
         │
┌────────▼────────┐
│   Backend       │
│  (Spring Boot)  │
│   Puerto: 8080  │
└────────┬────────┘
         │ JDBC
         │
┌────────▼────────┐
│   PostgreSQL    │
│   Puerto: 5432  │
└─────────────────┘
         │
┌────────▼────────┐
│ Scripts Python  │
│   (ETL/Reportes)│
└─────────────────┘
```

## Componentes Principales

### Backend (Spring Boot)

#### Modelos de Datos
- **Usuario**: Gestión de usuarios y autenticación
- **Categoria**: Categorías de productos
- **Producto**: Productos del inventario
- **Pedido**: Pedidos de clientes
- **DetallePedido**: Detalles de cada pedido
- **MovimientoInventario**: Trazabilidad de inventario

#### Controladores REST
- `ProductoController`: Gestión de productos
- `PedidoController`: Gestión de pedidos
- `UsuarioController`: Gestión de usuarios (pendiente)
- `CategoriaController`: Gestión de categorías (pendiente)

#### Repositorios
- Interfaces JPA para acceso a datos
- Consultas personalizadas para reportes

### Frontend (React)

#### Componentes
- `Navbar`: Navegación principal
- `Home`: Página de inicio
- `Carta`: Visualización de productos
- `Pedidos`: Gestión de pedidos
- `Admin`: Panel administrativo

#### Características
- Diseño responsivo (mobile-first)
- Consumo de APIs REST
- Manejo de estado con React Hooks

### Scripts Python

#### ETL de Inventario
- Carga de datos desde Excel/CSV
- Procesamiento de inventario
- Generación de reportes
- Actualización de stock

#### Reportes
- Reportes diarios de pedidos
- Análisis de productos más vendidos
- Exportación a Excel

#### Automatización
- Verificación periódica de stock
- Alertas de pedidos pendientes
- Tareas programadas

## Flujo de Datos

### Consulta de Productos
1. Cliente accede a la carta desde el frontend
2. Frontend realiza petición GET a `/api/productos/disponibles`
3. Backend consulta productos con stock > 0
4. Respuesta JSON con lista de productos
5. Frontend renderiza productos en la interfaz

### Realización de Pedido
1. Cliente selecciona productos y crea pedido
2. Frontend envía POST a `/api/pedidos`
3. Backend valida stock disponible
4. Backend crea pedido y actualiza inventario
5. Backend registra movimiento de inventario
6. Respuesta con pedido creado

### Procesamiento ETL
1. Script Python se ejecuta periódicamente
2. Consulta base de datos
3. Procesa datos y genera reportes
4. Actualiza inventario si es necesario
5. Genera alertas si hay stock bajo

## Seguridad

- Autenticación JWT (pendiente de implementación)
- CORS configurado para frontend
- Validación de datos en backend
- Sanitización de inputs

## Escalabilidad

- Arquitectura preparada para microservicios
- Base de datos normalizada
- Separación de responsabilidades
- Docker para despliegue

## Próximas Mejoras

- Implementación completa de autenticación
- Sistema de notificaciones
- Integración con pasarelas de pago
- Aplicación móvil nativa
- Dashboard de analytics

