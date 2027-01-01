# E Commerce 学習用

Laravel（backend）と Next.js（frontend）を Docker で動かす学習用プロジェクトです。Cursor では Dev Container でも開けます。

## 構成

| ディレクトリ | 内容 |
|---|---|
| `backend/` | Laravel API |
| `frontend/` | Next.js App Router |
| `infra/docker/` | nginx / php / frontend / db の Docker 定義 |
| `.devcontainer/` | Cursor / VS Code の Dev Container 定義 |
| `docs/` | 使い方ドキュメント |

## 必要なもの

- Docker / Docker Compose
- make
- mise（Node 24 / pnpm 10）。Dev Container を使う場合は不要

## 初回セットアップ

```bash
cp infra/docker/db/env.example infra/docker/db/.env
mise install
```

`backend/.env` が無い場合は、`backend/.env.example` をコピーして `APP_KEY` を設定します。

```bash
cp backend/.env.example backend/.env
docker compose run --rm php php artisan key:generate
```

DB の接続先はコンテナ内の `db:5432` です。

## 起動方法

### Dev Container

Cursor でリポジトリを開き、**Dev Containers: Reopen in Container** を実行します。詳細は [docs/devcontainer.md](./docs/devcontainer.md) を見てください。

### ホストから起動

プロジェクトルートで実行します。

```bash
make dev
```

`make dev` は `docker compose up -d --build` を実行します。backend、frontend、DB がまとめて起動します。

| コマンド | 内容 |
|---|---|
| `make dev` | ビルドして起動 |
| `make up` | ビルドして起動 |
| `make down` | 停止 |
| `make build-prod` | 本番用イメージをビルド |

## 起動後の URL

| 用途 | URL |
|---|---|
| Frontend | http://localhost:3003 |
| Backend | http://localhost:8090 |
| Backend health | http://localhost:8090/health |
| Frontend health | http://localhost:3003/health |
| PostgreSQL（ホストから、`make dev`） | `127.0.0.1:5433` |
| PostgreSQL（ホストから、Dev Container） | `127.0.0.1:5434` |

## よく使う操作

マイグレーション:

```bash
docker compose exec php php artisan migrate
```

ログ:

```bash
docker compose logs -f
```

## ドキュメント

詳細は [docs/README.md](./docs/README.md) を見てください。
