# 開発環境

* [Vite+ で lint・整形・型検査・テスト・コミット前検査を 1 つの設定にまとめる](vite-plus-toolchain.mdx) - vite.config.ts に fmt、lint、staged、test を集め、vp コマンドで動かす構成。型情報つき lint と pre-commit も同じファイルで決める。
* [パッケージの依存の向きを lint で強制する](package-boundary-lint.mdx) - no-restricted-imports をディレクトリごとに切り替え、domain から UI、UI からルーティングやサーバーへの参照を禁止する方法。
* [Git フックは速さで分け、pre-commit は変更ファイル、pre-push は型とテストにする](staged-git-hooks.mdx) - lefthook で、コミット時は触ったファイルの整形だけ、push 時は型検査と差分に関係する Rust の検査を動かす分け方。
* [pnpm-workspace.yaml に、依存のインストール時の決まりを書く](pnpm-install-policy.mdx) - ビルドスクリプトの許可、公開直後の版を避ける待機期間の例外、推移的依存の最低版を 1 ファイルで管理する書き方。
* [Dev Container をコーディングエージェントの作業場所にする](devcontainer-agent-sandbox.mdx) - 認証情報を名前付きボリュームに分け、権限を落としたコンテナで Claude Code や Codex を動かす構成と、2025 年からの使い方の変化。
* [Nix flake で、言語・DB・配布バイナリの版をまとめて固定する](nix-flake-pinned-tools.mdx) - devShell に Rust、Node.js、PostgreSQL と、ハッシュで固定した外部 CLI を入れ、Rust の版は rust-toolchain.toml から読む構成。
* [moon でタスクの依存関係を持ち、人と CI とエージェントの入口を揃える](moon-task-graph.mdx) - Turborepo から移したときの設定の対応と、検査をまとめた qualities プロジェクトを moon run で呼ぶ使い方。
* [セルフホストのアプリ群を、1 つの Postgres にロールと DB を分けて同居させる](self-hosted-apps-on-one-postgres.mdx) - Docker Compose で複数の OSS を動かすとき、Postgres は 1 つにまとめ、初回起動のスクリプトでアプリごとのロールと論理 DB を作る。
