# Cloudflare とサーバーレス運用

* [GitHub のデータを cron で KV に写し、ETag と D1 のリースで無駄と重複を減らす](snapshot-sync-with-etag-and-lease.mdx) - 表示時に外部 API を呼ばず定期同期のスナップショットを返し、条件付きリクエスト、同時実行の防止、失敗時の前回値の保持を組み合わせる。
* [D1 をリース付きの配送キューにして、定時通知の二重送信と取りこぼしを抑える](d1-as-delivery-queue.mdx) - 毎分の cron で通知の予定を D1 に作り、期限付きの取得、指数バックオフ、送信直前の再確認を経て Web Push を送る。
* [Go のサーバーを Wasm にして Worker で動かし、状態は Durable Object に置く](go-wasm-worker-with-durable-object.mdx) - Go の HTTP ハンドラーをそのまま Wasm 化して薄い JavaScript から呼び、Durable Object で状態の読み書きを直列にし、配備前に Worker の大きさを測る。
* [Cloudflare Access の JWT を Worker でも検証し、設定漏れのときは閉じる](verify-access-jwt-fail-closed.mdx) - Access の手前の保護だけに頼らず、Worker 側で署名・発行者・対象を確かめ、必要な設定が 1 つでも欠けていれば 503 を返す。
* [Notion API の再試行で、ページを二重に作らない](notion-api-retry-without-duplicates.mdx) - 読み取りは Retry-After に従って再試行し、ページ作成は再送せずに検索で結果を確かめ、分からないままなら止めて人に知らせる。
* [Google Apps Script を TypeScript で書き、1 リポジトリから複数プロジェクトを配備する](google-apps-script-multi-project-build.mdx) - Rolldown で 1 ファイルにまとめてトップレベル関数を自動生成し、node:vm で GAS と同じ読まれ方を試してから clasp で push する。
