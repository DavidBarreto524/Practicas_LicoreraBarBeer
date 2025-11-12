# Cómo Navegar al Directorio Backend

## 📍 Ubicación Actual

Estás en el directorio raíz del proyecto:
```
C:\Users\David Barreto\OneDrive - PARKING INTERNATIONAL_SAS\Documentos\Practicas\Proyecto\LICORERA BAR BEER
```

## 🚀 Navegar al Directorio Backend

### Método 1: Comando `cd` (Cambiar Directorio)

```powershell
cd backend
```

### Método 2: Ruta Completa

```powershell
cd "C:\Users\David Barreto\OneDrive - PARKING INTERNATIONAL_SAS\Documentos\Practicas\Proyecto\LICORERA BAR BEER\backend"
```

### Método 3: Ruta Relativa con `.\`

```powershell
cd .\backend
```

## ✅ Verificar que Estás en el Directorio Correcto

Después de navegar, verifica tu ubicación:

```powershell
# Ver el directorio actual
pwd

# O también:
Get-Location

# Debe mostrar algo como:
# C:\Users\David Barreto\OneDrive - PARKING INTERNATIONAL_SAS\Documentos\Practicas\Proyecto\LICORERA BAR BEER\backend
```

## 📁 Ver Contenido del Directorio

Para ver qué archivos hay en el directorio backend:

```powershell
# Ver archivos y carpetas
ls

# O también:
Get-ChildItem

# O con más detalles:
dir
```

Deberías ver archivos como:
- `mvnw.cmd`
- `mvnw`
- `pom.xml`
- `src/`
- `Dockerfile`

## 🔙 Volver al Directorio Anterior

Si necesitas volver al directorio raíz del proyecto:

```powershell
cd ..
```

## 📂 Navegar a Otros Directorios del Proyecto

### Frontend:
```powershell
cd ..\frontend
# O desde el raíz:
cd frontend
```

### Scripts Python:
```powershell
cd ..\scripts-python
# O desde el raíz:
cd scripts-python
```

### Volver al Raíz:
```powershell
cd ..
```

## 💡 Comandos Útiles de Navegación

```powershell
# Ver directorio actual
pwd

# Ver contenido del directorio
ls

# Ir a un directorio
cd nombre_directorio

# Volver al directorio anterior
cd ..

# Ir al directorio raíz del proyecto (desde cualquier lugar)
cd "C:\Users\David Barreto\OneDrive - PARKING INTERNATIONAL_SAS\Documentos\Practicas\Proyecto\LICORERA BAR BEER"

# Ir directamente al backend desde cualquier lugar
cd "C:\Users\David Barreto\OneDrive - PARKING INTERNATIONAL_SAS\Documentos\Practicas\Proyecto\LICORERA BAR BEER\backend"
```

## 🎯 Ejemplo Completo: Navegar y Ejecutar

```powershell
# 1. Ver dónde estás
pwd

# 2. Navegar al backend
cd backend

# 3. Verificar que estás en el lugar correcto
pwd

# 4. Ver archivos (debe incluir mvnw.cmd)
ls

# 5. Ejecutar Maven
.\mvnw.cmd clean install
```

## ⚠️ Problemas Comunes

### Error: "No se encuentra la ruta de acceso"

**Solución:** Verifica que el directorio `backend` existe:
```powershell
# Desde el raíz del proyecto, verifica:
ls
# Debe mostrar la carpeta "backend"
```

### Error: "No se puede cambiar al directorio"

**Solución:** Usa comillas si hay espacios en la ruta:
```powershell
cd "C:\Users\David Barreto\OneDrive - PARKING INTERNATIONAL_SAS\Documentos\Practicas\Proyecto\LICORERA BAR BEER\backend"
```

## 📝 Resumen Rápido

```powershell
# Navegar al backend
cd backend

# Verificar ubicación
pwd

# Ver archivos
ls

# Ejecutar Maven
.\mvnw.cmd clean install
```

