# Solución: No Puedo Ver los Datos o la Carta Digital

## 🔍 Problema Identificado

El problema es que **Spring Security está bloqueando las peticiones** del frontend al backend porque no hay una configuración de seguridad que permita acceso público a los endpoints.

## ✅ Solución Implementada

He creado un archivo de configuración de seguridad (`SecurityConfig.java`) que permite acceso público a los endpoints de productos y pedidos.

### Archivo Creado:
- `backend/src/main/java/com/licorerabarbeer/config/SecurityConfig.java`

Este archivo:
- ✅ Deshabilita CSRF para permitir peticiones desde el frontend
- ✅ Configura CORS para permitir peticiones desde `http://localhost:3000`
- ✅ Permite acceso público a todos los endpoints bajo `/api/**`

## 🚀 Pasos para Ver los Datos

### 1. Reiniciar el Backend

Después de crear el archivo de configuración de seguridad, necesitas **reiniciar el backend** para que los cambios surtan efecto:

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

### 3. Iniciar el Frontend

```powershell
cd frontend
npm start
```

O usar el script:
```powershell
.\ejecutar-frontend.ps1
```

### 4. Abrir el Navegador

Abre tu navegador en: **http://localhost:3000**

Navega a la página de **Carta** para ver los productos.

## 🔧 Verificación

### Verificar que el Backend Responda Correctamente

Ejecuta este comando en PowerShell:

```powershell
Invoke-WebRequest -Uri "http://localhost:8080/api/productos/disponibles" -Method GET -UseBasicParsing
```

Si funciona correctamente, deberías ver un código de estado 200 y una lista de productos en formato JSON.

### Verificar en el Navegador

1. Abre las **Herramientas de Desarrollador** (F12)
2. Ve a la pestaña **Network** (Red)
3. Recarga la página
4. Busca la petición a `/api/productos/disponibles`
5. Verifica que el estado sea **200 OK** y que haya datos en la respuesta

## 📋 Checklist de Verificación

- [ ] PostgreSQL está corriendo (`docker ps`)
- [ ] Backend está corriendo en el puerto 8080
- [ ] Frontend está corriendo en el puerto 3000
- [ ] El archivo `SecurityConfig.java` existe en `backend/src/main/java/com/licorerabarbeer/config/`
- [ ] El backend se reinició después de crear el archivo de configuración
- [ ] No hay errores en la consola del navegador
- [ ] No hay errores en la consola del backend

## 🐛 Solución de Problemas

### Si aún no ves los datos:

1. **Verifica que el backend esté corriendo:**
   ```powershell
   Test-NetConnection -ComputerName localhost -Port 8080
   ```

2. **Verifica que los datos estén en la base de datos:**
   ```powershell
   cd database
   .\verificar_datos.ps1
   ```

3. **Verifica la consola del navegador:**
   - Abre las Herramientas de Desarrollador (F12)
   - Ve a la pestaña Console
   - Busca errores relacionados con CORS o conexión

4. **Verifica los logs del backend:**
   - Busca errores en la consola donde está corriendo el backend
   - Verifica que no haya errores de conexión a la base de datos

### Error: "CORS policy: No 'Access-Control-Allow-Origin' header"

Este error significa que CORS no está configurado correctamente. Asegúrate de:
- Que el archivo `SecurityConfig.java` existe
- Que el backend se reinició después de crear el archivo
- Que la configuración de CORS permite `http://localhost:3000`

### Error: "401 Unauthorized"

Este error significa que Spring Security está bloqueando la petición. Asegúrate de:
- Que el archivo `SecurityConfig.java` existe
- Que los endpoints están configurados como `.permitAll()`
- Que el backend se reinició después de crear el archivo

### Error: "Connection refused" o "Network Error"

Este error significa que el backend no está corriendo. Asegúrate de:
- Que el backend esté iniciado
- Que esté corriendo en el puerto 8080
- Que no haya otro proceso usando el puerto 8080

## 📝 Notas Importantes

1. **El archivo de configuración de seguridad es necesario** porque Spring Security bloquea todas las peticiones por defecto cuando está en el classpath.

2. **Debes reiniciar el backend** después de crear o modificar archivos de configuración de Spring.

3. **Los datos están en la base de datos**, el problema es solo la configuración de seguridad que bloquea el acceso.

4. **CORS debe estar configurado** para permitir peticiones desde el frontend al backend.

## 🎯 Próximos Pasos

Una vez que puedas ver los datos:

1. Verifica que todos los productos se muestren correctamente
2. Prueba la funcionalidad de crear pedidos
3. Verifica que las imágenes se muestren (si están configuradas)
4. Prueba los filtros por categoría (si están implementados)

## 📚 Recursos Adicionales

- [Documentación de Spring Security](https://spring.io/projects/spring-security)
- [Documentación de CORS en Spring](https://docs.spring.io/spring-framework/reference/web/webmvc-cors.html)
- [Guía de configuración de seguridad](https://spring.io/guides/topicals/spring-security-architecture)

