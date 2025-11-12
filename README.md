# Licorera Bar Beer - Sistema de Inventario y Pedidos

## Descripción del Proyecto

Solución tecnológica integral para automatizar y optimizar los procesos de inventario y pedidos de la empresa Licorera Bar Beer. El sistema permite a los clientes consultar la carta de productos en tiempo real y realizar pedidos desde sus dispositivos móviles.

## Arquitectura Tecnológica

- **Backend**: Java (Spring Boot)
- **Frontend**: React (JavaScript)
- **Automatización/ETL**: Python
- **Base de Datos**: PostgreSQL
- **Infraestructura**: Docker, GitHub Actions (CI/CD)

## Estructura del Proyecto

```
licorera-bar-beer/
├── backend/              # Aplicación Spring Boot
├── frontend/             # Aplicación React
├── scripts-python/       # Scripts de ETL y automatización
├── docker/              # Configuraciones Docker
├── database/            # Scripts SQL y migraciones
└── docs/                # Documentación del proyecto
```

## Módulos del Sistema

1. **Módulo de Inventario**: Gestión en tiempo real de productos y stock
2. **Carta Digital**: Consulta de productos disponibles desde dispositivos móviles
3. **Sistema de Pedidos**: Realización de pedidos en línea conectados al inventario
4. **Panel Administrativo**: Gestión de usuarios y configuración del sistema

## Requisitos Previos

- **Java 17 o superior** ⚠️ (Java 8 no es compatible)
- Node.js 18 o superior
- Python 3.9 o superior
- Docker y Docker Compose
- PostgreSQL 14 o superior

> **Nota:** Si tienes Java 8 instalado, necesitas actualizar a Java 17. Consulta `INICIO_RAPIDO.md` o `docs/CONFIGURACION_JAVA_WINDOWS.md` para instrucciones detalladas.

## 🚀 Inicio Rápido

Para una guía rápida paso a paso, consulta: **[INICIO_RAPIDO.md](INICIO_RAPIDO.md)**

## Instalación y Configuración

### 1. Clonar el repositorio

```bash
git clone <repository-url>
cd licorera-bar-beer
```

### 2. Configurar Base de Datos

```bash
docker-compose up -d postgres
```

### 3. Ejecutar Backend

```bash
cd backend

# En Windows (PowerShell):
.\mvnw.cmd clean install
.\mvnw.cmd spring-boot:run

# En Windows (CMD):
mvnw.cmd clean install
mvnw.cmd spring-boot:run

# En Linux/Mac:
chmod +x mvnw
./mvnw clean install
./mvnw spring-boot:run
```

### 4. Ejecutar Frontend

```bash
cd frontend
npm install
npm start
```

### 5. Ejecutar Scripts Python

```bash
cd scripts-python
pip install -r requirements.txt
python etl_inventario.py
```

## Desarrollo

### Backend (Spring Boot)

El backend está ubicado en la carpeta `backend/` y utiliza Spring Boot para proporcionar APIs REST.

### Frontend (React)

El frontend está ubicado en la carpeta `frontend/` y utiliza React para la interfaz de usuario responsiva.

### Scripts Python

Los scripts de automatización y ETL están en `scripts-python/` para procesamiento de datos y reportes.

## Contribución

1. Crear una rama para la nueva funcionalidad
2. Realizar los cambios necesarios
3. Crear un Pull Request con la descripción de los cambios

## Licencia

Este proyecto es propiedad de Licorera Bar Beer.

## Documentación Adicional

- **[INICIO_RAPIDO.md](INICIO_RAPIDO.md)** - Guía rápida para empezar
- **[docs/CONFIGURACION_JAVA_WINDOWS.md](docs/CONFIGURACION_JAVA_WINDOWS.md)** - Configuración detallada de Java 17 en Windows
- **[docs/INSTALACION.md](docs/INSTALACION.md)** - Guía completa de instalación
- **[docs/ARQUITECTURA.md](docs/ARQUITECTURA.md)** - Arquitectura del sistema
- **[docs/API.md](docs/API.md)** - Documentación de la API REST

## Contacto

Para más información sobre el proyecto, contactar al equipo de desarrollo.

