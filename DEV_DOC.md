# Developer Documentation

## 1. Introduction

This document explains how I organized and configured my Inception project. It also contains some useful commands for building, running, and checking the containers.

## 2. Project Structure

```text
inception_new/
├── Makefile
├── README.md
├── USER_DOC.md
├── DEV_DOC.md
├── secrets/
│   ├── db_password.txt
│   └── db_root_password.txt
└── srcs/
    ├── .env
    ├── docker-compose.yml
    └── requirements/
        ├── mariadb/
        │   ├── Dockerfile
        │   ├── conf/
        │   │   └── mariadb.conf
        │   └── tools/
        │       └── setup.sh
        ├── nginx/
        │   ├── Dockerfile
        │   ├── conf/
        │   │   └── nginx.conf
        │   └── tools/
        │       └── setup.sh
        └── wordpress/
            ├── Dockerfile
            ├── conf/
            │   └── www.conf
            └── tools/
                └── setup.sh
```

Each service has its own folder. Inside each folder, I have a Dockerfile, configuration files, and a setup script.

## 3. Technologies Used

These are the main technologies I used:

- Docker
- Docker Compose
- Debian
- NGINX
- WordPress
- PHP-FPM
- MariaDB
- OpenSSL

## 4. Environment Variables and Secrets

The environment variables are stored in:

```text
srcs/.env
```

Example:

```env
LOGIN=rajarada
DOMAIN_NAME=rajarada.42.fr
MYSQL_DATABASE=wordpress
MYSQL_USER=wp_user
```

I used this file for values that are needed by the services.

For passwords, I used Docker secrets instead of writing them directly in the Compose file.

The secret files are:

```text
secrets/db_password.txt
secrets/db_root_password.txt
```

Inside the containers, they are available under:

```text
/run/secrets/
```

These files should not be pushed to GitHub.

## 5. Docker Compose

The Docker Compose file is located at:

```text
srcs/docker-compose.yml
```

It defines the three services and how they communicate with each other.

### MariaDB

MariaDB is responsible for storing the WordPress database.

- Its image is built using `requirements/mariadb/Dockerfile`.
- It uses the database credentials from Docker secrets.
- Its data is stored in `mariadb_vol`.
- It listens on port `3306` inside the Docker network.

### WordPress

WordPress is the service that runs the website.

- Its image is built using `requirements/wordpress/Dockerfile`.
- It uses PHP-FPM to run PHP files.
- It connects to MariaDB using the hostname `mariadb`.
- Its files are stored in `wordpress_vol`.
- PHP-FPM listens on port `9000` inside the Docker network.

### NGINX

NGINX is the web server that receives requests from the browser.

- Its image is built using `requirements/nginx/Dockerfile`.
- It listens on HTTPS port `443`.
- It uses a certificate generated with OpenSSL.
- It sends PHP requests to WordPress on port `9000`.
- It mounts the WordPress volume as read-only.

## 6. Network

I created a Docker bridge network called `inception`.

All three containers are connected to this network.

They can communicate using their service names:

```text
NGINX     -> wordpress:9000
WordPress -> mariadb:3306
```

I only published port `443` for NGINX:

```yaml
ports:
  - "443:443"
```

The MariaDB and PHP-FPM ports are only used inside the Docker network.

## 7. Volumes

I created two named volumes:

- `mariadb_vol`
- `wordpress_vol`

I used the local volume driver with bind mount options so that the data is stored in specific directories on the host.

```text
/home/rajarada/data/mariadb
/home/rajarada/data/wordpress
```

The WordPress container can read and write to its volume, while NGINX uses the same volume in read-only mode.

This is important because NGINX only needs to read the website files.

## 8. Building and Running

I added some commands to the Makefile to make it easier to manage the project.

Build images and start containers:

```bash
make
```

Start existing containers:

```bash
make up
```

Stop containers:

```bash
make down
```

Check running containers:

```bash
make ps
```

Remove containers, volumes, and the stored host data:

```bash
make clean
```

Rebuild and start everything:

```bash
make re
```

**Note:** The `clean` and `re` commands remove the data directories, so they should only be used when I want to reset the project.

## 9. Useful Commands

Check running containers:

```bash
docker ps
```

Check all containers:

```bash
docker ps -a
```

List images:

```bash
docker images
```

List volumes:

```bash
docker volume ls
```

Inspect a volume:

```bash
docker volume inspect srcs_mariadb_vol
```

List networks:

```bash
docker network ls
```

Inspect the project network:

```bash
docker network inspect srcs_inception
```

Check container logs:

```bash
docker logs -f mariadb
docker logs -f wordpress
docker logs -f nginx
```

Enter a container:

```bash
docker exec -it mariadb bash
docker exec -it wordpress bash
docker exec -it nginx bash
```

## 10. Troubleshooting

### WordPress cannot connect to MariaDB

First, check the MariaDB logs:

```bash
docker logs mariadb
```

Then check that MariaDB is running and that the database user has the correct username, password, and permissions.

### NGINX cannot connect to WordPress

Check the WordPress logs:

```bash
docker logs wordpress
```

Make sure PHP-FPM is running and listening on port `9000`.

You can also test the NGINX configuration:

```bash
docker exec -it nginx nginx -t
```

### Website does not open

Check if the NGINX container is running:

```bash
docker ps
```

Also check that port `443` is published and that the domain points to the correct IP address.

### Inspect a container

To see more information about a container:

```bash
docker inspect nginx
```
