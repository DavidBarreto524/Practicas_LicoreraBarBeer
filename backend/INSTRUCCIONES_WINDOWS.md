# Instrucciones para Windows - Backend

## Comandos en Windows PowerShell o CMD

### Compilar el proyecto
```powershell
# En PowerShell (usa .\ antes del comando):
.\mvnw.cmd clean install

# En CMD (puedes usar sin .\):
mvnw.cmd clean install
```

### Ejecutar la aplicación
```powershell
# En PowerShell:
.\mvnw.cmd spring-boot:run

# En CMD:
mvnw.cmd spring-boot:run
```

### Ejecutar tests
```powershell
# En PowerShell:
.\mvnw.cmd test

# En CMD:
mvnw.cmd test
```

### Empaquetar la aplicación
```powershell
# En PowerShell:
.\mvnw.cmd package

# En CMD:
mvnw.cmd package
```

## Notas Importantes

1. **En PowerShell usar `.\mvnw.cmd`**: En PowerShell, debes usar `.\mvnw.cmd` (con `.\` al inicio) porque PowerShell no ejecuta comandos del directorio actual por defecto.
2. **En CMD usar `mvnw.cmd`**: En CMD tradicional puedes usar solo `mvnw.cmd` sin el `.\`
3. **Linux/Mac usar `./mvnw`**: En Linux/Mac se usa `./mvnw` (sin `.cmd`)

2. **Si no tienes Maven instalado**: El Maven Wrapper (`mvnw.cmd`) descargará Maven automáticamente la primera vez que lo ejecutes.

3. **Verificar Java**: Asegúrate de tener Java 17 o superior instalado:
   ```powershell
   java -version
   ```

4. **Variables de entorno**: Si tienes problemas, verifica que `JAVA_HOME` esté configurado correctamente.

## Solución de Problemas

### Error: "mvnw.cmd no se reconoce"
- Asegúrate de estar en el directorio `backend`
- Verifica que el archivo `mvnw.cmd` existe en el directorio actual

### Error: "JAVA_HOME no está definido"
- Configura la variable de entorno `JAVA_HOME` apuntando a tu instalación de Java
- Ejemplo: `JAVA_HOME=C:\Program Files\Java\jdk-17`

### Error de permisos
- Ejecuta PowerShell o CMD como administrador si es necesario
- Verifica que tengas permisos de lectura/escritura en el directorio del proyecto

