COMPOSE = docker compose -f srcs/docker-compose.yml

all:
	$(COMPOSE) up -d --build

up:
	$(COMPOSE) up -d

down:
	$(COMPOSE) down

ps:
	$(COMPOSE) ps

clean:
	$(COMPOSE) down -v

re:
	$(COMPOSE) down -v
	$(COMPOSE) up -d --build

.PHONY: all up down ps clean re
