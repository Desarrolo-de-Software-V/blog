#!/bin/bash
set -e

echo "Instalando dependencias..."
pip install -r requirements.txt

echo "Recolectando archivos estáticos..."
cd blog
python manage.py collectstatic --noinput

echo "Ejecutando migraciones..."
python manage.py migrate

echo "Build completado exitosamente!"
