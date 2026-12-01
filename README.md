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
   ```
3. Verificar contenedores en ejecución:
   ```bash
   docker ps
   ```
4. Probar persistencia en `service-tickets`:
   ```bash
   docker exec -it service-tickets sh -c "echo 'Ticket #001 registrado' > /app/data/test.txt"
   docker exec -it service-tickets cat /app/data/test.txt
   ```
