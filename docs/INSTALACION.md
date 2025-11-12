# Guía de Instalación - Licorera Bar Beer

## Requisitos Previos

### Software Necesario
- **Java 17** o superior
- **Node.js 18** o superior
- **Python 3.9** o superior
- **Docker** y **Docker Compose**
- **PostgreSQL 14** (opcional si se usa Docker)
- **Maven 3.8** o superior (incluido en el proyecto)
- **Git**

### Verificar Instalaciones

```bash
# Verificar Java
java -version

# Verificar Node.js
node -v
npm -v

# Verificar Python
python --version

# Verificar Docker
docker --version
docker-compose --version
```

## Instalación Paso a Paso

### 1. Clonar el Repositorio

```bash
git clone <repository-url>
cd licorera-bar-beer
```

### 2. Configurar Base de Datos con Docker

```bash
# Iniciar solo PostgreSQL
docker-compose up -d postgres

# Verificar que está corriendo
docker ps
```

### 3. Configurar Backend

```bash
cd backend

# El proyecto incluye Maven Wrapper, no es necesario instalar Maven
# En Windows:
mvnw.cmd clean install

# En Linux/Mac:
chmod +x mvnw
./mvnw clean install
```

### 4. Configurar Frontend

```bash
cd frontend

# Instalar dependencias
npm install

# O si prefieres usar yarn
yarn install
```

### 5. Configurar Scripts Python

```bash
cd scripts-python

# Crear entorno virtual (recomendado)
python -m venv venv

# Activar entorno virtual
# Windows:
venv\Scripts\activate
# Linux/Mac:
source venv/bin/activate

# Instalar dependencias
pip install -r requirements.txt

# Configurar variables de entorno
cp .env.example .env
# Editar .env con tus credenciales
```

## Ejecución del Sistema

### Opción 1: Ejecutar con Docker Compose (Recomendado)

```bash
# Desde la raíz del proyecto
docker-compose up -d

# Ver logs
docker-compose logs -f

# Detener servicios
docker-compose down
```

### Opción 2: Ejecutar Manualmente

#### Terminal 1: Base de Datos
```bash
docker-compose up -d postgres
```

#### Terminal 2: Backend
```bash
cd backend
# Windows PowerShell:
.\mvnw.cmd spring-boot:run
# Windows CMD:
mvnw.cmd spring-boot:run
# Linux/Mac:
./mvnw spring-boot:run
```

#### Terminal 3: Frontend
```bash
cd frontend
npm start
```

#### Terminal 4: Scripts Python (Opcional)
```bash
cd scripts-python
python etl_inventario.py
```

## Acceso al Sistema

- **Frontend**: http://localhost:3000
- **Backend API**: http://localhost:8080/api
- **Base de Datos**: localhost:5432
  - Usuario: `licorera_user`
  - Contraseña: `licorera_pass`
  - Base de datos: `licorera_db`

## Verificación de Instalación

### Verificar Backend
```bash
curl http://localhost:8080/api/productos
```

### Verificar Frontend
Abrir navegador en http://localhost:3000

### Verificar Base de Datos
```bash
docker exec -it licorera-postgres psql -U licorera_user -d licorera_db
```

## Solución de Problemas

### Error de Puerto en Uso
Si el puerto 8080 o 3000 está en uso:
- Backend: Cambiar `server.port` en `backend/src/main/resources/application.properties`
- Frontend: Cambiar en `frontend/package.json` o usar variable de entorno `PORT`

### Error de Conexión a Base de Datos
- Verificar que PostgreSQL esté corriendo: `docker ps`
- Verificar credenciales en `application.properties`
- Verificar que la base de datos esté inicializada

### Error en Frontend
- Limpiar cache: `npm cache clean --force`
- Eliminar node_modules y reinstalar: `rm -rf node_modules && npm install`

### Error en Backend
- Limpiar proyecto Maven: 
  - Windows PowerShell: `.\mvnw.cmd clean`
  - Windows CMD: `mvnw.cmd clean`
  - Linux/Mac: `./mvnw clean`
- Verificar versión de Java: `java -version` (debe ser 17+)
- **Error JAVA_HOME**: Si recibes "JAVA_HOME not found", consulta la guía detallada en `docs/CONFIGURACION_JAVA_WINDOWS.md`
- **Java 8 o anterior**: El proyecto requiere Java 17. Si tienes Java 8, necesitas actualizar a Java 17
- Si Maven Wrapper no funciona, instalar Maven manualmente o usar `mvn` directamente

## Documentación Adicional

- **Configuración de Java en Windows**: Ver `docs/CONFIGURACION_JAVA_WINDOWS.md` para guía detallada sobre cómo instalar y configurar Java 17
- **Arquitectura del Sistema**: Ver `docs/ARQUITECTURA.md`
- **Documentación de API**: Ver `docs/API.md`

## Próximos Pasos

1. **Si tienes problemas con Java**: Consulta `docs/CONFIGURACION_JAVA_WINDOWS.md`
2. Ejecutar scripts de inicialización de datos
3. Configurar usuarios administradores
4. Personalizar configuración según necesidades
5. Revisar documentación de API en `/docs`

