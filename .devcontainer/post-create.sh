#!/usr/bin/env bash
set -euo pipefail

root_dir="$(cd "$(dirname "$0")/.." && pwd)"
cd "$root_dir"

set_env() {
  local key="$1"
  local value="$2"
  local file="$3"

  if grep -q "^${key}=" "$file"; then
    sed -i "s|^${key}=.*|${key}=${value}|" "$file"
  elif grep -q "^# ${key}=" "$file"; then
    sed -i "s|^# ${key}=.*|${key}=${value}|" "$file"
  else
    printf '%s=%s\n' "$key" "$value" >> "$file"
  fi
}

if [ ! -f infra/docker/db/.env ]; then
  cp infra/docker/db/env.example infra/docker/db/.env
fi

created_backend_env=0
if [ ! -f backend/.env ]; then
  cp backend/.env.example backend/.env
  created_backend_env=1
fi

if [ "$created_backend_env" -eq 1 ] || grep -q '^DB_CONNECTION=sqlite$' backend/.env; then
  set_env APP_URL "http://localhost:8090" backend/.env
  set_env DB_CONNECTION pgsql backend/.env
  set_env DB_HOST db backend/.env
  set_env DB_PORT 5432 backend/.env
  set_env DB_DATABASE ecommerce backend/.env
  set_env DB_USERNAME ecommerce backend/.env
  set_env DB_PASSWORD ecommerce backend/.env
fi

mkdir -p backend/storage/framework/cache backend/storage/framework/sessions backend/storage/framework/views backend/storage/logs backend/bootstrap/cache
sudo chown -R vscode:vscode backend/storage backend/bootstrap/cache

composer install --working-dir=backend --no-interaction

if ! grep -q '^APP_KEY=base64:' backend/.env; then
  php backend/artisan key:generate --no-interaction
fi

php backend/artisan migrate --force --no-interaction

cd frontend
export CI=true
pnpm install --frozen-lockfile
