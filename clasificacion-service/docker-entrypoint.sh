#!/bin/sh

echo "Esperando base de datos..."

until npx prisma db pull > /dev/null 2>&1
do
    echo "Base de datos no lista..."
    sleep 3
done

echo "Iniciando clasificacion-service..."

npm start