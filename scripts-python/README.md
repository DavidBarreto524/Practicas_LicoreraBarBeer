# Scripts Python - Licorera Bar Beer

Scripts de automatización, ETL y reportes para el sistema de inventario y pedidos.

## Scripts Disponibles

### 1. etl_inventario.py
Script ETL para procesamiento de inventario:
- Carga productos desde archivos Excel/CSV
- Procesa inventario y genera reportes
- Identifica productos con stock bajo
- Actualiza stock desde archivos CSV
- Genera reportes de movimientos de inventario

**Uso:**
```bash
python etl_inventario.py
```

### 2. reporte_pedidos.py
Script para generar reportes de pedidos:
- Reporte diario de pedidos
- Reporte de pedidos por estado
- Productos más vendidos
- Exportación a Excel

**Uso:**
```bash
python reporte_pedidos.py
```

### 3. automatizacion_alertas.py
Script de automatización para alertas:
- Verificación periódica de stock bajo
- Alertas de pedidos pendientes
- Tareas programadas diarias

**Uso:**
```bash
python automatizacion_alertas.py
```

## Configuración

1. Copiar el archivo `.env.example` a `.env`:
```bash
cp .env.example .env
```

2. Editar `.env` con las credenciales de tu base de datos:
```
DB_HOST=localhost
DB_PORT=5432
DB_NAME=licorera_db
DB_USER=licorera_user
DB_PASSWORD=licorera_pass
```

3. Instalar dependencias:
```bash
pip install -r requirements.txt
```

## Requisitos

- Python 3.9 o superior
- PostgreSQL 14 o superior
- Dependencias listadas en `requirements.txt`

