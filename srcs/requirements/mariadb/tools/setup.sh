#!/bin/bash

set -e

DB_PASSWORD=$(cat /run/secrets/db_password)
DB_ROOT_PASSWORD=$(cat /run/secrets/db_root_password)

if [ ! -d "/var/lib/mysql/mysql" ]; then
    mariadb-install-db --user=mysql --datadir=/var/lib/mysql

    mysqld_safe --datadir=/var/lib/mysql & pid=$!

    echo "Waiting for MariaDB.."

    ready=false
    for count in {1..30}; do
        if mariadb-admin ping --silent; then
            ready=true
            echo "MariaDB is ready!"
            break
        fi
        sleep 1
    done

    if [ "$ready" = false ]; then
        echo "MariaDB failed to start"
        exit 1
    fi

    mariadb -u root <<EOF
ALTER USER 'root'@'localhost' IDENTIFIED BY '${DB_ROOT_PASSWORD}';

CREATE DATABASE IF NOT EXISTS ${MYSQL_DATABASE};

CREATE USER IF NOT EXISTS '${MYSQL_USER}'@'%' IDENTIFIED BY '${DB_PASSWORD}';

GRANT ALL PRIVILEGES ON ${MYSQL_DATABASE}.* TO '${MYSQL_USER}'@'%';

FLUSH PRIVILEGES;
EOF

    mariadb-admin -u root -p"${DB_ROOT_PASSWORD}" shutdown

    wait $pid || true
fi

exec mysqld_safe --datadir=/var/lib/mysql
