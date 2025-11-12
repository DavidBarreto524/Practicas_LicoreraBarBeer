# Solución: Error con mvnw.cmd en PowerShell

## ❌ Error Común

Si recibes este error en PowerShell:
```
mvnw.cmd : El término 'mvnw.cmd' no se reconoce como nombre de un cmdlet...
```

## ✅ Solución

**PowerShell requiere `.\` antes de ejecutar comandos del directorio actual por seguridad.**

### Comando Correcto en PowerShell:

```powershell
cd backend
.\mvnw.cmd clean install
.\mvnw.cmd spring-boot:run
```

### Diferencia entre PowerShell y CMD:

| Terminal | Comando Correcto |
|----------|------------------|
| **PowerShell** | `.\mvnw.cmd clean install` |
| **CMD** | `mvnw.cmd clean install` |
| **Linux/Mac** | `./mvnw clean install` |

## 🔍 ¿Por qué pasa esto?

PowerShell tiene una política de seguridad que **no ejecuta scripts/comandos del directorio actual** a menos que uses `.\` antes del nombre. Esto previene ejecutar accidentalmente scripts maliciosos.

## 📝 Comandos Comunes

### Compilar el proyecto:
```powershell
cd backend
.\mvnw.cmd clean install
```

### Ejecutar la aplicación:
```powershell
.\mvnw.cmd spring-boot:run
```

### Ejecutar tests:
```powershell
.\mvnw.cmd test
```

### Empaquetar:
```powershell
.\mvnw.cmd package
```

## 💡 Alternativa: Usar CMD

Si prefieres no usar `.\` cada vez, puedes usar **CMD tradicional** en lugar de PowerShell:

1. Presiona `Win + R`
2. Escribe: `cmd` y presiona Enter
3. Navega al directorio:
   ```cmd
   cd "C:\Users\David Barreto\OneDrive - PARKING INTERNATIONAL_SAS\Documentos\Practicas\Proyecto\LICORERA BAR BEER\backend"
   ```
4. Ejecuta:
   ```cmd
   mvnw.cmd clean install
   mvnw.cmd spring-boot:run
   ```

## ✅ Verificación

Para verificar que estás en el directorio correcto:

```powershell
# Ver el directorio actual
pwd

# Ver si el archivo existe
Get-ChildItem mvnw.cmd

# Debe mostrar el archivo mvnw.cmd
```

## 📚 Más Información

- Consulta `backend/INSTRUCCIONES_WINDOWS.md` para más detalles
- Consulta `README.md` para la documentación completa del proyecto

