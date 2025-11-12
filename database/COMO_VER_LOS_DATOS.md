# Cómo Ver los Datos de PostgreSQL

## ✅ Los Datos Están en la Base de Datos

Los datos se cargaron correctamente. Puedes verificar esto ejecutando:

```powershell
cd database
.\verificar_datos.ps1
```

## 📊 Resumen de Datos Cargados

- **8 Usuarios** (1 admin, 5 clientes, 2 empleados)
- **8 Categorías** (Cervezas, Licores, Vinos, Whisky, Ron, Vodka, Tequila, Aperitivos)
- **98 Productos** (productos de ejemplo para cada categoría)
- **8 Pedidos** (pedidos de ejemplo con diferentes estados)
- **15 Detalles de Pedidos** (detalles asociados a cada pedido)
- **47 Movimientos de Inventario** (historial de entradas, salidas y ajustes)

## 🔍 Formas de Ver los Datos

### 1. Usando el Script de Verificación (Recomendado)

```powershell
cd database
.\verificar_datos.ps1
```

Este script muestra todos los datos de forma organizada.

### 2. Accediendo Directamente a PostgreSQL

```powershell
# Iniciar el contenedor si no está corriendo
docker start licorera-postgres

# Acceder a PostgreSQL
docker exec -it licorera-postgres psql -U licorera_user -d licorera_db
```

Luego ejecuta consultas SQL:

```sql
-- Ver todos los usuarios
SELECT * FROM usuarios;

-- Ver todos los productos
SELECT * FROM productos;

-- Ver todos los pedidos
SELECT * FROM pedidos;

-- Ver productos con sus categorías
SELECT p.id, p.nombre, p.precio, p.stock, c.nombre as categoria 
FROM productos p 
LEFT JOIN categorias c ON p.categoria_id = c.id 
ORDER BY p.id;

-- Ver pedidos con información del cliente
SELECT p.id, u.nombre as cliente, p.estado, p.total, p.fecha_creacion 
FROM pedidos p 
LEFT JOIN usuarios u ON p.usuario_id = u.id 
ORDER BY p.id;
```

### 3. A través de la Aplicación Web

Para ver los datos en la aplicación web, necesitas:

1. **Asegurarte de que PostgreSQL esté corriendo:**
   ```powershell
   docker start licorera-postgres
   ```

2. **Iniciar el Backend:**
   ```powershell
   cd backend
   .\mvnw.cmd spring-boot:run
   ```
   O usar el script:
   ```powershell
   .\ejecutar-backend.ps1
   ```

3. **Iniciar el Frontend:**
   ```powershell
   cd frontend
   npm start
   ```
   O usar el script:
   ```powershell
   .\ejecutar-frontend.ps1
   ```

4. **Abrir el navegador:**
   - Frontend: http://localhost:3000
   - Backend API: http://localhost:8080/api

### 4. Usando Herramientas de Base de Datos

Puedes usar herramientas como:
- **pgAdmin** (interfaz gráfica para PostgreSQL)
- **DBeaver** (cliente universal de base de datos)
- **DataGrip** (IDE de JetBrains para bases de datos)

**Configuración de conexión:**
- Host: `localhost`
- Puerto: `5432`
- Base de datos: `licorera_db`
- Usuario: `licorera_user`
- Contraseña: `licorera_pass`

## 🔧 Solución de Problemas

### Si no ves los datos en la aplicación web:

1. **Verifica que PostgreSQL esté corriendo:**
   ```powershell
   docker ps
   ```
   Si no está corriendo:
   ```powershell
   docker start licorera-postgres
   ```

2. **Verifica que el Backend esté corriendo:**
   ```powershell
   curl http://localhost:8080/api/productos
   ```
   Si no responde, inicia el backend.

3. **Verifica la conexión del Backend a la Base de Datos:**
   - Revisa `backend/src/main/resources/application.properties`
   - Asegúrate de que las credenciales sean correctas:
     ```
     spring.datasource.url=jdbc:postgresql://localhost:5432/licorera_db
     spring.datasource.username=licorera_user
     spring.datasource.password=licorera_pass
     ```

4. **Verifica que el Frontend esté conectado al Backend:**
   - Revisa que el frontend esté usando la URL correcta: `http://localhost:8080/api`
   - Verifica la consola del navegador para errores de conexión

### Si los datos no aparecen en PostgreSQL:

1. **Verifica que los datos se cargaron:**
   ```powershell
   cd database
   .\verificar_datos.ps1
   ```

2. **Si no hay datos, vuelve a cargarlos:**
   ```powershell
   cd database
   .\cargar_datos.ps1
   ```

3. **Si hay errores, verifica el contenedor:**
   ```powershell
   docker logs licorera-postgres
   ```

## 📝 Consultas Útiles

```sql
-- Contar registros por tabla
SELECT 'usuarios' as tabla, COUNT(*) as total FROM usuarios
UNION ALL
SELECT 'categorias', COUNT(*) FROM categorias
UNION ALL
SELECT 'productos', COUNT(*) FROM productos
UNION ALL
SELECT 'pedidos', COUNT(*) FROM pedidos
UNION ALL
SELECT 'detalle_pedido', COUNT(*) FROM detalle_pedido
UNION ALL
SELECT 'movimientos_inventario', COUNT(*) FROM movimientos_inventario;

-- Ver productos por categoría
SELECT c.nombre as categoria, COUNT(p.id) as total_productos
FROM categorias c
LEFT JOIN productos p ON c.id = p.categoria_id
GROUP BY c.nombre
ORDER BY total_productos DESC;

-- Ver pedidos por estado
SELECT estado, COUNT(*) as total, SUM(total) as total_ventas
FROM pedidos
GROUP BY estado;

-- Ver productos con stock bajo
SELECT nombre, stock, stock_minimo
FROM productos
WHERE stock <= stock_minimo
ORDER BY stock ASC;
```

## 🎯 Próximos Pasos

1. Si quieres ver los datos en la aplicación web, asegúrate de que tanto el backend como el frontend estén corriendo.
2. Si solo quieres verificar los datos en la base de datos, usa el script `verificar_datos.ps1`.
3. Si necesitas agregar más datos, puedes modificar el archivo `data.sql` y volver a ejecutar `cargar_datos.ps1`.

