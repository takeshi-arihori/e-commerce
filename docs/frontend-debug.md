# フロントのデバッグ方法（Chrome）

Next.js（`http://localhost:3003`）を Chrome で確認する手順です。Laravel の Xdebug とは別です。

## 事前準備

- frontend が起動していること  
  `make dev` または `docker compose up -d`
- Google Chrome を使うこと

## 毎回の手順

1. Chrome でページを開く

```text
http://localhost:3003
http://localhost:3003/health
```

2. DevTools を開く  
   - Mac: `Cmd + Option + I`  
   - または右クリック → 検証

3. 見たい内容に合わせてタブを切り替える

| タブ | 用途 |
|---|---|
| Elements | HTML と CSS の確認 |
| Console | エラーと `console.log` |
| Network | API や画面の通信 |
| Sources | ブラウザ側 JavaScript のブレークポイント |
| Application | Cookie や Local Storage |

## よく使う確認

### 画面のエラーを見る

Console を開いたままページを再読み込みします。赤いエラーが出ていれば、そのメッセージとファイル名を確認します。

### API 通信を見る

1. Network を開く
2. ページを再読み込みする
3. 対象のリクエストをクリックする
4. Headers / Response で URL、ステータス、返却内容を見る

`/health` の Backend 確認は Next.js サーバーから Laravel へ行くので、Chrome の Network には Laravel への直接リクエストは出ません。ブラウザから見えるのは `http://localhost:3003/health` です。Laravel 単体の確認は `http://localhost:8090/health` を使います。

### ブラウザ側で止める

1. Sources を開く
2. 対象ファイルを探す
3. 行番号をクリックしてブレークポイントを置く
4. 画面を操作するか再読み込みする

これは Client Component など、ブラウザで動くコード向けです。`frontend/app/health/page.tsx` のようにサーバーで動く処理は、Chrome では止まりません。

## 注意点

- Xdebug はフロントでは使いません
- Server Component の処理は Node 側で動くため、Chrome のブレークポイント対象外です
- 表示崩れは Elements、通信失敗は Network、例外は Console から見ると切り分けやすいです
