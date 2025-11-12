# Script PowerShell para verificar los datos en PostgreSQL
# Licorera Bar Beer - Verificación de datos

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Verificación de Datos - Licorera Bar Beer" -ForegroundColor Cyan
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
    Write-Host "Iniciando contenedor..." -ForegroundColor Yellow
    docker start licorera-postgres
    Start-Sleep -Seconds 3
    $container = docker ps --filter "name=licorera-postgres" --format "{{.Names}}"
    if (-not $container) {
        Write-Host "ERROR: No se pudo iniciar el contenedor." -ForegroundColor Red
        Write-Host "Por favor, inicia el contenedor con: docker-compose up -d postgres" -ForegroundColor Yellow
        exit 1
    }
}

Write-Host "Contenedor encontrado: $container" -ForegroundColor Green
Write-Host ""

# Función para ejecutar consultas
function EjecutarConsulta {
    param($consulta, $titulo)
    Write-Host "--- $titulo ---" -ForegroundColor Yellow
    $env:PGPASSWORD = $DB_PASSWORD
    docker exec licorera-postgres psql -U $DB_USER -d $DB_NAME -c $consulta
    Write-Host ""
}

# Verificar usuarios
EjecutarConsulta "SELECT COUNT(*) as total_usuarios FROM usuarios;" "Total de Usuarios"
EjecutarConsulta "SELECT id, nombre, email, rol FROM usuarios ORDER BY id;" "Lista de Usuarios"

# Verificar categorías
EjecutarConsulta "SELECT COUNT(*) as total_categorias FROM categorias;" "Total de Categorías"
EjecutarConsulta "SELECT id, nombre, descripcion FROM categorias ORDER BY id;" "Lista de Categorías"

# Verificar productos
EjecutarConsulta "SELECT COUNT(*) as total_productos FROM productos;" "Total de Productos"
EjecutarConsulta "SELECT p.id, p.nombre, p.precio, p.stock, c.nombre as categoria FROM productos p LEFT JOIN categorias c ON p.categoria_id = c.id ORDER BY p.id LIMIT 20;" "Productos (primeros 20)"

# Verificar pedidos
EjecutarConsulta "SELECT COUNT(*) as total_pedidos FROM pedidos;" "Total de Pedidos"
EjecutarConsulta "SELECT p.id, u.nombre as cliente, p.estado, p.total, p.fecha_creacion FROM pedidos p LEFT JOIN usuarios u ON p.usuario_id = u.id ORDER BY p.id;" "Lista de Pedidos"

# Verificar detalles de pedidos
EjecutarConsulta "SELECT COUNT(*) as total_detalles FROM detalle_pedido;" "Total de Detalles de Pedidos"
EjecutarConsulta "SELECT dp.id, dp.pedido_id, pr.nombre as producto, dp.cantidad, dp.precio_unitario, dp.subtotal FROM detalle_pedido dp LEFT JOIN productos pr ON dp.producto_id = pr.id ORDER BY dp.pedido_id LIMIT 15;" "Detalles de Pedidos (primeros 15)"

# Verificar movimientos de inventario
EjecutarConsulta "SELECT COUNT(*) as total_movimientos FROM movimientos_inventario;" "Total de Movimientos de Inventario"
EjecutarConsulta "SELECT m.id, pr.nombre as producto, m.tipo_movimiento, m.cantidad, m.motivo, m.fecha_movimiento FROM movimientos_inventario m LEFT JOIN productos pr ON m.producto_id = pr.id ORDER BY m.fecha_movimiento DESC LIMIT 10;" "Movimientos de Inventario (últimos 10)"

# Resumen final
Write-Host "========================================" -ForegroundColor Green
Write-Host "Resumen de Datos" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green

$resumen = @"
SELECT 
    (SELECT COUNT(*) FROM usuarios) as usuarios,
    (SELECT COUNT(*) FROM categorias) as categorias,
    (SELECT COUNT(*) FROM productos) as productos,
    (SELECT COUNT(*) FROM pedidos) as pedidos,
    (SELECT COUNT(*) FROM detalle_pedido) as detalles_pedidos,
    (SELECT COUNT(*) FROM movimientos_inventario) as movimientos
"@

$env:PGPASSWORD = $DB_PASSWORD
docker exec licorera-postgres psql -U $DB_USER -d $DB_NAME -c $resumen

Write-Host ""
Write-Host "Para ver más datos, puedes ejecutar:" -ForegroundColor Yellow
Write-Host "docker exec -it licorera-postgres psql -U $DB_USER -d $DB_NAME" -ForegroundColor White
Write-Host ""

Remove-Item Env:\PGPASSWORD -ErrorAction SilentlyContinue

