#!/usr/bin/env bash
set -euo pipefail

root_dir="$(cd "$(dirname "$0")/.." && pwd)"
cd "$root_dir"

if [ ! -f infra/docker/db/.env ]; then
  cp infra/docker/db/env.example infra/docker/db/.env
fi

if [ ! -f backend/.env ]; then
  cp backend/.env.example backend/.env
fi
