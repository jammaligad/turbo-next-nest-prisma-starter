SHELL := /bin/sh

.PHONY: dev-up dev-down dev-logs dev-reset dev-init dev-migrate dev-db-generate psql api-sh web-sh prod-up prod-down

dev-up:
	docker compose up --build -d

dev-down:
	docker compose down

dev-logs:
	docker compose logs -f

dev-reset:
	docker compose down -v --remove-orphans

dev-init:
	docker compose up --build -d

dev-migrate:
	docker compose run --rm api npm run db:migrate

dev-db-generate:
	docker compose run --rm api npm run db:generate

psql:
	docker compose exec postgres psql -U app -d app_db

api-sh:
	docker compose exec api sh

web-sh:
	docker compose exec web sh

prod-up:
	docker compose -f docker-compose.prod.yml --env-file .env.docker up --build -d

prod-down:
	docker compose -f docker-compose.prod.yml --env-file .env.docker down
