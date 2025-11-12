#!/bin/bash
# Script Bash para cargar todos los datos en PostgreSQL
# Licorera Bar Beer - Carga de datos iniciales

echo "========================================"
echo "Carga de Datos - Licorera Bar Beer"
echo "========================================"
echo ""

# Configuración de la base de datos
DB_HOST="localhost"
DB_PORT="5432"
DB_NAME="licorera_db"
DB_USER="licorera_user"
DB_PASSWORD="licorera_pass"

# Verificar si Docker está corriendo
echo "Verificando contenedor de PostgreSQL..."
CONTAINER=$(docker ps --filter "name=licorera-postgres" --format "{{.Names}}")

if [ -z "$CONTAINER" ]; then
    echo "ERROR: El contenedor de PostgreSQL no está corriendo."
    echo "Por favor, inicia el contenedor con: docker-compose up -d postgres"
    exit 1
fi

echo "Contenedor encontrado: $CONTAINER"
echo ""

# Ruta del archivo de datos
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DATA_FILE="$SCRIPT_DIR/data.sql"

if [ ! -f "$DATA_FILE" ]; then
    echo "ERROR: No se encontró el archivo data.sql en: $DATA_FILE"
    exit 1
fi

echo "Cargando datos desde: $DATA_FILE"
echo ""

# Cargar datos usando docker exec
export PGPASSWORD=$DB_PASSWORD
docker exec -i licorera-postgres psql -U $DB_USER -d $DB_NAME < "$DATA_FILE"

if [ $? -eq 0 ]; then
    echo ""
    echo "========================================"
    echo "Datos cargados exitosamente!"
    echo "========================================"
    echo ""
    echo "Resumen de datos cargados:"
    echo "- Usuarios: 8 (1 admin, 5 clientes, 2 empleados)"
    echo "- Categorías: 8"
    echo "- Productos: ~50 productos"
    echo "- Pedidos: 8 pedidos de ejemplo"
    echo "- Detalles de pedidos: Múltiples detalles"
    echo "- Movimientos de inventario: Historial completo"
    echo ""
else
    echo ""
    echo "ERROR: Hubo un problema al cargar los datos."
    exit 1
fi

unset PGPASSWORD

echo ""
echo "Para verificar los datos, puedes ejecutar:"
echo "docker exec -it licorera-postgres psql -U $DB_USER -d $DB_NAME"
echo ""
echo "Consultas útiles:"
echo "  SELECT COUNT(*) FROM usuarios;"
echo "  SELECT COUNT(*) FROM productos;"
echo "  SELECT COUNT(*) FROM pedidos;"
echo ""

