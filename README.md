# practica-lamp

>CIFP Pau Casesnoves - Curs 2025-26  
>Mòdul: DAW - Desplegament d'Aplicacions Web  
>Cicle: CFGS Desenvolupament d'Aplicacions Web

Aquesta pràctica consisteix en un sistema **molt bàsic** per afegir, editar, eliminar y veure registres d'una base de dades, fent ús de [PHP][1] y [MySQL][2].

# Pràctica LAMP

## 1. Descripció

Aquesta pràctica consisteix en la instal·lació i desplegament d'una aplicació web senzilla sobre una pila LAMP (Linux, Apache, MySQL/MariaDB, PHP).

L'aplicació permet gestionar usuaris amb les següents funcionalitats:
- Visualitzar usuaris
- Afegir nous usuaris
- Editar usuaris existents
- Eliminar usuaris

## 2. Estructura del projecte

```text
practica-lamp/
├── README.md
├── conf/
│   └── 000-default.conf          # Configuració Apache si la vas modificar
├── db/
│   └── database.sql               # Base de dades exportada
├── scripts/
│   ├── .env                       # Variables de configuració
│   ├── install_lamp.sh            # Automatització instal·lació LAMP
│   └── deploy.sh                  # Automatització desplegament aplicació
└── src/
    ├── add.html
    ├── add.php
    ├── config.php
    ├── delete.php
    ├── edit.php
    └── index.php

3. Passos d'instal·lació i desplegament
3.1 Preparació del servidor

Accedir al servidor via SSH.

Crear les carpetes del projecte:

sudo mkdir -p /var/www/html/practica-lamp/{conf,db,scripts,src}
Assignar permisos i propietari adequats:

sudo chown -R www-data:www-data /var/www/html/practica-lamp
sudo chmod -R 755 /var/www/html/practica-lamp

3.2 Base de dades

Crear l'usuari de base de dades:

CREATE USER 'lampuser'@'localhost' IDENTIFIED BY 'LampPass123!';
GRANT ALL PRIVILEGES ON lampdb.* TO 'lampuser'@'localhost';
FLUSH PRIVILEGES;


Crear la base de dades i importar el SQL:

sudo mariadb -u lampuser -p lampdb < /var/www/html/practica-lamp/db/database.sql


⚠️ Errors trobats:

ERROR 1044 (42000): l’usuari no tenia permisos suficients → solucionat assegurant que el GRANT s’havia executat correctament.

ERROR 1050 (42S01): la taula ja existia → solucionat eliminant-la o ignorant si ja estava creada.

3.3 Configuració Apache

Crear o modificar /etc/apache2/sites-available/practica-lamp.conf.

Deshabilitar el default site i habilitar el teu:

sudo a2dissite 000-default.conf
sudo a2ensite practica-lamp.conf
sudo systemctl reload apache2


⚠️ Error trobat: 404 Not Found → solucionat assegurant que els fitxers estaven a /var/www/html/practica-lamp/src/ i que Apache apuntava a la carpeta correcta.

3.4 Configuració de l'aplicació

Editar /var/www/html/practica-lamp/src/config.php amb les credencials correctes:

define('DB_HOST', 'localhost');
define('DB_USER', 'lampuser');
define('DB_PASSWORD', 'LampPass123!');
define('DB_NAME', 'lampdb');


Comprovar que es poden veure els usuaris a http://IP_DEL_SERVIDOR/practica-lamp/src/.

4. Scripts de Bash
4.1 .env

Conté totes les variables de configuració utilitzades pels scripts:

DB_USER=lampuser
DB_PASS=LampPass123!
DB_NAME=lampdb
APACHE_ROOT=/var/www/html/practica-lamp

4.2 install_lamp.sh

Automatitza la instal·lació de la pila LAMP:

Instal·la Apache, MariaDB, PHP.

Configura serveis per arrencar automàticament.

Instal·la mòduls PHP necessaris.

4.3 deploy.sh

Automatitza el desplegament de l'aplicació:

Copia fitxers de src/ a la ruta del servidor.

Importa la base de dades.

Reinicia Apache.

Assigna permisos correctes (www-data).

⚠️ Errors trobats:

cp: 'fitxer' and 'fitxer' are the same file → passa quan ja s’havien copiat els fitxers. Es pot ignorar o afegir -u per copiar només si és més nou.

mysql: Deprecated program name → només avis, MariaDB funciona igual.

Problemes de permisos amb carpetes i fitxers → solucionat amb chown i chmod.

5. Comprovar que funciona

Accedir a http://52.54.117.39/practica-lamp/src/.

Hauries de veure la llista d’usuaris i poder afegir, editar o eliminar.

Comprovar la base de dades:

sudo mariadb -u lampuser -p lampdb
SELECT * FROM users;


Fi del document tècnic

## Crèdits

El codi emprat a aquesta pràctica està basat en el repositori [crud-php-simple][3] de [@chapagain][4].

[1]: http://www.php.net
[2]: https://www.mysql.com
[3]: https://github.com/chapagain/crud-php-simple
[4]: https://github.com/chapagain
