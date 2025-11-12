# Solución: Error SSL al Descargar Maven

## ❌ Error Común

Si recibes este error:
```
SSLHandshakeException: PKIX path building failed: unable to find valid certification path to requested target
```

Significa que Java no puede validar el certificado SSL al intentar descargar Maven.

## 🔍 Causas Posibles

1. **Proxy corporativo** interceptando conexiones SSL
2. **Certificados de Java desactualizados**
3. **Firewall corporativo** bloqueando conexiones
4. **Java 8** con certificados antiguos (necesitas Java 17)

## ✅ Soluciones

### Solución 1: Descargar Maven Manualmente (Recomendado)

Si estás en un entorno corporativo, descarga Maven manualmente:

1. **Descargar Maven 3.9.5**:
   - Ve a: https://maven.apache.org/download.cgi
   - Descarga: `apache-maven-3.9.5-bin.zip`
   - O usa este enlace directo: https://dlcdn.apache.org/maven/maven-3/3.9.5/binaries/apache-maven-3.9.5-bin.zip

2. **Extraer Maven**:
   - Extrae el archivo ZIP a una ubicación como: `C:\Program Files\Apache\maven`
   - O a: `C:\tools\maven`

3. **Configurar Maven Manualmente**:
   - Configura `MAVEN_HOME` apuntando a la carpeta extraída
   - Agrega `%MAVEN_HOME%\bin` al PATH
   - Usa `mvn` directamente en lugar de `mvnw.cmd`

### Solución 2: Actualizar Certificados de Java

Si tienes Java 17 instalado, actualiza los certificados:

```powershell
# Actualizar certificados (requiere Java 17)
keytool -import -alias maven-repo -keystore "$env:JAVA_HOME\lib\security\cacerts" -file maven-cert.crt -storepass changeit
```

### Solución 3: Usar Maven Instalado (Sin Wrapper)

Si tienes Maven instalado en el sistema:

```powershell
# Verificar si Maven está instalado
mvn -version

# Si está instalado, usar directamente:
mvn clean install
mvn spring-boot:run
```

### Solución 4: Configurar Proxy (Si estás en red corporativa)

Si estás detrás de un proxy corporativo:

1. **Crear archivo de configuración de Maven**:
   - Ubicación: `%USERPROFILE%\.m2\settings.xml`

2. **Configurar proxy en settings.xml**:

```xml
<settings>
  <proxies>
    <proxy>
      <id>corporate-proxy</id>
      <active>true</active>
      <protocol>https</protocol>
      <host>proxy.empresa.com</host>
      <port>8080</port>
      <username>tu_usuario</username>
      <password>tu_contraseña</password>
    </proxy>
  </proxies>
</settings>
```

### Solución 5: Deshabilitar Verificación SSL (NO RECOMENDADO - Solo para desarrollo)

**⚠️ ADVERTENCIA: Solo para desarrollo local, nunca en producción**

```powershell
# Configurar variable de entorno para deshabilitar verificación SSL
$env:MAVEN_OPTS = "-Dmaven.wagon.http.ssl.insecure=true -Dmaven.wagon.http.ssl.allowall=true"
```

## 🎯 Solución Rápida Recomendada

**👉 Ver guía completa en: `INSTALAR_MAVEN_MANUAL.md`**

### Opción A: Instalar Maven Manualmente

1. **Descargar Maven**:
   ```powershell
   # Crear directorio para Maven
   New-Item -ItemType Directory -Path "C:\tools\maven" -Force
   
   # Descargar Maven (puede fallar si hay proxy)
   $mavenUrl = "https://dlcdn.apache.org/maven/maven-3/3.9.5/binaries/apache-maven-3.9.5-bin.zip"
   $mavenZip = "$env:TEMP\apache-maven-3.9.5-bin.zip"
   Invoke-WebRequest -Uri $mavenUrl -OutFile $mavenZip
   
   # Extraer
   Expand-Archive -Path $mavenZip -DestinationPath "C:\tools" -Force
   ```

2. **Configurar Variables de Entorno**:
   ```powershell
   # Configurar MAVEN_HOME
   [System.Environment]::SetEnvironmentVariable('MAVEN_HOME', 'C:\tools\apache-maven-3.9.5', [System.EnvironmentVariableTarget]::Machine)
   
   # Agregar al PATH
   $currentPath = [System.Environment]::GetEnvironmentVariable('Path', [System.EnvironmentVariableTarget]::Machine)
   $newPath = "$currentPath;C:\tools\apache-maven-3.9.5\bin"
   [System.Environment]::SetEnvironmentVariable('Path', $newPath, [System.EnvironmentVariableTarget]::Machine)
   ```

3. **Usar Maven directamente**:
   ```powershell
   cd backend
   mvn clean install
   mvn spring-boot:run
   ```

### Opción B: Usar Chocolatey (Si está disponible)

```powershell
# Instalar Maven con Chocolatey
choco install maven
```

## 📝 Verificar Solución

Después de aplicar una solución:

```powershell
# Verificar Maven
mvn -version

# O si usas el wrapper:
cd backend
.\mvnw.cmd -version
```

## 🔧 Si Nada Funciona

Como último recurso, puedes:

1. **Descargar Maven desde otro dispositivo** (sin proxy)
2. **Copiar la carpeta `.mvn` completa** desde otro proyecto que funcione
3. **Usar Maven instalado globalmente** en lugar del wrapper

## 📚 Referencias

- [Maven Download](https://maven.apache.org/download.cgi)
- [Maven SSL Issues](https://maven.apache.org/wrapper/)
- [Java Certificate Management](https://docs.oracle.com/javase/tutorial/security/toolsign/rstep2.html)
