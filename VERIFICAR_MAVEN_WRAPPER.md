# Verificar Maven Wrapper - Guía Rápida

## ✅ Verificación Correcta

El archivo `maven-wrapper.jar` **existe** y está en la ubicación correcta.

### Desde el Directorio del Proyecto

```powershell
# 1. Navegar al directorio del proyecto
cd "C:\Users\David Barreto\OneDrive - PARKING INTERNATIONAL_SAS\Documentos\Practicas\Proyecto\LICORERA BAR BEER"

# 2. Verificar que el archivo existe
Test-Path "backend\.mvn\wrapper\maven-wrapper.jar"
# Debe mostrar: True

# 3. Ver detalles del archivo
Get-Item "backend\.mvn\wrapper\maven-wrapper.jar" | Select-Object Name, Length, LastWriteTime
```

### Desde el Directorio Backend

```powershell
# 1. Navegar al backend
cd "C:\Users\David Barreto\OneDrive - PARKING INTERNATIONAL_SAS\Documentos\Practicas\Proyecto\LICORERA BAR BEER\backend"

# 2. Verificar que el archivo existe
Test-Path ".mvn\wrapper\maven-wrapper.jar"
# Debe mostrar: True
```

## 🚀 Probar Maven Ahora

Ahora que el archivo existe, puedes probar Maven:

```powershell
# Desde el directorio del proyecto
cd "C:\Users\David Barreto\OneDrive - PARKING INTERNATIONAL_SAS\Documentos\Practicas\Proyecto\LICORERA BAR BEER\backend"

# Ejecutar Maven
.\mvnw.cmd clean install
```

**Nota:** Si recibes el error de `JAVA_HOME`, necesitas instalar y configurar Java 17 primero.

## 📍 Ubicación del Archivo

El archivo está en:
```
C:\Users\David Barreto\OneDrive - PARKING INTERNATIONAL_SAS\Documentos\Practicas\Proyecto\LICORERA BAR BEER\backend\.mvn\wrapper\maven-wrapper.jar
```

## ⚠️ Si el Comando Muestra False

Si `Test-Path` muestra `False`, significa que estás ejecutando el comando desde un directorio diferente. Asegúrate de:

1. Estar en el directorio del proyecto, o
2. Usar la ruta completa del proyecto

### Solución: Usar Ruta Completa

```powershell
$projectPath = "C:\Users\David Barreto\OneDrive - PARKING INTERNATIONAL_SAS\Documentos\Practicas\Proyecto\LICORERA BAR BEER"
Test-Path (Join-Path $projectPath "backend\.mvn\wrapper\maven-wrapper.jar")
```

## ✅ Estado Actual

- ✅ `maven-wrapper.jar` existe y está en la ubicación correcta
- ⚠️ Pendiente: Instalar y configurar Java 17

## Próximos Pasos

1. **Verificar Maven Wrapper**: ✅ Completado
2. **Instalar Java 17**: Ver `GUIA_INSTALACION_JAVA17.md`
3. **Configurar JAVA_HOME**: Ver `CONFIGURAR_JAVA_HOME_RAPIDO.md`
4. **Probar Maven**: `.\mvnw.cmd clean install`

