# Web フロントエンド

* [アクセシブルな名前の付け忘れを必須 Props と never で型エラーにする](accessible-props-with-never.mdx) - アイコンだけのボタンなど用途別の部品を作り、名前を必須の文字列に、紛らわしい属性を never にして、付け忘れを型検査で見つける。
* [View Transitions とスムーススクロールを「動きを減らす」設定に追従させる](motion-that-respects-reduced-motion.mdx) - ページ遷移の演出は CSS の View Transitions で、慣性スクロールは動的 import で足し、prefers-reduced-motion のときはどちらも止める。
* [OpenAPI から型・検証・クライアントを生成し、生成物の更新漏れを検査で止める](openapi-contract-and-generated-code-check.mdx) - openapi.yaml を契約の原本にして Zod や API クライアントを生成し、コミットされた生成物と再生成の結果が違えば検査を失敗させる。
* [WebMCP のツールを、画面を開いている間だけ登録する](webmcp-tools-scoped-to-screen.mdx) - ブラウザーの WebMCP に登録するツールを AbortSignal で画面とログイン状態に結び付け、画面の操作と同じ検証・更新処理を使わせる。
* [公式対応のないフレームワークの組み合わせを、小さな Vite プラグインに閉じ込める](bridge-unsupported-framework-with-vite-plugin.mdx) - Void と Solid 2.0 のつなぎを自作プラグインにまとめ、登録順・代役モジュール・ルートのひな形をアプリのコードから切り離す。
* [ドメインロジックを Result 型と注入した時計・ID で純粋に保つ](domain-model-result-and-injected-context.mdx) - 失敗を例外ではなく Result で返し、現在時刻と ID の生成を引数で渡して、テストの結果が毎回同じになるドメインモデルを作る。
* [Chrome 拡張で、分割表示のタブだけ iframe の埋め込み制限を外す](extension-split-view-with-session-rules.mdx) - declarativeNetRequest のセッションルールをタブ ID とサブフレームに絞り、普段の閲覧に影響を出さずに 2 つのページを並べる。
* [OpenAPI を領域ごとの断片で書き、共通部品を足して 1 つに結合する](merge-openapi-fragments-by-domain.mdx) - 領域別の YAML を原本にし、認証・ページング・エラー形式を結合スクリプトで足して、コード生成に渡す 1 ファイルを作る。
* [modern-web-guidance をエージェントに引かせて CSS を書く](modern-css-with-modern-web-guidance.mdx) - Google Chrome などのチームが管理する CSS のガイドを検索・取得・照合の順で使わせ、対応ブラウザーの方針をリポジトリに書いて古い書き方とフォールバックの過不足を減らす。
* [レイヤー・詳細度 0・意味トークンで、上書きしやすい CSS を保つ](layered-css-with-low-specificity.mdx) - @layer で優先順位を宣言し、:where() で既定値の詳細度を 0 にして、色は意味トークン、並びはコンテナークエリーで切り替える。Utakata-UI の CSS を例に使う。
