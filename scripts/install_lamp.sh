#!/bin/bash
# Instal·lació de LAMP stack

# Carrega variables
source "$(dirname "$0")/.env"

echo "Actualitzant repositoris..."
sudo apt update -y

echo "Instal·lant Apache, PHP i MariaDB..."
sudo apt install -y apache2 php libapache2-mod-php mariadb-server php-mysql

echo "Activant Apache..."
sudo systemctl enable apache2
sudo systemctl start apache2

echo "Activant MariaDB..."
sudo systemctl enable mariadb
sudo systemctl start mariadb

echo "LAMP instal·lat correctament."

