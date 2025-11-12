# Base de Datos - Licorera Bar Beer

Este directorio contiene los scripts SQL para inicializar y poblar la base de datos PostgreSQL.

## Archivos

- **`init.sql`**: Script de inicialización que crea todas las tablas, índices y datos básicos iniciales.
- **`data.sql`**: Script con datos completos de ejemplo para todas las tablas (usuarios, productos, pedidos, etc.).

## Carga de Datos

### Opción 1: Usando Docker Compose (Automático)

Si usas Docker Compose, el archivo `init.sql` se carga automáticamente cuando se crea el contenedor por primera vez:

```bash
docker-compose up -d postgres
```

### Opción 2: Cargar Datos Manualmente

#### Windows PowerShell

```powershell
cd database
.\cargar_datos.ps1
```

#### Linux/Mac

```bash
cd database
chmod +x cargar_datos.sh
./cargar_datos.sh
```

#### Manualmente con Docker

```bash
# Cargar solo el esquema inicial
docker exec -i licorera-postgres psql -U licorera_user -d licorera_db < database/init.sql

# Cargar datos completos
docker exec -i licorera-postgres psql -U licorera_user -d licorera_db < database/data.sql
```

#### Manualmente con psql (si PostgreSQL está instalado localmente)

```bash
psql -h localhost -U licorera_user -d licorera_db -f database/init.sql
psql -h localhost -U licorera_user -d licorera_db -f database/data.sql
```

## Contenido de los Datos

### `init.sql`
- Creación de todas las tablas
- Índices para optimización
- 8 categorías básicas
- 1 usuario administrador

### `data.sql`
- **8 Usuarios**: 1 administrador, 5 clientes, 2 empleados
- **8 Categorías**: Cervezas, Licores, Vinos, Whisky, Ron, Vodka, Tequila, Aperitivos
- **~50 Productos**: Productos de ejemplo para cada categoría
- **8 Pedidos**: Pedidos de ejemplo con diferentes estados
- **Detalles de Pedidos**: Detalles asociados a cada pedido
- **Movimientos de Inventario**: Historial de entradas, salidas y ajustes

## Credenciales por Defecto

- **Host**: localhost
- **Puerto**: 5432
- **Base de datos**: licorera_db
- **Usuario**: licorera_user
- **Contraseña**: licorera_pass

## Usuarios de Prueba

Todos los usuarios de prueba tienen la contraseña: `admin123`

- **Administrador**: admin@licorerabarbeer.com (rol: ADMIN)
- **Clientes**: Varios clientes con rol CLIENTE
- **Empleados**: Varios empleados con rol EMPLEADO

## Verificación

Para verificar que los datos se cargaron correctamente:

```bash
docker exec -it licorera-postgres psql -U licorera_user -d licorera_db
```

Luego ejecuta estas consultas:

```sql
-- Contar usuarios
SELECT COUNT(*) FROM usuarios;

-- Contar productos
SELECT COUNT(*) FROM productos;

-- Contar pedidos
SELECT COUNT(*) FROM pedidos;

-- Ver productos por categoría
SELECT c.nombre, COUNT(p.id) as total_productos
FROM categorias c
LEFT JOIN productos p ON c.id = p.categoria_id
GROUP BY c.nombre
ORDER BY total_productos DESC;

-- Ver pedidos por estado
SELECT estado, COUNT(*) as total
FROM pedidos
GROUP BY estado;
```

## Notas Importantes

1. El archivo `init.sql` se ejecuta automáticamente cuando se crea el contenedor por primera vez.
2. El archivo `data.sql` debe ejecutarse manualmente después de que las tablas estén creadas.
3. Los scripts usan `ON CONFLICT DO NOTHING` para evitar errores si los datos ya existen.
4. Si necesitas reiniciar la base de datos, puedes eliminar el volumen de Docker:
   ```bash
   docker-compose down -v
   docker-compose up -d postgres
   ```

## Solución de Problemas

### Error: "relation already exists"
Si las tablas ya existen, puedes eliminarlas primero:
```sql
DROP TABLE IF EXISTS detalle_pedido CASCADE;
DROP TABLE IF EXISTS movimientos_inventario CASCADE;
DROP TABLE IF EXISTS pedidos CASCADE;
DROP TABLE IF EXISTS productos CASCADE;
DROP TABLE IF EXISTS categorias CASCADE;
DROP TABLE IF EXISTS usuarios CASCADE;
```

### Error: "container not found"
Asegúrate de que el contenedor esté corriendo:
```bash
docker ps
docker-compose up -d postgres
```

### Error: "permission denied"
En Linux/Mac, asegúrate de que el script tenga permisos de ejecución:
```bash
chmod +x cargar_datos.sh
```

