#!/bin/bash
# Desplegament de l'aplicació web LAMP

# Carrega variables
source "$(dirname "$0")/.env"

echo "Copiant fitxers de l'aplicació..."
sudo cp -r $APP_PATH/* /var/www/html/practica-lamp/src/

echo "Importa la base de dades..."
sudo mysql -u $DB_USER -p$DB_PASSWORD $DB_NAME < /var/www/html/practica-lamp/db/database.sql

echo "Reiniciant Apache..."
sudo systemctl restart apache2

echo "Desplegament complet!"

