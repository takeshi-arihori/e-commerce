# Dev Container の使い方

Cursor でこのリポジトリをコンテナ内の開発環境として開く手順です。アプリ本体は、これまでどおり Docker Compose の nginx / php / frontend / db で動きます。

## 事前準備

- Docker が起動していること
- Cursor に Dev Containers 拡張が入っていること

ホストに PHP や Node を入れる必要はありません。

## 開き方

1. このリポジトリを Cursor で開く
2. コマンドパレットで **Dev Containers: Reopen in Container** を実行する
3. 初回はイメージのビルドとセットアップが終わるまで待つ

起動後、エディタのターミナルは workspace コンテナの中です。`php`、`composer`、`node`、`pnpm` が使えます。

Frontend の `pnpm dev` は `frontend` コンテナが起動時に実行します。workspace のターミナルで再度起動する必要はありません。

## 起動後の URL

ホストのブラウザからは、Compose が公開しているポートを開きます。

| 用途 | URL |
|---|---|
| Frontend | http://localhost:3003 |
| Backend | http://localhost:8090 |
| Backend health | http://localhost:8090/health |
| Frontend health | http://localhost:3003/health |
| PostgreSQL（ホストから） | `127.0.0.1:5434` |

Dev Container の PostgreSQL はホストの `5434` で公開します。コンテナ同士の接続は `db:5432` です。

workspace の中から確認するときは、次を使います。

| 用途 | URL |
|---|---|
| Frontend | http://frontend:3003 |
| Backend | http://nginx |

## よく使う操作

マイグレーション:

```bash
php backend/artisan migrate
```

ログは、これまでどおりホスト側でも確認できます。

```bash
docker compose logs -f
```

## Xdebug

Dev Container で開いているときは、PHP コンテナの Xdebug が workspace コンテナへ接続します。手順は [xdebug.md](./xdebug.md) と同じで、**Listen for Xdebug** を使います。

## ホストの `make dev` との関係

Dev Container を使わない場合は、これまでどおりプロジェクトルートで `make dev` を実行します。Dev Container 用の設定は `.devcontainer/` にあり、通常の `compose.yaml` はそのまま残しています。
