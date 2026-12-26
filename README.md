# utakata-develop-guide

人と AI Agent が同じ手順で再現可能な開発環境を構築し、実装・検証・配備まで進められるようにするためのガイドです。UtakataKyosui の公開リポジトリで得た手法と、条件付きの導入候補を区別してまとめています。[Open Knowledge Format](https://github.com/open-knowledge-format/open-knowledge-format)（OKF）v0.3 の書き方に沿った MDX で書き、[Blume](https://github.com/haydenbleasel/blume) でサイトにしています。

## 構成

| パス | 内容 |
| :---- | :---- |
| `guide/index.md` | 目次と bundle のメタデータ（`okf_version` など） |
| `guide/log.md` | 変更履歴 |
| `guide/<分類>/*-layout.mdx` | 全体の構成。置き場所、依存の向き、選んだ理由を書く |
| `guide/<分類>/*.mdx` | 部品になる手法。1 ファイルに 1 つ書く |
| `guide/<分類>/(basics)/` | 基礎。最初に入れる土台で、ほかの記事を知らなくても使える手法 |
| `guide/<分類>/(advanced)/` | 応用。土台の上に足す手法と、特定の条件や道具が要る手法 |
| `meta.ts` | サイドバーの見出しと並び順。記事を置く各フォルダに置く |
| `blume.config.ts` | Blume の設定。OKF の frontmatter キーを宣言している |
| `public/_headers` | 配信時のレスポンスヘッダー。全 URL に `noindex` を付ける |
| `wrangler.jsonc` | Cloudflare Workers の設定 |

OKF v0.3 が concept とみなすのは `.md` だけで、`.mdx` は asset として扱われます。OKF のツールで読むときは、ビルドで `dist/` にできる各ページの `.md` を使ってください。

分類は作るもので分けています。

| 分類 | 対象 |
| :---- | :---- |
| `development-environment` | AI Agent 開発環境の導入と目的別のコース |
| `harness` | コーディングエージェントのハーネス |
| `web-app` | Web アプリ（画面、API の契約、サーバー、定期処理） |
| `monorepo` | モノレポ |
| `desktop-app` | デスクトップ・モバイルアプリ |
| `cli` | CLI |
| `delivery` | CI、配備、運用 |
| `publishing` | 記事、書籍、動画 |

初めて読む場合は [環境構築の全体像](guide/development-environment/agent-ready-environment-layout.mdx) から始めてください。TypeScript Web、Tauri、Go/Rust API、Agent ハーネスのコースから必要なものを選びます。

今後のコース拡充とサンプルの検証単位は [ROADMAP.md](ROADMAP.md) を参照してください。

## サイトのブランド・共有カード

サイト名は **Utakata Develop Guide**。海中観測所と開いた技術書を組み合わせたブランドマークを、ヘッダー・ファビコン（`public/favicon.svg`）・iOS 用アイコン（`public/apple-touch-icon.png`）で共用しています。Blume のライト・ダーク表示は OS 設定に追従します。

`blume.config.ts` でページごとの OGP / X カードを生成します。タイトルと説明は各記事の frontmatter から取得し、1200×630 の PNG をビルド時に出力します（`dist/og/`）。既定の canonical / OGP URL は `https://utakata-develop-guide.utakata.workers.dev` です。実際の Worker URL が異なる場合は、公開前に `SITE_URL=https://<実際のホスト> bun run build` で生成し直してください。

## 書き方

- frontmatter に `type` を必ず書き、出典を `sources` と本文の脚注で示す
- 本文は CommonMark と GFM の範囲で書き、JSX と `import` は使わない。`<` と `{` はバッククォートで囲む
- 技術名ではなく、何を作るときに読むかで分類を選ぶ
- 手法の記事は `(basics)` か `(advanced)` に置く。`harness`、`web-app`、`delivery` では、その中の `(ui)` のような分野のフォルダに置く。丸括弧のフォルダ名は URL に出ない
- 全体の構成の記事は分類の直下に置く
- 追加したら、分類の `index.md`、記事と同じフォルダの `meta.ts`、`guide/index.md`、`guide/log.md` も更新する
- 非公開リポジトリの名前や中身は書かない

## 動かす

```sh
bun install
bun run dev      # 開発サーバー
bun run build    # dist/ に静的ビルド
```

## 公開

`dist/` を Cloudflare Workers の静的アセットとして配信します。

```sh
bun run build
bunx wrangler deploy
```

検索結果に載せないため、`public/_headers` で全 URL に `X-Robots-Tag: noindex, nofollow` を付けています。`robots.txt` でクロールを禁止すると、クローラーがこのヘッダーを読めなくなるので禁止しません。`public/_headers` を置くと Blume は `_headers` を生成しないため、Blume を更新したら生成されるルールとの差分を確かめてください。
