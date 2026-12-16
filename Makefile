COMPOSE = docker compose -f srcs/docker-compose.yml

all:
	sudo mkdir -p /home/rajarada/data/mariadb
	sudo mkdir -p /home/rajarada/data/wordpress

	$(COMPOSE) up -d --build

up:
	$(COMPOSE) up -d

down:
	$(COMPOSE) down

ps:
	$(COMPOSE) ps

clean:
	$(COMPOSE) down -v
	sudo rm -rf /home/rajarada/data/mariadb
	sudo rm -rf /home/rajarada/data/wordpress
	sudo mkdir -p /home/rajarada/data/mariadb
	sudo mkdir -p /home/rajarada/data/wordpress

re:
	$(COMPOSE) down -v
	sudo rm -rf /home/rajarada/data/mariadb
	sudo rm -rf /home/rajarada/data/wordpress
	sudo mkdir -p /home/rajarada/data/mariadb
	sudo mkdir -p /home/rajarada/data/wordpress
	$(COMPOSE) up -d --build

.PHONY: all up down ps clean re
