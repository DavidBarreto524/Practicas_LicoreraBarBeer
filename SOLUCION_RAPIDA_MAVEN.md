# Solución Rápida: Instalar Maven Manualmente (Sin SSL)

## 🎯 Problema Actual

El Maven Wrapper no puede descargar Maven automáticamente debido a problemas SSL/proxy. La solución es descargar Maven manualmente desde el navegador.

## 📥 Paso 1: Descargar Maven desde el Navegador

### Opción A: Página Oficial (Recomendado)

1. **Abre tu navegador** (Chrome, Edge, Firefox, etc.)
2. Ve a: **https://maven.apache.org/download.cgi**
3. En la sección **"Files"**, busca:
   - **apache-maven-3.9.5-bin.zip** (o la versión más reciente)
4. Haz clic en el enlace para descargar
5. Guarda el archivo en tu carpeta de **Descargas**

### Opción B: Enlace Directo

Si puedes acceder, usa este enlace directo:
- **https://dlcdn.apache.org/maven/maven-3/3.9.5/binaries/apache-maven-3.9.5-bin.zip**

### Opción C: Mirror Alternativo

Si el enlace anterior no funciona, intenta:
- **https://archive.apache.org/dist/maven/maven-3/3.9.5/binaries/apache-maven-3.9.5-bin.zip**

## 📦 Paso 2: Extraer Maven

1. **Navega a tu carpeta de Descargas**
2. **Busca el archivo**: `apache-maven-3.9.5-bin.zip`
3. **Haz clic derecho** en el archivo → **"Extraer todo..."**
4. **Elige una ubicación** para extraer (recomendado):
   - `C:\tools\apache-maven-3.9.5`
   - O `C:\Program Files\Apache\maven`
5. **Anota la ruta completa** donde extrajiste Maven

**Ejemplo de ruta completa:**
```
C:\tools\apache-maven-3.9.5
```

## ⚙️ Paso 3: Configurar MAVEN_HOME

### Método 1: Interfaz Gráfica

1. Presiona `Win + R`
2. Escribe: `sysdm.cpl` y presiona Enter
3. Ve a **"Opciones avanzadas"**
4. Haz clic en **"Variables de entorno"**
5. En **"Variables del sistema"**, haz clic en **"Nueva"**
6. Configura:
   - **Nombre**: `MAVEN_HOME`
   - **Valor**: La ruta donde extrajiste Maven (ejemplo: `C:\tools\apache-maven-3.9.5`)
7. Haz clic en **"Aceptar"**

### Método 2: PowerShell (Como Administrador)

```powershell
# Reemplaza la ruta con tu ubicación real de Maven
$mavenHome = "C:\tools\apache-maven-3.9.5"

[System.Environment]::SetEnvironmentVariable('MAVEN_HOME', $mavenHome, [System.EnvironmentVariableTarget]::Machine)
```

## 🔗 Paso 4: Agregar al PATH

### Método 1: Interfaz Gráfica

1. En **"Variables de entorno"**, busca la variable **`Path`** en "Variables del sistema"
2. Selecciónala y haz clic en **"Editar"**
3. Haz clic en **"Nuevo"**
4. Escribe: `%MAVEN_HOME%\bin`
5. Haz clic en **"Aceptar"** en todas las ventanas

### Método 2: PowerShell (Como Administrador)

```powershell
# Obtener el PATH actual
$currentPath = [System.Environment]::GetEnvironmentVariable('Path', [System.EnvironmentVariableTarget]::Machine)

# Agregar %MAVEN_HOME%\bin al PATH
$newPath = "$currentPath;%MAVEN_HOME%\bin"
[System.Environment]::SetEnvironmentVariable('Path', $newPath, [System.EnvironmentVariableTarget]::Machine)
```

## ✅ Paso 5: Verificar Instalación

1. **Cierra TODAS las ventanas de PowerShell/CMD**
2. **Abre una nueva ventana** de PowerShell
3. Ejecuta:

```powershell
# Verificar MAVEN_HOME
echo $env:MAVEN_HOME

# Verificar versión de Maven
mvn -version
```

**Resultado esperado:**
```
Apache Maven 3.9.5
Maven home: C:\tools\apache-maven-3.9.5
Java version: 17.x.x (si Java 17 está configurado)
```

## 🚀 Paso 6: Usar Maven en el Proyecto

Ahora puedes usar Maven directamente en lugar del wrapper:

```powershell
# Navegar al backend
cd backend

# Compilar el proyecto
mvn clean install

# Ejecutar la aplicación
mvn spring-boot:run
```

## ⚠️ Notas Importantes

1. **Aún necesitas Java 17** configurado para que Maven funcione
2. Si `mvn -version` muestra un error de Java, configura `JAVA_HOME` primero
3. Una vez instalado Maven, puedes usar `mvn` directamente sin el wrapper

## 🆘 Si Tienes Problemas

### Error: "mvn no se reconoce"

**Solución:**
1. Verifica que `MAVEN_HOME` esté configurado:
   ```powershell
   echo $env:MAVEN_HOME
   ```
2. Verifica que `%MAVEN_HOME%\bin` esté en el PATH
3. **Cierra y vuelve a abrir PowerShell**

### Error: "JAVA_HOME not found"

**Solución:**
- Necesitas instalar y configurar Java 17 primero
- Consulta: `GUIA_INSTALACION_JAVA17.md`

### Error: "No se puede encontrar el archivo"

**Solución:**
- Verifica que extrajiste Maven correctamente
- Verifica que la ruta en `MAVEN_HOME` es correcta
- Asegúrate de que la carpeta contiene `bin\mvn.cmd`

## 📋 Checklist Rápido

- [ ] Descargué `apache-maven-3.9.5-bin.zip` desde el navegador
- [ ] Extraje Maven a `C:\tools\apache-maven-3.9.5` (o similar)
- [ ] Configuré `MAVEN_HOME` apuntando a la carpeta extraída
- [ ] Agregué `%MAVEN_HOME%\bin` al PATH
- [ ] Cerré y reabrí PowerShell
- [ ] Verifiqué con `mvn -version` (funciona correctamente)

## 🎯 Resumen de Comandos

```powershell
# 1. Verificar MAVEN_HOME
echo $env:MAVEN_HOME

# 2. Verificar Maven
mvn -version

# 3. Usar Maven en el proyecto
cd backend
mvn clean install
mvn spring-boot:run
```

## 📚 Documentación Relacionada

- **Agregar al PATH**: `AGREGAR_MAVEN_AL_PATH.md`
- **Instalar Java 17**: `GUIA_INSTALACION_JAVA17.md`
- **Configurar JAVA_HOME**: `CONFIGURAR_JAVA_HOME_RAPIDO.md`





