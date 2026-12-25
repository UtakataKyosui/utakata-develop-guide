# Web アプリの構成

画面、API の契約、サーバー、定期処理をどう分けてつなぐか。

## 全体の構成

* [画面と API を 1 つの Worker に載せる構成](single-worker-app-layout.mdx) - TanStack Start と Void で画面・API・DB を 1 つの Cloudflare Worker にまとめ、OpenAPI を境界にして内側を層に分ける。roadmap-creator の構成を例にする。
* [Rust のサーバーに React の画面を載せる構成](rust-server-with-inertia-layout.mdx) - Laravel for Rust と Inertia で、画面用の JSON API を作らずに React へデータを渡し、1 つのコンテナで配る。vercel-container-rust-backend-server の構成を例にする。

## 基礎

最初に入れる土台。ほかの記事を知らなくても使える。

### 画面

* [Stitch で Gemini に画面のたたき台を作らせる]((basics)/(ui)/rough-design-with-stitch.mdx) - Google の Stitch に DESIGN.md と画面ごとの要件を渡し、Gemini に大まかなデザインを作らせる。出力は候補として扱い、色や寸法を書き出してから自分の部品で実装する。
* [Web Sustainability Guidelines を UI/UX の設計に取り入れる]((basics)/(ui)/sustainable-ui-ux-design.mdx) - WSG と Sustainable Web Design を参照し、目的達成までの負担、アクセシビリティ、転送量、端末負荷を設計時に評価する。
* [アクセシブルな名前の付け忘れを必須 Props と never で型エラーにする]((basics)/(ui)/accessible-props-with-never.mdx) - アイコンだけのボタンなど用途別の部品を作り、名前を必須の文字列に、紛らわしい属性を never にして、付け忘れを型検査で見つける。
* [modern-web-guidance をエージェントに引かせて CSS を書く]((basics)/(ui)/modern-css-with-modern-web-guidance.mdx) - Google Chrome などのチームが管理する CSS のガイドを検索・取得・照合の順で使わせ、対応ブラウザーの方針をリポジトリに書いて古い書き方とフォールバックの過不足を減らす。
* [レイヤー・詳細度 0・意味トークンで、上書きしやすい CSS を保つ]((basics)/(ui)/layered-css-with-low-specificity.mdx) - @layer で優先順位を宣言し、:where() で既定値の詳細度を 0 にして、色は意味トークン、並びはコンテナークエリーで切り替える。Utakata-UI の CSS を例に使う。

### API の契約と型

* [OpenAPI から型・検証・クライアントを生成し、生成物の更新漏れを検査で止める]((basics)/(api)/openapi-contract-and-generated-code-check.mdx) - openapi.yaml を契約の原本にして Zod や API クライアントを生成し、コミットされた生成物と再生成の結果が違えば検査を失敗させる。
* [OpenAPI のスナップショットをコミットし、テストで古さを検出する]((basics)/(api)/openapi-snapshot-test.mdx) - ハンドラーから生成した OpenAPI をリポジトリに置き、コードと食い違ったら通常のテストを失敗させて、フロントの生成コードが古くなるのを防ぐ。

### サーバーとドメイン

* [ドメインロジックを Result 型と注入した時計・ID で純粋に保つ]((basics)/(server)/domain-model-result-and-injected-context.mdx) - 失敗を例外ではなく Result で返し、現在時刻と ID の生成を引数で渡して、テストの結果が毎回同じになるドメインモデルを作る。
* [フレームワークのエラー応答をミドルウェアで RFC 9457 にそろえる]((basics)/(server)/problem-details-middleware.mdx) - Loco が返すエラー本文は差し替えられないため、ルーター全体を 1 つのミドルウェアで包み、/api/ 以下の 4xx と 5xx を application/problem+json に変換する。

## 応用

土台の上に足す手法と、特定の条件や道具が要る手法。

### 画面

