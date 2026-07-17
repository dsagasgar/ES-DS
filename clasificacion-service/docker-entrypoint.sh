#!/bin/sh

echo "Esperando base de datos..."

npx prisma migrate deploy

echo "Iniciando clasificacion-service..."

npm start