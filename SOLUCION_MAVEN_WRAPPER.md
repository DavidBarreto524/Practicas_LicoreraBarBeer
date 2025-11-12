# Solución: Error Maven Wrapper - maven-wrapper.jar no encontrado

## ❌ Error Común

Si recibes este error:
```
Error: no se ha encontrado o cargado la clase principal org.apache.maven.wrapper.MavenWrapperMain
```

O:
```
Error en el servidor remoto: (404) No se encontró.
```

## ✅ Solución

El archivo `maven-wrapper.jar` no existe o no se pudo descargar automáticamente.

### Solución Aplicada

El archivo `maven-wrapper.jar` ha sido descargado manualmente y colocado en:
```
backend\.mvn\wrapper\maven-wrapper.jar
```

## 🔍 Verificar que el Archivo Existe

```powershell
Test-Path "backend\.mvn\wrapper\maven-wrapper.jar"
# Debe mostrar: True
```

## 🚀 Probar Ahora

Ahora deberías poder ejecutar Maven:

```powershell
cd backend
.\mvnw.cmd clean install
```

**Nota:** Aún necesitas tener Java 17 configurado. Si recibes el error de `JAVA_HOME`, consulta:
- `GUIA_INSTALACION_JAVA17.md` - Para instalar Java 17
- `CONFIGURAR_JAVA_HOME_RAPIDO.md` - Para configurar JAVA_HOME

## 📝 Si el Problema Persiste

Si el archivo se elimina o necesitas descargarlo nuevamente:

```powershell
$projectPath = "C:\Users\David Barreto\OneDrive - PARKING INTERNATIONAL_SAS\Documentos\Practicas\Proyecto\LICORERA BAR BEER"
$wrapperPath = Join-Path $projectPath "backend\.mvn\wrapper\maven-wrapper.jar"
$wrapperUrl = "https://repo.maven.apache.org/maven2/org/apache/maven/wrapper/maven-wrapper/3.1.1/maven-wrapper-3.1.1.jar"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-WebRequest -Uri $wrapperUrl -OutFile $wrapperPath
```

## ✅ Estado Actual

- ✅ `maven-wrapper.jar` descargado y colocado correctamente
- ⚠️ Pendiente: Configurar Java 17 y JAVA_HOME

## Próximos Pasos

1. **Instalar Java 17** (si aún no lo tienes): Ver `GUIA_INSTALACION_JAVA17.md`
2. **Configurar JAVA_HOME**: Ver `CONFIGURAR_JAVA_HOME_RAPIDO.md`
3. **Probar Maven**: `.\mvnw.cmd clean install`

