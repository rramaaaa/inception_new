# User Documentation

## 1. Introduction

This document explains how to run and use my Inception project.

The project contains three services:

- NGINX
- WordPress
- MariaDB

## 2. Starting the Project

Open the terminal in the project directory and run:

```bash
make
```

This command builds the Docker images and starts the containers in the background.

To check if the containers are running:

```bash
make ps
```

You can also use:

```bash
docker ps
```

## 3. Opening the Website

Open your browser and visit:

```text
https://rajarada.42.fr
```

The website uses HTTPS on port `443`.

You may see a security warning in the browser because I use a self-signed certificate. This is normal for this project.

Make sure that the domain points to the correct IP address of the machine running the containers.

## 4. WordPress Admin Page

To open the WordPress admin page, visit:

```text
https://rajarada.42.fr/wp-admin
```

Log in using the WordPress administrator account that was created during the setup.

The WordPress account is different from the MariaDB database user.

## 5. Stopping the Project

To stop the containers, run:

```bash
make down
```

This stops and removes the containers, but it does not delete the data stored in the host directories.

## 6. Checking the Services

To see the running containers:

```bash
docker ps
```

To check the logs of each service:

```bash
docker logs nginx
docker logs wordpress
docker logs mariadb
```

To keep watching the logs:

```bash
docker logs -f nginx
```

You can replace `nginx` with `wordpress` or `mariadb`.

## 7. Starting Again

If the containers are already created, you can start them using:

```bash
make up
```

To rebuild the images and start the project again:

```bash
make re
```

**Important:** Be careful when using `make clean` or `make re`. In my Makefile, these commands delete the MariaDB and WordPress data directories. This means the saved database and website data will be lost.

## 8. Where Is the Data Stored?

The project stores its data in these directories:

```text
/home/rajarada/data/mariadb
/home/rajarada/data/wordpress
```

The MariaDB directory contains the database files, and the WordPress directory contains the website files.

This allows the data to stay saved even after removing the containers.
