"""
Script para generar reportes de pedidos
Licorera Bar Beer - Sistema de Inventario y Pedidos
"""

import pandas as pd
from sqlalchemy import create_engine, text
from datetime import datetime, timedelta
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


def generar_reporte_pedidos_diario(engine, fecha=None):
    """
    Genera un reporte de pedidos del día
    """
    if not fecha:
        fecha = datetime.now().date()
    
    try:
        with engine.connect() as conn:
            query = text("""
                SELECT 
                    p.id,
                    p.fecha_creacion,
                    u.nombre as cliente,
                    p.estado,
                    p.total,
                    COUNT(dp.id) as cantidad_items
                FROM pedidos p
                LEFT JOIN usuarios u ON p.usuario_id = u.id
                LEFT JOIN detalle_pedido dp ON p.id = dp.pedido_id
                WHERE DATE(p.fecha_creacion) = :fecha
                GROUP BY p.id, p.fecha_creacion, u.nombre, p.estado, p.total
                ORDER BY p.fecha_creacion DESC
            """)
            
            df_pedidos = pd.read_sql(query, conn, params={'fecha': fecha})
            
            if len(df_pedidos) > 0:
                print(f"\n📦 Pedidos del día {fecha}: {len(df_pedidos)}")
                print(df_pedidos.to_string(index=False))
                
                # Estadísticas
                total_pedidos = len(df_pedidos)
                total_ventas = df_pedidos['total'].sum()
                pedidos_pendientes = len(df_pedidos[df_pedidos['estado'] == 'PENDIENTE'])
                pedidos_completados = len(df_pedidos[df_pedidos['estado'] == 'COMPLETADO'])
                
                print(f"\n📊 Resumen del día:")
                print(f"   Total de pedidos: {total_pedidos}")
                print(f"   Total de ventas: ${total_ventas:,.2f}")
                print(f"   Pedidos pendientes: {pedidos_pendientes}")
                print(f"   Pedidos completados: {pedidos_completados}")
            else:
                print(f"\n📦 No hay pedidos registrados para el día {fecha}")
            
            return df_pedidos
            
    except Exception as e:
        print(f"Error al generar reporte de pedidos: {e}")
        return None


def generar_reporte_pedidos_por_estado(engine):
    """
    Genera un reporte de pedidos agrupados por estado
    """
    try:
        with engine.connect() as conn:
            query = text("""
                SELECT 
                    estado,
                    COUNT(*) as cantidad,
                    SUM(total) as total_ventas
                FROM pedidos
                GROUP BY estado
                ORDER BY cantidad DESC
            """)
            
            df_estados = pd.read_sql(query, conn)
            
            if len(df_estados) > 0:
                print("\n📊 Pedidos por Estado:")
                print(df_estados.to_string(index=False))
            else:
                print("\n📊 No hay pedidos registrados")
            
            return df_estados
            
    except Exception as e:
        print(f"Error al generar reporte por estado: {e}")
        return None


def generar_reporte_productos_mas_vendidos(engine, limite=10):
    """
    Genera un reporte de los productos más vendidos
    """
    try:
        with engine.connect() as conn:
            query = text("""
                SELECT 
                    pr.nombre as producto,
                    SUM(dp.cantidad) as cantidad_vendida,
                    SUM(dp.subtotal) as total_ventas
                FROM detalle_pedido dp
                JOIN productos pr ON dp.producto_id = pr.id
                JOIN pedidos p ON dp.pedido_id = p.id
                WHERE p.estado = 'COMPLETADO'
                GROUP BY pr.nombre
                ORDER BY cantidad_vendida DESC
                LIMIT :limite
            """)
            
            df_productos = pd.read_sql(query, conn, params={'limite': limite})
            
            if len(df_productos) > 0:
                print(f"\n🏆 Top {limite} Productos Más Vendidos:")
                print(df_productos.to_string(index=False))
            else:
                print("\n🏆 No hay productos vendidos registrados")
            
            return df_productos
            
    except Exception as e:
        print(f"Error al generar reporte de productos: {e}")
        return None


def exportar_reporte_excel(engine, nombre_archivo='reporte_pedidos.xlsx'):
    """
    Exporta un reporte completo a Excel
    """
    try:
        with pd.ExcelWriter(nombre_archivo, engine='openpyxl') as writer:
            # Reporte diario
            fecha = datetime.now().date()
            df_diario = generar_reporte_pedidos_diario(engine, fecha)
            if df_diario is not None and len(df_diario) > 0:
                df_diario.to_excel(writer, sheet_name='Pedidos Diarios', index=False)
            
            # Reporte por estado
            df_estados = generar_reporte_pedidos_por_estado(engine)
            if df_estados is not None and len(df_estados) > 0:
                df_estados.to_excel(writer, sheet_name='Por Estado', index=False)
            
            # Productos más vendidos
            df_productos = generar_reporte_productos_mas_vendidos(engine)
            if df_productos is not None and len(df_productos) > 0:
                df_productos.to_excel(writer, sheet_name='Productos Más Vendidos', index=False)
        
        print(f"\n✅ Reporte exportado a {nombre_archivo}")
        
    except Exception as e:
        print(f"Error al exportar reporte: {e}")


def main():
    """Función principal del script de reportes"""
    print("=" * 50)
    print("Reporte de Pedidos - Licorera Bar Beer")
    print("=" * 50)
    
    # Conectar a la base de datos
    engine = conectar_bd()
    if not engine:
        print("❌ No se pudo conectar a la base de datos")
        return
    
    print("✅ Conexión establecida con la base de datos")
    
    # Generar reportes
    generar_reporte_pedidos_diario(engine)
    generar_reporte_pedidos_por_estado(engine)
    generar_reporte_productos_mas_vendidos(engine)
    
    # Exportar a Excel
    exportar_reporte_excel(engine)
    
    print("\n" + "=" * 50)
    print("Proceso de reportes completado")
    print("=" * 50)


if __name__ == "__main__":
    main()

