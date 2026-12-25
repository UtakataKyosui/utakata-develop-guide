# モノレポの構成

複数のアプリやパッケージを 1 つのリポジトリでどう分け、境界と道具をどう揃えるか。

## 全体の構成

* [モノレポの構成の選び方](choose-monorepo-layout.mdx) - 動かすもの、共有するもの、言語の数でモノレポの形を選ぶ。ルートをアプリにする形、apps と packages に分ける形、moon で束ねる形、Cargo workspace を実例で比べる。
* [npm に公開するパッケージを含むモノレポの構成](publishable-packages-layout.mdx) - アプリと公開パッケージを同じリポジトリに置き、依存を一方向にして、固めた tarball を空のプロジェクトで試してから出す。zenn-book-studio の構成を例にする。

## 基礎

最初に入れる土台。ほかの記事を知らなくても使える。

* [パッケージの依存の向きを lint で強制する]((basics)/package-boundary-lint.mdx) - no-restricted-imports をディレクトリごとに切り替え、domain から UI、UI からルーティングやサーバーへの参照を禁止する方法。
* [生成物を作り直し、差分が出たら CI を落とす]((basics)/generated-code-drift.mdx) - OpenAPI クライアントや Tauri の型定義をコミットしつつ、更新し忘れを CI で見つける方法。未追跡のファイルも検査する。
* [Vite+ で lint・整形・型検査・テスト・コミット前検査を 1 つの設定にまとめる]((basics)/vite-plus-toolchain.mdx) - vite.config.ts に fmt、lint、staged、test を集め、vp コマンドで動かす構成。型情報つき lint と pre-commit も同じファイルで決める。
* [Git フックは速さで分け、pre-commit は変更ファイル、pre-push は型とテストにする]((basics)/staged-git-hooks.mdx) - lefthook で、コミット時は触ったファイルの整形だけ、push 時は型検査と差分に関係する Rust の検査を動かす分け方。

## 応用

土台の上に足す手法と、特定の条件や道具が要る手法。

* [moon でタスクの依存関係を持ち、人と CI とエージェントの入口を揃える]((advanced)/moon-task-graph.mdx) - Turborepo から移したときの設定の対応と、検査をまとめた qualities プロジェクトを moon run で呼ぶ使い方。
* [pnpm-workspace.yaml に、依存のインストール時の決まりを書く]((advanced)/pnpm-install-policy.mdx) - ビルドスクリプトの許可、公開直後の版を避ける待機期間の例外、推移的依存の最低版を 1 ファイルで管理する書き方。
* [Google Apps Script を TypeScript で書き、1 リポジトリから複数プロジェクトを配備する]((advanced)/google-apps-script-multi-project-build.mdx) - Rolldown で 1 ファイルにまとめてトップレベル関数を自動生成し、node:vm で GAS と同じ読まれ方を試してから clasp で push する。
