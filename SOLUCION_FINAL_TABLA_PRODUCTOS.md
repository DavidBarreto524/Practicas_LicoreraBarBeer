# Solución Final: Error "no existe la relación 'productos'"

## 🔍 Problema Identificado

El error persistía porque Hibernate no encontraba las tablas aunque existían en PostgreSQL. El problema era que las entidades no especificaban explícitamente el esquema `public`.

## ✅ Solución Implementada

He realizado los siguientes cambios:

### 1. Actualización de `application.properties`

Agregué parámetros a la URL de conexión para especificar el esquema:

```properties
spring.datasource.url=jdbc:postgresql://localhost:5432/licorera_db?currentSchema=public&searchPath=public
```

### 2. Actualización de todas las entidades

Agregué `schema = "public"` explícitamente en todas las anotaciones `@Table`:

- ✅ `Producto.java`: `@Table(name = "productos", schema = "public")`
- ✅ `Categoria.java`: `@Table(name = "categorias", schema = "public")`
- ✅ `Usuario.java`: `@Table(name = "usuarios", schema = "public")`
- ✅ `Pedido.java`: `@Table(name = "pedidos", schema = "public")`
- ✅ `DetallePedido.java`: `@Table(name = "detalle_pedido", schema = "public")`

## 🚀 Pasos para Resolver

### 1. Reiniciar el Backend (IMPORTANTE)

**Debes reiniciar el backend** para que los cambios surtan efecto:

```powershell
# Detén el backend si está corriendo (Ctrl+C en la terminal)
# Luego inícialo nuevamente:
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

### 3. Verificar que Funcione

Después de reiniciar, verifica que funcione:

```powershell
Invoke-WebRequest -Uri "http://localhost:8080/api/productos/disponibles" -Method GET -UseBasicParsing
```

Debería devolver un código **200 OK** con una lista de productos en formato JSON.

## 📋 Cambios Realizados

### Archivos Modificados:

1. **`backend/src/main/resources/application.properties`**
   - Agregado `?currentSchema=public&searchPath=public` a la URL de conexión

2. **`backend/src/main/java/com/licorerabarbeer/model/Producto.java`**
   - Agregado `schema = "public"` a la anotación `@Table`

3. **`backend/src/main/java/com/licorerabarbeer/model/Categoria.java`**
   - Agregado `schema = "public"` a la anotación `@Table`

4. **`backend/src/main/java/com/licorerabarbeer/model/Usuario.java`**
   - Agregado `schema = "public"` a la anotación `@Table`

5. **`backend/src/main/java/com/licorerabarbeer/model/Pedido.java`**
   - Agregado `schema = "public"` a la anotación `@Table`

6. **`backend/src/main/java/com/licorerabarbeer/model/DetallePedido.java`**
   - Agregado `schema = "public"` a la anotación `@Table`

## 🔧 Verificación

Después de reiniciar el backend, verifica que funcione:

```powershell
# Verificar que el endpoint responda correctamente
Invoke-WebRequest -Uri "http://localhost:8080/api/productos/disponibles" -Method GET -UseBasicParsing

# Debería mostrar un código 200 y una lista de productos en JSON
```

## 📝 Notas Importantes

1. **Especificar el esquema explícitamente**: Al agregar `schema = "public"` en las anotaciones `@Table`, le decimos a Hibernate exactamente dónde buscar las tablas.

2. **Parámetros en la URL de conexión**: Los parámetros `currentSchema=public&searchPath=public` aseguran que PostgreSQL use el esquema correcto desde el inicio de la conexión.

3. **Reinicio necesario**: Cualquier cambio en las entidades o en `application.properties` requiere reiniciar el backend.

4. **Los datos están en la base de datos**: El problema era solo la configuración de Hibernate, no los datos.

## 🎯 Próximos Pasos

Una vez que el backend funcione correctamente:

1. Verifica que puedas acceder a `/api/productos/disponibles`
2. Verifica que puedas acceder a `/api/productos`
3. Inicia el frontend y verifica que puedas ver los productos en la carta digital
4. Navega a http://localhost:3000 y ve a la página de Carta

## 🐛 Si el Error Persiste

Si después de reiniciar el backend el error persiste:

1. **Limpia y recompila el proyecto:**
   ```powershell
   cd backend
   .\mvnw.cmd clean
   .\mvnw.cmd compile
   .\mvnw.cmd spring-boot:run
   ```

2. **Verifica que las tablas existan:**
   ```powershell
   docker exec licorera-postgres psql -U licorera_user -d licorera_db -c "\dt"
   ```

3. **Verifica la conexión del backend:**
   - Revisa los logs del backend al iniciar
   - Busca mensajes de conexión a la base de datos
   - Verifica que no haya errores de conexión




