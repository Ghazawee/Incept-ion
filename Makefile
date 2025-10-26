NAME = inception

all: up

up:
	@printf "Launching ${NAME}...\n"
	@bash ./srcs/requirements/wordpress/tools/make_dir.sh
	@docker-compose -f ./srcs/docker-compose.yml --env-file srcs/.env up -d
build:
	@printf "Building ${NAME}...\n"
	@bash srcs/requirements/wordpress/tools/make_dir.sh
	@docker-compose -f ./srcs/docker-compose.yml  --env-file srcs/.env up -d --build
down:
	@printf "Stopping ${NAME}...\n"
	@docker-compose -f ./srcs/docker-compose.yml  --env-file srcs/.env down
re: down
	@printf "Rebuilding ${NAME}...\n"
	@docker-compose -f ./srcs/docker-compose.yml  --env-file srcs/.env up -d --build
clean: down
	@printf "Cleaning ${NAME}...\n"
	@docker system prune -a
	@sudo rm -rf ~/data/wordpress/*
	@sudo rm -rf ~/data/mariadb/*
fclean: down
	@printf "Force cleaning all\n"
	@docker stop $$(docker ps -qa) 2>/dev/null || true
	@docker rm $$(docker ps -qa) 2>/dev/null || true
	@docker system prune --all --force --volumes
	@docker network prune --force
	@docker volume prune --force
	@docker volume rm $$(docker volume ls -q) 2> /dev/null || true
	@sudo rm -rf ~/data/

.PHONY : all build down re clean fclean