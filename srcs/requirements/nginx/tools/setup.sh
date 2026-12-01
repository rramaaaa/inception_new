#!/bin/bash

set -e

mkdir -p /etc/nginx/ssl

openssl req -x509 -nodes -newkey rsa:2048 \
    -keyout /etc/nginx/ssl/server.key \
    -out /etc/nginx/ssl/server.crt \
    -days 365 \
    -subj "/C=JO/ST=Irbid/L=Irbid/O=42/OU=Student/CN=${DOMAIN_NAME}"

sed -i "s/\${DOMAIN_NAME}/${DOMAIN_NAME}/g" /etc/nginx/nginx.conf

mkdir -p /var/www/html

exec nginx -g "daemon off;"
