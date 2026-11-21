#!/bin/bash

set -e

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


if [! -f wp-config.php]; then
    cp wp-config-sample.php wp-config.php

    sed -i "s/database_name_here/${MYSQL_DATABASE}/" wp-config.php
    sed -i "s/username_here/${MYSQL_USER}/" wp-congig.php
    sed -i "s/password_here/${DB_PASSWORD}/" wp-config.php
    sed -i "s/localhost/mariadb/" wp-config.php

fi

chown -R www-data:www-data /var/www/html

mkdir -p /run/php

exec php-fpm.4 -F
