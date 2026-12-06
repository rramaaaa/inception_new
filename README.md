*This activity has been created as part of the 42 curriculum by rajarada*

# Inception

## About the Project

Inception is a project where I learned how to use Docker and Docker Compose to create and manage different services.

In my project, I have three main services:

- **NGINX:** Used as a web server. It handles HTTPS requests.
- **WordPress:** Used to create and manage the website.
- **MariaDB:** Used to store the WordPress database.

Each service runs in its own Docker container, and each one has its own Dockerfile.

I used Debian as the base image for the services. The containers communicate with each other using a Docker bridge network.

## Project Structure

```text
inception_new/
├── Makefile
├── README.md
├── USER_DOC.md
├── DEV_DOC.md
└── srcs/
    ├── .env
    ├── docker-compose.yml
    └── requirements/
        ├── mariadb/
        ├── nginx/
        └── wordpress/
```

## Services

NGINX : Receives HTTPS requests and sends PHP requests to WordPress
WordPress : Runs the website using PHP-FPM
MariaDB : Stores the website's database

## How to Run the Project

### Requirements

Before running the project, you need:

- Docker
- Docker Compose
- A Linux environment or virtual machine

### Configuration

First, configure the environment variables in `srcs/.env`.

You also need to create the secret files:

```text
secrets/
├── db_password.txt
└── db_root_password.txt
```

The first file contains the database user's password, and the second one contains the MariaDB root password.

### Build and Start

From the project directory, run:

```bash
make
```

This builds the images and starts the containers.

To check the containers:

```bash
make ps
```

To stop the containers:

```bash
make down
```

To rebuild and start everything again:

```bash
make re
```

## Accessing the Website

Open your browser and go to:

```text
https://rajarada.42.fr
```

Make sure the domain points to the IP address of the machine where the project is running.

## Data Storage

I used two Docker named volumes to keep the data:

- `mariadb_vol`: Stores the MariaDB database files.
- `wordpress_vol`: Stores the WordPress files.

The volumes use the local driver with these directories on the host:

```text
/home/rajarada/data/mariadb
/home/rajarada/data/wordpress
```

This means the data stays saved even if I remove or recreate the containers.

## Resources

These are some of the resources I used while working on the project:

- https://mohammadtaheri.medium.com/practical-nginx-a-beginners-step-by-step-project-guide-6f4c7540c06f
- https://docs.docker.com/
- https://docs.docker.com/compose/
- https://www.theodo.com/blog/how-better-management-of-processes-in-docker-can-greatly-improve-a-containers-lifecycle
- https://nginx.org/en/docs/
- https://wordpress.org/documentation/
- https://youtu.be/J17rXQ5XkDE?si=zXDGqG4L9p-0NFlT
- https://mariadb.org/documentation/
- https://youtu.be/W7X6u2BGVRY?si=di5XbufSDSzQQ4Ul
- https://purple-page-995.notion.site/A-simple-Documentation-for-inception-dd60c488201741b09f1ed64157245bdf
- https://youtu.be/67Kfsmy_frM?si=VOzMC1VTebfMcjG8

## Some Things I Learned

### Docker and Virtual Machines

A virtual machine runs a complete operating system, while Docker containers share the host operating system kernel. Containers are lighter and usually start faster.

### Docker Secrets and Environment Variables

Environment variables are useful for normal configuration values. Docker secrets are used for sensitive information like passwords.

### Docker Network and Host Network

With a Docker bridge network, containers can communicate with each other using their service names. Host networking uses the host's network directly.

I used a bridge network to connect my three services.

### Docker Volumes and Bind Mounts

Docker volumes are managed by Docker, while bind mounts connect a specific directory from the host to a directory inside the container.

In my project, I used named volumes with the local driver and bind mount options to store the data in specific directories on the host.

## AI Usage

I used AI tools to help me understand some Docker concepts and solve problems that I faced during the project. I also used them to help me understand errors and improve my documentation. I tested the configurations myself while working on the project.
