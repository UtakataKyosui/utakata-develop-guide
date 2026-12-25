# utakata-develop-guide

UtakataKyosui の個人開発リポジトリと、そこで使っているテクニックをまとめたガイドです。[Open Knowledge Format](https://github.com/open-knowledge-format/open-knowledge-format)（OKF）v0.3 の書き方に沿った MDX で書き、[Blume](https://github.com/haydenbleasel/blume) でサイトにしています。

## 構成

| パス | 内容 |
| :---- | :---- |
| `guide/index.md` | 目次と bundle のメタデータ（`okf_version` など） |
| `guide/log.md` | 変更履歴 |
| `guide/repositories/` | 公開リポジトリの一覧 |
| `guide/<分類>/*.mdx` | テクニック。1 ファイルに 1 つ書く |
| `blume.config.ts` | Blume の設定。OKF の frontmatter キーを宣言している |

OKF v0.3 が concept とみなすのは `.md` だけで、`.mdx` は asset として扱われます。OKF のツールで読むときは、ビルドで `dist/` にできる各ページの `.md` を使ってください。

## 書き方

- frontmatter に `type` を必ず書き、出典を `sources` と本文の脚注で示す
- 本文は CommonMark と GFM の範囲で書き、JSX と `import` は使わない。`<` と `{` はバッククォートで囲む
- 追加したら、同じディレクトリの `index.md`、`guide/index.md`、`guide/log.md` も更新する
- 非公開リポジトリの名前や中身は書かない

## 動かす

```sh
bun install
bun run dev      # 開発サーバー
bun run build    # dist/ に静的ビルド
```
