"""
Script de automatización para alertas de inventario
Licorera Bar Beer - Sistema de Inventario y Pedidos
"""

import schedule
import time
from sqlalchemy import create_engine, text
import os
from dotenv import load_dotenv
from datetime import datetime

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


def verificar_stock_bajo():
    """
    Verifica productos con stock bajo y genera alertas
    """
    engine = conectar_bd()
    if not engine:
        print("❌ No se pudo conectar a la base de datos")
        return
    
    try:
        with engine.connect() as conn:
            query = text("""
                SELECT id, nombre, stock, stock_minimo
                FROM productos
                WHERE stock <= stock_minimo AND activo = true
            """)
            
            result = conn.execute(query)
            productos_stock_bajo = result.fetchall()
            
            if productos_stock_bajo:
                print(f"\n⚠️  ALERTA: {len(productos_stock_bajo)} productos con stock bajo")
                print(f"Fecha: {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}")
                print("-" * 50)
                for producto in productos_stock_bajo:
                    print(f"  • {producto[1]} - Stock: {producto[2]} (Mínimo: {producto[3]})")
                print("-" * 50)
                # Aquí se podría enviar un email o notificación
            else:
                print(f"\n✅ Stock normal - {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}")
                
    except Exception as e:
        print(f"Error al verificar stock: {e}")


def verificar_pedidos_pendientes():
    """
    Verifica pedidos pendientes que requieren atención
    """
    engine = conectar_bd()
    if not engine:
        return
    
    try:
        with engine.connect() as conn:
            query = text("""
                SELECT COUNT(*) as cantidad
                FROM pedidos
                WHERE estado = 'PENDIENTE'
                AND fecha_creacion < NOW() - INTERVAL '1 hour'
            """)
            
            result = conn.execute(query)
            cantidad = result.fetchone()[0]
            
            if cantidad > 0:
                print(f"\n📦 ALERTA: {cantidad} pedidos pendientes por más de 1 hora")
                print(f"Fecha: {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}")
            else:
                print(f"\n✅ No hay pedidos pendientes antiguos")
                
    except Exception as e:
        print(f"Error al verificar pedidos: {e}")


def tarea_diaria():
    """
    Tarea que se ejecuta diariamente
    """
    print("\n" + "=" * 50)
    print("Ejecutando tareas diarias de automatización")
    print("=" * 50)
    
    verificar_stock_bajo()
    verificar_pedidos_pendientes()
    
    print("\n" + "=" * 50)


def main():
    """Función principal del script de automatización"""
    print("=" * 50)
    print("Sistema de Automatización - Licorera Bar Beer")
    print("=" * 50)
    print("Iniciando programación de tareas...")
    
    # Programar tareas
    schedule.every().day.at("09:00").do(tarea_diaria)
    schedule.every(6).hours.do(verificar_stock_bajo)
    schedule.every(2).hours.do(verificar_pedidos_pendientes)
    
    print("✅ Tareas programadas:")
    print("   - Verificación diaria: 09:00")
    print("   - Verificación de stock: Cada 6 horas")
    print("   - Verificación de pedidos: Cada 2 horas")
    print("\nPresiona Ctrl+C para detener el servicio")
    print("=" * 50)
    
    # Ejecutar tareas programadas
    while True:
        schedule.run_pending()
        time.sleep(60)  # Verificar cada minuto


if __name__ == "__main__":
    try:
        main()
    except KeyboardInterrupt:
        print("\n\n⚠️  Servicio de automatización detenido")

