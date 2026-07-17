#!/bin/sh

echo "Esperando base de datos..."

npx prisma migrate deploy

echo "Iniciando equipos-service..."

npm start