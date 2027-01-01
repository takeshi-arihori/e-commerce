# Xdebug の使い方

Laravel（`http://localhost:8090`）を Cursor でデバッグする手順です。Next.js（`http://localhost:3003`）には効きません。

## 事前準備

- Docker の PHP コンテナが起動していること
- Cursor に PHP Debug 拡張が入っていること
- デバッグ設定は [`.vscode/launch.json`](../.vscode/launch.json) を使うこと
- Dev Container で開いている場合は、追加のホスト設定は不要です。詳細は [devcontainer.md](./devcontainer.md) を見てください

PHP は Docker 内で動くので、**Listen for Xdebug** を使います。**Launch currently open script** は使いません。

## 毎回の手順

1. Run and Debug で **Listen for Xdebug** を開始する
2. 止めたい行の左をクリックしてブレークポイントを置く
3. ブラウザで URL を開く

```text
http://localhost:8090/health?XDEBUG_TRIGGER=1
```

`XDEBUG_TRIGGER=1` が必要です。いまの設定は、トリガーがあるときだけデバッグを開始します。

4. Cursor に戻ると、ブレークポイントで止まっている

## 止まったあとの操作

| 操作 | 意味 |
|---|---|
| Continue | 次のブレークポイントまで進む |
| Step Over | 今の行を実行して次へ。関数の中には入らない |
| Step Into | 関数の中に入る |
| Step Out | 今の関数を抜けて呼び出し元へ戻る |
| Stop | デバッグを終了する |

Laravel の内部まで入りたくないときは Step Over を使います。`vendor/` に入ってしまったら Step Out で自分のコードへ戻ります。

## 確認できること

- 変数の値
- 呼び出し元（コールスタック）
- 今止まっているファイルと行

コンテナ内のパス `/var/www/html` は、エディタ上の `backend/` に対応しています。

## 終わったら

Stop でデバッグを終了します。Listen したままだと、トリガー付きのリクエストがまた止まります。
