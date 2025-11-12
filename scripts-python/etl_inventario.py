"""
Script ETL para procesamiento de inventario
Licorera Bar Beer - Sistema de Inventario y Pedidos
"""

import pandas as pd
from sqlalchemy import create_engine, text
from datetime import datetime
import os
from dotenv import load_dotenv

# Cargar variables de entorno
load_dotenv()

# Configuración de base de datos
DB_HOST = os.getenv('DB_HOST', 'localhost')
DB_PORT = os.getenv('DB_PORT', '5432')
DB_NAME = os.getenv('DB_NAME', 'licorera_db')
DB_USER = os.getenv('DB_USER', 'licorera_user')
DB_PASSWORD = os.getenv('DB_PASSWORD', 'licorera_pass')

DATABASE_URL = f"postgresql://{DB_USER}:{DB_PASSWORD}@{DB_HOST}:{DB_PORT}/{DB_NAME}"


def conectar_bd():
    """Establece conexión con la base de datos PostgreSQL"""
    try:
        engine = create_engine(DATABASE_URL)
        return engine
    except Exception as e:
        print(f"Error al conectar con la base de datos: {e}")
        return None


def cargar_productos_desde_excel(archivo_excel):
    """
    Carga productos desde un archivo Excel
    Formato esperado: nombre, descripcion, precio, stock, categoria_id
    """
    try:
        df = pd.read_excel(archivo_excel)
        print(f"Productos cargados desde Excel: {len(df)}")
        return df
    except Exception as e:
        print(f"Error al cargar archivo Excel: {e}")
        return None


def procesar_inventario(engine):
    """
    Procesa el inventario y genera reportes
    """
    try:
        with engine.connect() as conn:
            # Obtener productos con stock bajo
            query_stock_bajo = text("""
                SELECT id, nombre, stock, stock_minimo
                FROM productos
                WHERE stock <= stock_minimo AND activo = true
            """)
            
            df_stock_bajo = pd.read_sql(query_stock_bajo, conn)
            
            if len(df_stock_bajo) > 0:
                print(f"\n⚠️  Productos con stock bajo: {len(df_stock_bajo)}")
                print(df_stock_bajo.to_string(index=False))
            else:
                print("\n✅ Todos los productos tienen stock suficiente")
            
            # Obtener estadísticas generales
            query_stats = text("""
                SELECT 
                    COUNT(*) as total_productos,
                    SUM(CASE WHEN activo = true THEN 1 ELSE 0 END) as productos_activos,
                    SUM(stock) as stock_total,
                    SUM(CASE WHEN stock <= stock_minimo THEN 1 ELSE 0 END) as productos_stock_bajo
                FROM productos
            """)
            
            df_stats = pd.read_sql(query_stats, conn)
            print("\n📊 Estadísticas de Inventario:")
            print(df_stats.to_string(index=False))
            
            return df_stock_bajo, df_stats
            
    except Exception as e:
        print(f"Error al procesar inventario: {e}")
        return None, None


def generar_reporte_movimientos(engine, fecha_inicio=None, fecha_fin=None):
    """
    Genera un reporte de movimientos de inventario
    """
    try:
        with engine.connect() as conn:
            query = text("""
                SELECT 
                    mi.id,
                    p.nombre as producto,
                    mi.tipo_movimiento,
                    mi.cantidad,
                    mi.motivo,
                    mi.fecha_movimiento
                FROM movimientos_inventario mi
                JOIN productos p ON mi.producto_id = p.id
                WHERE 1=1
            """)
            
            if fecha_inicio:
                query = text(str(query) + f" AND mi.fecha_movimiento >= '{fecha_inicio}'")
            if fecha_fin:
                query = text(str(query) + f" AND mi.fecha_movimiento <= '{fecha_fin}'")
            
            query = text(str(query) + " ORDER BY mi.fecha_movimiento DESC LIMIT 100")
            
            df_movimientos = pd.read_sql(query, conn)
            
            if len(df_movimientos) > 0:
                print(f"\n📋 Últimos movimientos de inventario: {len(df_movimientos)}")
                print(df_movimientos.to_string(index=False))
            else:
                print("\n📋 No hay movimientos de inventario registrados")
            
            return df_movimientos
            
    except Exception as e:
        print(f"Error al generar reporte de movimientos: {e}")
        return None


def actualizar_stock_desde_csv(archivo_csv, engine):
    """
    Actualiza el stock de productos desde un archivo CSV
    Formato esperado: id, stock
    """
    try:
        df = pd.read_csv(archivo_csv)
        
        with engine.connect() as conn:
            for _, row in df.iterrows():
                producto_id = row['id']
                nuevo_stock = row['stock']
                
                # Actualizar stock
                update_query = text("""
                    UPDATE productos 
                    SET stock = :stock, fecha_actualizacion = :fecha
                    WHERE id = :id
                """)
                
                conn.execute(update_query, {
                    'stock': nuevo_stock,
                    'fecha': datetime.now(),
                    'id': producto_id
                })
                
                # Registrar movimiento
                movimiento_query = text("""
                    INSERT INTO movimientos_inventario 
                    (producto_id, tipo_movimiento, cantidad, motivo, fecha_movimiento)
                    VALUES (:producto_id, 'AJUSTE', :cantidad, 'Actualización desde CSV', :fecha)
                """)
                
                conn.execute(movimiento_query, {
                    'producto_id': producto_id,
                    'cantidad': nuevo_stock,
                    'fecha': datetime.now()
                })
            
            conn.commit()
            print(f"✅ Stock actualizado para {len(df)} productos")
            
    except Exception as e:
        print(f"Error al actualizar stock: {e}")


def main():
    """Función principal del script ETL"""
    print("=" * 50)
    print("ETL de Inventario - Licorera Bar Beer")
    print("=" * 50)
    
    # Conectar a la base de datos
    engine = conectar_bd()
    if not engine:
        print("❌ No se pudo conectar a la base de datos")
        return
    
    print("✅ Conexión establecida con la base de datos")
    
    # Procesar inventario
    df_stock_bajo, df_stats = procesar_inventario(engine)
    
    # Generar reporte de movimientos
    generar_reporte_movimientos(engine)
    
    print("\n" + "=" * 50)
    print("Proceso ETL completado")
    print("=" * 50)


if __name__ == "__main__":
    main()

