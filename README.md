# Sistema de Gestión de Tickets de Soporte Técnico "Ticketon"

## Descripción
Sistema basado en arquitectura de servicios contenerizados para centralizar el registro, asignación y seguimiento de solicitudes de soporte técnico (Roles: Usuario, Técnico de soporte y Administrador).

## Requisitos Previos
- Sistema Operativo Linux (Ubuntu)
- Docker Engine instalado y en ejecución

## Arquitectura del Entorno (Hito 2)
- **Red Docker:** `ticketon-net` (Driver `bridge`, subred `172.20.0.0/16`).
- **Contenedor 1 (`service-usuarios`):** Servicio de gestión de usuarios basado en `nginx:alpine` (stateless).
- **Contenedor 2 (`service-tickets`):** Servicio de gestión de tickets basado en `nginx:alpine` con persistencia montada en `/app/data`.
- **Volumen:** `ticketon-data` (Driver `local`).

## Pasos para Reproducir el Proyecto
1. Clonar el repositorio o descomprimir el archivo de entrega.
2. Ingresar a la carpeta raíz y ejecutar el script de despliegue:
   ```bash
   ./scripts/desplegar.sh

exit
so
docker ps
cat << 'EOF' > README.md
# Sistema de Gestión de Tickets de Soporte Técnico "Ticketon"

## Descripción
Sistema basado en arquitectura de servicios contenerizados para centralizar el registro, asignación y seguimiento de solicitudes de soporte técnico (Roles: Usuario, Técnico de soporte y Administrador).

## Requisitos Previos
- Sistema Operativo Linux (Ubuntu)
- Docker Engine instalado y en ejecución

## Arquitectura del Entorno (Hito 2)
- **Red Docker:** `ticketon-net` (Driver `bridge`, subred `172.20.0.0/16`).
- **Contenedor 1 (`service-usuarios`):** Servicio de gestión de usuarios basado en `nginx:alpine` (stateless).
- **Contenedor 2 (`service-tickets`):** Servicio de gestión de tickets basado en `nginx:alpine` con persistencia montada en `/app/data`.
- **Volumen:** `ticketon-data` (Driver `local`).

## Pasos para Reproducir el Proyecto
1. Clonar el repositorio o descomprimir el archivo de entrega.
2. Ingresar a la carpeta raíz y ejecutar el script de despliegue:
   ```bash
   ./scripts/desplegar.sh

exit
so
docker ps

cat << 'EOF' > README.md
# Sistema de Gestión de Tickets de Soporte Técnico "Ticketon"

## Descripción
Sistema basado en arquitectura de servicios contenerizados para centralizar el registro, asignación y seguimiento de solicitudes de soporte técnico (Roles: Usuario, Técnico de soporte y Administrador).

## Requisitos Previos
- Sistema Operativo Linux (Ubuntu)
- Docker Engine instalado y en ejecución

## Arquitectura del Entorno (Hito 2)
- **Red Docker:** `ticketon-net` (Driver `bridge`, subred `172.20.0.0/16`).
- **Contenedor 1 (`service-usuarios`):** Servicio de gestión de usuarios basado en `nginx:alpine` (stateless).
- **Contenedor 2 (`service-tickets`):** Servicio de gestión de tickets basado en `nginx:alpine` con persistencia montada en `/app/data`.
- **Volumen:** `ticketon-data` (Driver `local`).

## Pasos para Reproducir el Proyecto
1. Clonar el repositorio o descomprimir el archivo de entrega.
2. Ingresar a la carpeta raíz y ejecutar el script de despliegue:
   ```bash
   ./scripts/desplegar.sh

exit
so
docker ps
cat << 'EOF' > README.md
# Sistema de Gestión de Tickets de Soporte Técnico "Ticketon"

## Descripción
Sistema basado en arquitectura de servicios contenerizados para centralizar el registro, asignación y seguimiento de solicitudes de soporte técnico (Roles: Usuario, Técnico de soporte y Administrador).

## Requisitos Previos
- Sistema Operativo Linux (Ubuntu)
- Docker Engine instalado y en ejecución

## Arquitectura del Entorno (Hito 2)
- **Red Docker:** `ticketon-net` (Driver `bridge`, subred `172.20.0.0/16`).
- **Contenedor 1 (`service-usuarios`):** Servicio de gestión de usuarios basado en `nginx:alpine` (stateless).
- **Contenedor 2 (`service-tickets`):** Servicio de gestión de tickets basado en `nginx:alpine` con persistencia montada en `/app/data`.
- **Volumen:** `ticketon-data` (Driver `local`).

## Pasos para Reproducir el Proyecto
1. Clonar el repositorio o descomprimir el archivo de entrega.
2. Ingresar a la carpeta raíz y ejecutar el script de despliegue:
   ```bash
   ./scripts/desplegar.sh

exit
so
docker ps




π
cat << 'EOF' > .env.example
# Configuración de Red Docker
DOCKER_NETWORK=ticketon-net
DOCKER_SUBNET=172.20.0.0/16

# Servicios Base
USUARIOS_CONTAINER=service-usuarios
TICKETS_CONTAINER=service-tickets
BASE_IMAGE=nginx:alpine

# Persistencia
VOLUME_NAME=ticketon-data
CONTAINER_MOUNT_PATH=/app/data

# Variables de ejemplo para futuras fases (NO colocar claves reales)
APP_ENV=development
DB_USER=usuario_ejemplo
DB_PASSWORD=cambiar_clave_aqui
