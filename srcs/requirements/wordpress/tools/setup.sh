#!/bin/bash

set -e

if [ ! -f /var/www/html/wp-config-sample.php ]; then
    cp -a /var/www/wordpress-files/. /var/www/html/
fi

DB_PASSWORD=$(cat /run/secrets/db_password)

echo "Waiting for MariaDB..."

until mariadb \
    -h mariadb \
    -u"${MYSQL_USER}" \
    -p"${DB_PASSWORD}" \
    -e "SELECT 1;" >/dev/null 2>/dev/null

do
    sleep 1
done

echo "MariaDB is ready!"


if [ ! -f wp-config.php ]; then
    cp wp-config-sample.php wp-config.php

    sed -i "s/database_name_here/${MYSQL_DATABASE}/" wp-config.php
    sed -i "s/username_here/${MYSQL_USER}/" wp-config.php
    sed -i "s/password_here/${DB_PASSWORD}/" wp-config.php
    sed -i "s/localhost/mariadb/" wp-config.php

fi

chown -R www-data:www-data /var/www/html

mkdir -p /run/php

exec php-fpm8.2 -F
