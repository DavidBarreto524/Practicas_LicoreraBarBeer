# Solución: Error "no existe la relación 'productos'"

## 🔍 Problema Identificado

El error en el log del backend muestra:
```
ERROR: no existe la relaci¾n ½productos╗
```

Aunque las tablas **SÍ existen** en la base de datos, Hibernate no las está encontrando correctamente.

## ✅ Solución Implementada

He actualizado la configuración de Hibernate en `application.properties` para:

1. **Cambiar `ddl-auto` de `update` a `none`**: Las tablas ya existen, no necesitamos que Hibernate intente modificarlas
2. **Agregar configuración explícita del esquema**: `spring.jpa.properties.hibernate.default_schema=public`
3. **Deshabilitar identificadores entre comillas**: `spring.jpa.properties.hibernate.globally_quoted_identifiers=false`

### Cambios Realizados:

```properties
# Configuración JPA/Hibernate
spring.jpa.hibernate.ddl-auto=none
spring.jpa.show-sql=true
spring.jpa.properties.hibernate.dialect=org.hibernate.dialect.PostgreSQLDialect
spring.jpa.properties.hibernate.format_sql=true
spring.jpa.properties.hibernate.default_schema=public
spring.jpa.properties.hibernate.globally_quoted_identifiers=false
```

## 🚀 Pasos para Resolver

### 1. Reiniciar el Backend (IMPORTANTE)

**Debes reiniciar el backend** para que los cambios surtan efecto:

```powershell
# Detener el backend si está corriendo (Ctrl+C en la terminal)
# Luego iniciarlo nuevamente:
cd backend
.\mvnw.cmd spring-boot:run
```

O usar el script:
```powershell
.\ejecutar-backend.ps1
```

### 2. Verificar que PostgreSQL esté Corriendo

```powershell
docker start licorera-postgres
```

### 3. Verificar las Tablas

Puedes verificar que las tablas existen:

```powershell
docker exec licorera-postgres psql -U licorera_user -d licorera_db -c "\dt"
```

Deberías ver:
- categorias
- detalle_pedido
- movimientos_inventario
- pedidos
- productos
- usuarios

## 🔧 Verificación

Después de reiniciar el backend, verifica que funcione:

```powershell
Invoke-WebRequest -Uri "http://localhost:8080/api/productos/disponibles" -Method GET -UseBasicParsing
```

Debería devolver un código **200 OK** con una lista de productos en formato JSON.

## 📋 Checklist de Verificación

- [ ] PostgreSQL está corriendo (`docker ps`)
- [ ] Las tablas existen en la base de datos (`\dt` en psql)
- [ ] El archivo `application.properties` tiene la configuración actualizada
- [ ] El backend se reinició después de los cambios
- [ ] No hay errores en la consola del backend
- [ ] El endpoint `/api/productos/disponibles` responde correctamente

## 🐛 Solución de Problemas

### Si el error persiste después de reiniciar:

1. **Verifica que estás usando la base de datos correcta:**
   ```powershell
   docker exec licorera-postgres psql -U licorera_user -d licorera_db -c "SELECT current_database();"
   ```
   Debe mostrar: `licorera_db`

2. **Verifica que las tablas tienen datos:**
   ```powershell
   docker exec licorera-postgres psql -U licorera_user -d licorera_db -c "SELECT COUNT(*) FROM productos;"
   ```

3. **Verifica la conexión del backend:**
   - Revisa `backend/src/main/resources/application.properties`
   - Asegúrate de que las credenciales sean correctas:
     ```
     spring.datasource.url=jdbc:postgresql://localhost:5432/licorera_db
     spring.datasource.username=licorera_user
     spring.datasource.password=licorera_pass
     ```

4. **Limpia y recompila el proyecto:**
   ```powershell
   cd backend
   .\mvnw.cmd clean
   .\mvnw.cmd spring-boot:run
   ```

## 📝 Notas Importantes

1. **`ddl-auto=none`**: Esto evita que Hibernate intente modificar las tablas existentes. Las tablas ya están creadas por el script `init.sql`.

2. **Esquema explícito**: Al especificar `default_schema=public`, le decimos a Hibernate que busque las tablas en el esquema `public`.

3. **Identificadores sin comillas**: Al deshabilitar `globally_quoted_identifiers`, evitamos problemas con mayúsculas/minúsculas en los nombres de las tablas.

4. **Reinicio necesario**: Cualquier cambio en `application.properties` requiere reiniciar el backend.

## 🎯 Próximos Pasos

Una vez que el backend funcione correctamente:

1. Verifica que puedas acceder a `/api/productos/disponibles`
2. Verifica que puedas acceder a `/api/productos`
3. Inicia el frontend y verifica que puedas ver los productos en la carta digital




