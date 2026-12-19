.PHONY: dev up down build-prod

dev: up

up:
	docker compose up -d --build

down:
	docker compose down

build-prod:
	docker build -f infra/docker/frontend/Dockerfile --target production -t e-commerce-frontend:prod .
	docker build -f infra/docker/php/Dockerfile --target production -t e-commerce-php:prod .
	docker build -f infra/docker/nginx/Dockerfile --target production -t e-commerce-nginx:prod .
