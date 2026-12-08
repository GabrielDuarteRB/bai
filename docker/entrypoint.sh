#!/bin/sh

set -e

if [ "${DB_CONNECTION:-}" = "sqlite" ] && [ -n "$DB_DATABASE" ]; then
  mkdir -p "$(dirname "$DB_DATABASE")"
  touch "$DB_DATABASE"
fi

[ -n "$APP_KEY" ] || export APP_KEY=$(php artisan key:generate --show)

php artisan config:cache
php artisan route:cache
php artisan view:cache

if [ "${RUN_MIGRATIONS:-false}" = "true" ]; then
  php artisan migrate --force
fi

exec "$@"
