.PHONY: setup up down test fresh-db

setup:
	cp -n .env.example .env || true
	docker compose up -d --build
	docker compose exec app composer install
	docker compose exec app php artisan key:generate
	docker compose exec app chmod -R 777 storage bootstrap/cache
	docker compose exec app php artisan migrate --seed

up:
	docker compose up -d

down:
	docker compose down

test:
	docker compose exec app php artisan test

fresh-db:
	docker compose exec app php artisan migrate:fresh --seed