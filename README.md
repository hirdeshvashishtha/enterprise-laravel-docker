# Enterprise Laravel Docker

A local development template for Laravel using PHP 8.3 FPM, Nginx, MySQL 8.4 and Redis. The Laravel application is generated locally in `app/`.

## Requirements

- Docker with Compose v2
- Internet access to pull images and Composer packages

## Setup

Copy the example environment file and replace both passwords with different local values.

```powershell
Copy-Item .env.example .env
docker compose build app
docker compose run --rm --no-deps app composer create-project laravel/laravel . "^12.0"
docker compose run --rm --no-deps app composer require predis/predis
docker compose up -d
docker compose exec app php artisan migrate
```

The project generator creates `app/.env` and an application key. If the key is missing, run `docker compose exec app php artisan key:generate`. The Compose environment supplies database and Redis connection settings. On Linux, adjust ownership of generated files for your local user as needed.

Open http://localhost:8080 or the port set in `APP_PORT`.

## Verify

```powershell
docker compose config --quiet
docker compose ps
docker compose exec app php artisan about
docker compose exec app php artisan test
docker compose logs --tail 50
```

Visit `/up` to check the Laravel health endpoint. Check that migrations complete and the database is healthy. To stop services while keeping data, run `docker compose stop`.

## Configuration and scope

This template is intended for local development. It binds the generated application into the containers and keeps database data in named volumes. The generated `app/` directory and `.env` are ignored by Git. Keep real credentials out of version control.

Production deployments need a separately reviewed image build, TLS, secret management, backups, resource limits and monitoring. Do not expose the development services publicly.

## CI

The workflow validates Compose and builds the PHP image. A full application smoke test requires generating the Laravel application and starting the services using the steps above.
