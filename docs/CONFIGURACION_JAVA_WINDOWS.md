# Configuración de Java en Windows - Licorera Bar Beer

## Problema Común

Si recibes el error:
```
Error: JAVA_HOME not found in your environment.
Please set the JAVA_HOME variable in your environment to match the
location of your Java installation.
```

Significa que necesitas configurar la variable de entorno `JAVA_HOME` en Windows.

## Requisito del Proyecto

Este proyecto requiere **Java 17 o superior**. Si tienes Java 8 o anterior, necesitas actualizar.

## Verificar Versión de Java Actual

```powershell
java -version
```

Si muestra una versión anterior a 17 (por ejemplo, 1.8.x), necesitas instalar Java 17.

## Instalar Java 17

### Opción 1: Descargar desde Oracle
1. Visita: https://www.oracle.com/java/technologies/javase/jdk17-archive-downloads.html
2. Descarga el instalador para Windows (x64)
3. Ejecuta el instalador y sigue las instrucciones
4. Anota la ruta de instalación (generalmente: `C:\Program Files\Java\jdk-17`)

### Opción 2: Usar OpenJDK (Recomendado - Gratis)
1. Visita: https://adoptium.net/
2. Descarga OpenJDK 17 para Windows
3. Ejecuta el instalador
4. Anota la ruta de instalación

### Opción 3: Usar Chocolatey (Si lo tienes instalado)
```powershell
choco install openjdk17
```

## Configurar JAVA_HOME en Windows

### Método 1: Desde PowerShell (Temporal - Solo para la sesión actual)

```powershell
# Reemplaza la ruta con tu instalación real de Java 17
$env:JAVA_HOME = "C:\Program Files\Java\jdk-17"
$env:PATH = "$env:JAVA_HOME\bin;$env:PATH"
```

### Método 2: Configuración Permanente (Recomendado)

#### Paso 1: Encontrar la Ruta de Java 17

```powershell
# Buscar instalaciones de Java
Get-ChildItem "C:\Program Files\Java" | Select-Object Name
Get-ChildItem "C:\Program Files\Eclipse Adoptium" | Select-Object Name
```

#### Paso 2: Configurar JAVA_HOME Permanente

**Opción A: Desde la Interfaz Gráfica**
1. Presiona `Win + R` y escribe `sysdm.cpl`, presiona Enter
2. Ve a la pestaña "Opciones avanzadas"
3. Haz clic en "Variables de entorno"
4. En "Variables del sistema", haz clic en "Nueva"
5. Nombre de variable: `JAVA_HOME`
6. Valor de variable: La ruta a tu instalación de Java 17 (ej: `C:\Program Files\Java\jdk-17`)
7. Haz clic en "Aceptar"
8. Busca la variable `Path` en "Variables del sistema"
9. Selecciónala y haz clic en "Editar"
10. Haz clic en "Nuevo" y agrega: `%JAVA_HOME%\bin`
11. Haz clic en "Aceptar" en todas las ventanas
12. **Cierra y vuelve a abrir PowerShell/CMD** para que los cambios surtan efecto

**Opción B: Desde PowerShell (Como Administrador)**

```powershell
# Ejecutar PowerShell como Administrador
# Reemplaza la ruta con tu instalación real
[System.Environment]::SetEnvironmentVariable('JAVA_HOME', 'C:\Program Files\Java\jdk-17', [System.EnvironmentVariableTarget]::Machine)

# Agregar al PATH
$currentPath = [System.Environment]::GetEnvironmentVariable('Path', [System.EnvironmentVariableTarget]::Machine)
$newPath = "$currentPath;%JAVA_HOME%\bin"
[System.Environment]::SetEnvironmentVariable('Path', $newPath, [System.EnvironmentVariableTarget]::Machine)
```

**Nota:** Después de ejecutar estos comandos, cierra y vuelve a abrir PowerShell.

## Verificar la Configuración

Abre una **nueva** ventana de PowerShell y ejecuta:

```powershell
# Verificar JAVA_HOME
echo $env:JAVA_HOME

# Verificar versión de Java
java -version

# Verificar compilador
javac -version
```

Deberías ver:
- `JAVA_HOME` apuntando a tu instalación de Java 17
- `java -version` mostrando versión 17 o superior
- `javac -version` mostrando versión 17 o superior

## Solución de Problemas

### Java 17 no se reconoce después de instalarlo

1. Verifica que Java 17 esté instalado:
   ```powershell
   Get-ChildItem "C:\Program Files\Java" | Select-Object Name
   ```

2. Asegúrate de que `JAVA_HOME` apunte a Java 17, no a Java 8:
   ```powershell
   echo $env:JAVA_HOME
   ```

3. Si `JAVA_HOME` apunta a Java 8, actualízalo a Java 17 usando los métodos anteriores.

### Múltiples Versiones de Java

Si tienes múltiples versiones de Java instaladas:

1. Configura `JAVA_HOME` para apuntar a Java 17
2. Asegúrate de que `%JAVA_HOME%\bin` esté **antes** de otras rutas de Java en el `PATH`
3. Verifica el orden en Variables de Entorno → Path

### El comando java sigue mostrando Java 8

1. Verifica qué Java se está usando:
   ```powershell
   where.exe java
   ```

2. Si muestra una ruta a Java 8, verifica el orden en el PATH
3. Asegúrate de que `%JAVA_HOME%\bin` esté al principio del PATH

## Después de Configurar Java 17

Una vez configurado correctamente, puedes compilar y ejecutar el proyecto:

```powershell
cd backend
mvnw.cmd clean install
mvnw.cmd spring-boot:run
```

## Referencias

- [Oracle Java Downloads](https://www.oracle.com/java/technologies/downloads/)
- [Eclipse Adoptium (OpenJDK)](https://adoptium.net/)
- [Spring Boot Java Version Requirements](https://spring.io/projects/spring-boot)

