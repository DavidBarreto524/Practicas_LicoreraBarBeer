# Solución: Error SSL con Java 25

## ✅ Situación Actual

- Tienes **Java 25** instalado (versión 25.0.1)
- `JAVA_HOME` está apuntando a **Java 7** (incorrecto)
- Maven Wrapper no puede descargar Maven por error SSL

## 🔧 Solución: Configurar JAVA_HOME Correctamente

### Paso 1: Encontrar la Instalación Real de Java 25

Ejecuta estos comandos para encontrar Java 25:

```powershell
# Buscar en ubicaciones comunes
Get-ChildItem "C:\Program Files" -Directory | Where-Object { $_.Name -like "*java*" -or $_.Name -like "*jdk*" } | Select-Object Name, FullName

# Verificar registro de Windows
Get-ChildItem "HKLM:\SOFTWARE\JavaSoft\Java Development Kit" -ErrorAction SilentlyContinue
```

### Paso 2: Configurar JAVA_HOME Temporalmente

Una vez que encuentres la ruta de Java 25, configura JAVA_HOME:

```powershell
# Reemplaza con la ruta real de tu Java 25
# Ejemplo si está en:
# C:\Program Files\Java\jdk-25
$env:JAVA_HOME = "C:\Program Files\Java\jdk-25"
$env:PATH = "$env:JAVA_HOME\bin;$env:PATH"

# Verificar
echo $env:JAVA_HOME
java -version
```

### Paso 3: Descargar Maven Manualmente

Si el error SSL persiste, descarga Maven manualmente:

```powershell
# Crear directorio
$mavenDir = "$env:USERPROFILE\.m2\wrapper\dists\apache-maven-3.9.5"
New-Item -ItemType Directory -Force -Path $mavenDir | Out-Null

# Descargar Maven
$mavenUrl = "https://repo.maven.apache.org/maven2/org/apache/maven/apache-maven/3.9.5/apache-maven-3.9.5-bin.zip"
$mavenZip = "$env:TEMP\apache-maven-3.9.5-bin.zip"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-WebRequest -Uri $mavenUrl -OutFile $mavenZip -UseBasicParsing

# Extraer
Expand-Archive -Path $mavenZip -DestinationPath $mavenDir -Force

# Limpiar
Remove-Item $mavenZip -Force
```

### Paso 4: Probar Maven

```powershell
cd backend
.\mvnw.cmd clean install
```

## ⚠️ Nota sobre Java 25

Java 25 es una versión muy nueva (2025). El proyecto está configurado para **Java 17**, que es LTS (Long Term Support). 

**Recomendación:** Considera instalar Java 17 LTS para mejor compatibilidad:
- https://adoptium.net/ (Eclipse Adoptium)
- Selecciona versión 17 LTS

## 🔍 Verificar Configuración Actual

```powershell
# Ver JAVA_HOME actual
echo $env:JAVA_HOME

# Ver versión de Java
java -version

# Ver dónde está Java
where.exe java
```

## 📝 Configurar JAVA_HOME Permanente

Una vez que encuentres la ruta correcta de Java 25:

1. Presiona `Win + R`
2. Escribe: `sysdm.cpl` y presiona Enter
3. Ve a **"Opciones avanzadas"**
4. Haz clic en **"Variables de entorno"**
5. En **"Variables del sistema"**, busca `JAVA_HOME`
6. Si existe, edítalo; si no, créalo
7. Configura la ruta a tu Java 25
8. Asegúrate de que `%JAVA_HOME%\bin` esté en el PATH
9. **Cierra y vuelve a abrir PowerShell**

## 🚀 Solución Rápida: Usar Java 17

Si prefieres usar Java 17 (recomendado para el proyecto):

1. Descarga Java 17 desde: https://adoptium.net/
2. Instálalo
3. Configura `JAVA_HOME` apuntando a Java 17
4. Prueba Maven nuevamente

Ver guía completa: `GUIA_INSTALACION_JAVA17.md`