* [View Transitions とスムーススクロールを「動きを減らす」設定に追従させる]((advanced)/(ui)/motion-that-respects-reduced-motion.mdx) - ページ遷移の演出は CSS の View Transitions で、慣性スクロールは動的 import で足し、prefers-reduced-motion のときはどちらも止める。
* [WebMCP のツールを、画面を開いている間だけ登録する]((advanced)/(ui)/webmcp-tools-scoped-to-screen.mdx) - ブラウザーの WebMCP に登録するツールを AbortSignal で画面とログイン状態に結び付け、画面の操作と同じ検証・更新処理を使わせる。
* [公式対応のないフレームワークの組み合わせを、小さな Vite プラグインに閉じ込める]((advanced)/(ui)/bridge-unsupported-framework-with-vite-plugin.mdx) - Void と Solid 2.0 のつなぎを自作プラグインにまとめ、登録順・代役モジュール・ルートのひな形をアプリのコードから切り離す。
* [Chrome 拡張で、分割表示のタブだけ iframe の埋め込み制限を外す]((advanced)/(ui)/extension-split-view-with-session-rules.mdx) - declarativeNetRequest のセッションルールをタブ ID とサブフレームに絞り、普段の閲覧に影響を出さずに 2 つのページを並べる。
* [UI Research で既存製品の根拠を集めてから、画面の設計を決める]((advanced)/(ui)/research-ui-before-implementation.mdx) - 同じ観察項目で複数の UI を調べ、操作状態やアクセシビリティの根拠を揃え、推奨案と受け入れ条件を実装前に決める。
* [chibi の Rust/Wasm ランタイムで端末内日本語読み上げを組み立てる]((advanced)/(ui)/on-device-japanese-tts-with-chibi.mdx) - 読み・アクセント推定、音声合成、実行ランタイムを分離し、モデル配布とブラウザ推論を検証する。

### API の契約と型

* [OpenAPI を領域ごとの断片で書き、共通部品を足して 1 つに結合する]((advanced)/(api)/merge-openapi-fragments-by-domain.mdx) - 領域別の YAML を原本にし、認証・ページング・エラー形式を結合スクリプトで足して、コード生成に渡す 1 ファイルを作る。
* [derive と inventory で Rust の型を集め、TypeScript の型と Zod を生成する]((advanced)/(api)/derive-and-inventory-typescript.mdx) - GearMesh は derive マクロで型の情報を inventory に登録し、型の一覧を手で書かずに Branded Type と Zod スキーマまで書き出す。
* [Protobuf の生成型をアダプターに閉じ込め、復号と同時に検証する]((advanced)/(api)/protocol-adapter.mdx) - 生成型を 1 つのモジュールの外へ出さず、受け取ったバイト列を検証済みのドメイン型に変えてから渡す。

### サーバーとドメイン

* [条件付き UPDATE の件数で状態遷移を判定し、副作用を 1 回だけ起こす]((advanced)/(server)/conditional-update-transition.mdx) - 「未完了なら完了にする」更新の件数が 1 のときだけ在庫を減らし、同時実行や二重送信でも在庫が二重に減らないようにする。
* [Cloudflare Access の JWT を Worker でも検証し、設定漏れのときは閉じる]((advanced)/(server)/verify-access-jwt-fail-closed.mdx) - Access の手前の保護だけに頼らず、Worker 側で署名・発行者・対象を確かめ、必要な設定が 1 つでも欠けていれば 503 を返す。
* [Go のサーバーを Wasm にして Worker で動かし、状態は Durable Object に置く]((advanced)/(server)/go-wasm-worker-with-durable-object.mdx) - Go の HTTP ハンドラーをそのまま Wasm 化して薄い JavaScript から呼び、Durable Object で状態の読み書きを直列にし、配備前に Worker の大きさを測る。
* [Verus の証明と出荷コードが同じ本文であることを CI で確かめる]((advanced)/(server)/verus-proof-sync.mdx) - 証明用ファイルと本体の関数を目印のコメントで対応させ、本文と定数が一致しなければ証明を走らせる前に失敗させる。
* [配送や再送の設計を、TypeScript のモデルで全状態探索する]((advanced)/(server)/model-check-delivery-with-tla.mdx) - メッセージの消失・再送・重複を小さなモデルに書き、tla-ts で起こりうる順序をすべて試して不変条件を確かめる。
* [anyfiles と Magika でファイル内容を識別し、安全な処理境界を設ける]((advanced)/(server)/validate-file-content-with-anyfiles-magika.mdx) - ファイル形式の推定・対応機能・構造検証を分け、任意ファイル対応やメディア処理を安全に組み立てる。

### 定期処理と外部連携

* [GitHub のデータを cron で KV に写し、ETag と D1 のリースで無駄と重複を減らす]((advanced)/(integrations)/snapshot-sync-with-etag-and-lease.mdx) - 表示時に外部 API を呼ばず定期同期のスナップショットを返し、条件付きリクエスト、同時実行の防止、失敗時の前回値の保持を組み合わせる。
* [D1 をリース付きの配送キューにして、定時通知の二重送信と取りこぼしを抑える]((advanced)/(integrations)/d1-as-delivery-queue.mdx) - 毎分の cron で通知の予定を D1 に作り、期限付きの取得、指数バックオフ、送信直前の再確認を経て Web Push を送る。
* [Notion API の再試行で、ページを二重に作らない]((advanced)/(integrations)/notion-api-retry-without-duplicates.mdx) - 読み取りは Retry-After に従って再試行し、ページ作成は再送せずに検索で結果を確かめ、分からないままなら止めて人に知らせる。
