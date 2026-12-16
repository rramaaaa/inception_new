#!/bin/bash

set -e

if [ ! -f /var/www/html/wp-config-sample.php ]; then
    cp -a /var/www/wordpress-files/. /var/www/html/
fi

DB_PASSWORD=$(cat /run/secrets/db_password)
WP_ADMIN_PASSWORD=$(cat /run/secrets/wp_admin_password)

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

if [ ! -f /var/www/html/wp-config.php ]; then
    cp /var/www/html/wp-config-sample.php /var/www/html/wp-config.php

    sed -i "s/database_name_here/${MYSQL_DATABASE}/" /var/www/html/wp-config.php
    sed -i "s/username_here/${MYSQL_USER}/" /var/www/html/wp-config.php
    sed -i "s/password_here/${DB_PASSWORD}/" /var/www/html/wp-config.php
    sed -i "s/localhost/mariadb/" /var/www/html/wp-config.php
fi

cd /var/www/html

if ! wp core is-installed --allow-root; then
    wp core install \
        --url="https://${DOMAIN_NAME}" \
        --title="${WP_TITLE}" \
        --admin_user="${WP_ADMIN_USER}" \
        --admin_password="${WP_ADMIN_PASSWORD}" \
        --admin_email="${WP_ADMIN_EMAIL}" \
        --allow-root
else
    wp user update "${WP_ADMIN_USER}" \
        --user_pass="${WP_ADMIN_PASSWORD}" \
        --allow-root
fi

chown -R www-data:www-data /var/www/html

mkdir -p /run/php

exec php-fpm8.2 -F

