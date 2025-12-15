NAME = inception

all: up

up:
	# Create the parent directory first
	@mkdir -p /home/rallali/data
	@mkdir -p /home/rallali/data/mariadb
	@mkdir -p /home/rallali/data/wordpress
	docker compose -f srcs/docker-compose.yml up --build -d

down:
	docker compose -f srcs/docker-compose.yml down

clean:
	docker compose -f srcs/docker-compose.yml down -v --rmi all --remove-orphans

fclean: clean
	docker system prune -af
	docker volume prune -f
	docker network prune -f
	# Nuke the whole data directory so next 'make up' creates it fresh as user
	@sudo rm -rf /home/rallali/data

re: fclean all

.PHONY: all up down clean fclean re