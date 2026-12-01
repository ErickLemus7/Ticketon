#!/bin/bash
echo "1. Creando red bridge ticketon-net..."
docker network create ticketon-net 2>/dev/null || echo "La red ya existe."

echo "2. Creando volumen ticketon-data..."
docker volume create ticketon-data 2>/dev/null || echo "El volumen ya existe."

echo "3. Levantando contenedor service-usuarios..."
docker run -d --name service-usuarios --network ticketon-net nginx:alpine

echo "4. Levantando contenedor service-tickets con volumen montado..."
docker run -d --name service-tickets --network ticketon-net -v ticketon-data:/app/data nginx:alpine

echo "5. Verificando contenedores activos:"
docker ps
