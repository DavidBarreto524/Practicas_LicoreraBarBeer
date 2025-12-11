# Cómo Usar Maven en el Proyecto - Guía Práctica

## ✅ Después de Instalar Maven

Una vez que hayas instalado Maven y configurado `MAVEN_HOME` y el PATH, puedes usar Maven en tu proyecto.

## 🚀 Comandos Básicos de Maven

### 1. Verificar que Maven Funciona

```powershell
# Verificar versión de Maven
mvn -version

# Debe mostrar algo como:
# Apache Maven 3.9.5
# Maven home: C:\tools\apache-maven-3.9.5
# Java version: 17.x.x
```

### 2. Navegar al Directorio Backend

```powershell
# Desde el directorio raíz del proyecto
cd backend

# O con ruta completa
cd "C:\Users\David Barreto\OneDrive - PARKING INTERNATIONAL_SAS\Documentos\Practicas\Proyecto\LICORERA BAR BEER\backend"
```

### 3. Compilar el Proyecto

```powershell
# Limpiar y compilar
mvn clean install

# Este comando:
# - Limpia compilaciones anteriores (clean)
# - Compila el código fuente
# - Ejecuta los tests
# - Empaqueta el proyecto en un JAR
```

### 4. Compilar sin Ejecutar Tests

```powershell
# Si los tests fallan y quieres compilar de todos modos
mvn clean install -DskipTests
```

### 5. Ejecutar la Aplicación Spring Boot

```powershell
# Ejecutar la aplicación
mvn spring-boot:run

# La aplicación se iniciará en: http://localhost:8080
```

### 6. Solo Compilar (Sin Instalar)

```powershell
# Solo compilar sin instalar en el repositorio local
mvn clean compile
```

## 📋 Secuencia Completa de Trabajo

### Primera Vez (Compilar y Ejecutar)

```powershell
# 1. Navegar al backend
cd backend

# 2. Compilar el proyecto
mvn clean install

# 3. Si la compilación es exitosa, ejecutar la aplicación
mvn spring-boot:run
```

### Desarrollo Diario

```powershell
# 1. Navegar al backend
cd backend

# 2. Ejecutar directamente (Maven compilará si es necesario)
mvn spring-boot:run
```

## 🔍 Comandos Útiles Adicionales

### Ver Dependencias del Proyecto

```powershell
mvn dependency:tree
```

### Limpiar Solo

```powershell
mvn clean
```

### Ejecutar Tests

```powershell
mvn test
```

### Empaquetar el Proyecto

```powershell
mvn package

# Genera el JAR en: backend\target\licorera-backend-1.0.0.jar
```

### Ver Ayuda de Maven

```powershell
mvn help:help
```

## ⚠️ Errores Comunes y Soluciones

### Error: "mvn no se reconoce"

**Causa:** Maven no está en el PATH o no cerraste PowerShell

**Solución:**
1. Verifica que `MAVEN_HOME` esté configurado:
   ```powershell
   echo $env:MAVEN_HOME
   ```
2. Verifica que `%MAVEN_HOME%\bin` esté en el PATH
3. **Cierra y vuelve a abrir PowerShell**

### Error: "JAVA_HOME not found"

**Causa:** Java 17 no está configurado

**Solución:**
- Instala y configura Java 17
- Consulta: `GUIA_INSTALACION_JAVA17.md`

### Error: "Compilation failure"

**Causa:** Errores en el código Java

**Solución:**
- Revisa los errores de compilación en la salida
- Corrige los errores en el código
- Vuelve a compilar

### Error: "Port 8080 already in use"

**Causa:** Otra aplicación está usando el puerto 8080

**Solución:**
1. Cerrar la aplicación que usa el puerto 8080, o
2. Cambiar el puerto en `backend/src/main/resources/application.properties`:
   ```
   server.port=8081
   ```

## 📝 Ejemplo Completo: Primera Ejecución

```powershell
# 1. Verificar Maven
mvn -version

# 2. Navegar al proyecto
cd "C:\Users\David Barreto\OneDrive - PARKING INTERNATIONAL_SAS\Documentos\Practicas\Proyecto\LICORERA BAR BEER\backend"

# 3. Compilar
mvn clean install

# 4. Si la compilación es exitosa, ejecutar
mvn spring-boot:run

# 5. La aplicación estará disponible en:
# http://localhost:8080
# API: http://localhost:8080/api
```

## 🎯 Comandos Rápidos de Referencia

| Comando | Descripción |
|---------|-------------|
| `mvn -version` | Verificar versión de Maven |
| `mvn clean install` | Limpiar, compilar e instalar |
| `mvn clean compile` | Solo compilar |
| `mvn spring-boot:run` | Ejecutar aplicación Spring Boot |
| `mvn test` | Ejecutar tests |
| `mvn package` | Empaquetar en JAR |
| `mvn clean` | Limpiar compilaciones anteriores |

## 📚 Documentación Relacionada

- **Instalar Maven**: `SOLUCION_RAPIDA_MAVEN.md`
- **Agregar al PATH**: `AGREGAR_MAVEN_AL_PATH.md`
- **Instalar Java 17**: `GUIA_INSTALACION_JAVA17.md`

## ✅ Checklist Antes de Usar Maven

- [ ] Maven está instalado (`mvn -version` funciona)
- [ ] `MAVEN_HOME` está configurado
- [ ] `%MAVEN_HOME%\bin` está en el PATH
- [ ] Java 17 está instalado y configurado
- [ ] Estás en el directorio `backend` del proyecto





