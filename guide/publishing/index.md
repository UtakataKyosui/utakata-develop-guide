# 記事・書籍・動画の構成

原稿や素材と、出力を作る仕組みをどう分けるか。

## 全体の構成

* [原稿と組版を分ける出版の構成](manuscript-and-renderer-layout.mdx) - 原稿は公開先の形式のまま別のリポジトリに置き、組版側は読むだけにして PDF を作る。TechBooks と zenn-book-studio の構成を例にする。

## 基礎

最初に入れる土台。ほかの記事を知らなくても使える。

* [AI や WYSIWYG に渡す前に、独自記法を目印に置き換えて守る]((basics)/protect-notation-before-rewrite.mdx) - Zenn の独自記法を一意な ID 入りのコードブロックに退避し、編集後に 1 件ずつ元へ戻して、欠けや重複があれば結果を受け取らない。
* [Zenn の原稿を書き換えずに、印刷用の PDF を組版する]((basics)/zenn-source-to-print-pdf.mdx) - 原稿リポジトリと組版リポジトリを分け、Zenn 独自記法を印刷向けの見た目に写し、ブラウザー版では Typst の Wasm を分割して配信する。

## 応用

土台の上に足す手法と、特定の条件や道具が要る手法。

* [文章の自動修正を、位置を保つマスクと再解析の繰り返しで安全にする]((advanced)/safe-autofix-for-prose.mdx) - コードや数式を同じ長さの空白に置き換えて複数の linter に渡し、衝突する修正は適用せず、結果が落ち着くまで解析をやり直す。
* [Notion を CMS にした静的サイトで、API クライアントを包んで変換と差分取得を足す]((advanced)/notion-as-cms-for-static-site.mdx) - Blume に渡す Notion クライアントの一部のメソッドだけを差し替え、未対応ブロックの変換と、更新のないページの本文取得の省略を行う。
* [Remotion の動画を、場面のデータと 1 つの部品から組み立てる]((advanced)/scene-data-driven-remotion-video.mdx) - 場面の文言と色を配列に、挿絵を共通座標の SVG に置き、同じ部品を Sequence で並べて紹介動画を作る。
