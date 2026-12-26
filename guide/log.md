# 変更履歴

## 2026-12-26
* **Update**: サイトのトップをランディングページに変更し、[全記事の目次](catalog.md) を独立したページにした。
* **Creation**: [mold で Rust のリンク工程を高速化する](delivery/(advanced)/(release)/speed-up-rust-linking-with-mold.mdx) を追加した。
* **Creation**: [Forge で Rust のコード生成とワークツリー間ビルドキャッシュを検討する](delivery/(advanced)/(release)/speed-up-rust-builds-with-forge.mdx) を追加した。
* **Creation**: [anyfiles と Magika でファイル内容を識別し、安全な処理境界を設ける](web-app/(advanced)/(server)/validate-file-content-with-anyfiles-magika.mdx) を追加した。
* **Creation**: [TanStack Oracles で独立したモデルから実装の振る舞いを検証する](delivery/(advanced)/(checks)/verify-behavior-with-tanstack-oracles.mdx) を追加した。
* **Creation**: [ローカルファースト検証で CI を必要な品質ゲートに絞る](delivery/(advanced)/(checks)/local-first-ci-minimal.mdx) を追加した。
* **Creation**: [declscope で Go の同一パッケージ内にも設計境界を設ける](delivery/(advanced)/(checks)/enforce-go-boundaries-with-declscope.mdx) を追加した。
* **Creation**: [chibi の Rust/Wasm ランタイムで端末内日本語読み上げを組み立てる](web-app/(advanced)/(ui)/on-device-japanese-tts-with-chibi.mdx) を追加した。
* **Creation**: [gh secure で GitHub リポジトリのセキュリティ設定を点検する](delivery/(advanced)/(pinning)/harden-github-repository-with-gh-secure.mdx) を追加した。
* **Creation**: [Cloudflare security-audit-skill でセキュリティレビューを構造化する](delivery/(advanced)/(checks)/review-security-with-cloudflare-audit-skill.mdx) を追加した。
* **Creation**: [Web Sustainability Guidelines を UI/UX の設計に取り入れる](web-app/(basics)/(ui)/sustainable-ui-ux-design.mdx) を追加した。
* **Creation**: [Web サステナビリティを性能予算と品質ゲートで検証する](delivery/(advanced)/(checks)/sustainability-quality-gates.mdx) を追加した。
* **Update**: TypeScript Web の環境構築コースと専門ツール選定に Web サステナビリティを組み込んだ。
* **Creation**: [AI Agent と開発するための環境の全体像](development-environment/agent-ready-environment-layout.mdx) を追加した。
* **Creation**: [共通環境を固定し、Agent が自分で動作確認できるようにする](development-environment/(basics)/bootstrap-reproducible-environment.mdx) を追加した。
* **Creation**: [Agent の指示・Skill・MCP・hook・検証を役割で設定する](development-environment/(basics)/configure-agent-harness.mdx) を追加した。
* **Creation**: [TypeScript で Web アプリの開発環境を作る](development-environment/(basics)/typescript-web-start.mdx) を追加した。
* **Creation**: [Web の画面を Tauri でネイティブアプリにする](development-environment/(basics)/web-to-tauri-start.mdx) を追加した。
* **Creation**: [Go で API バックエンドを立ち上げる](development-environment/(basics)/go-backend-start.mdx) を追加した。
* **Creation**: [Rust で API バックエンドを立ち上げる](development-environment/(basics)/rust-backend-start.mdx) を追加した。
* **Creation**: [開発段階とリスクから専門ツールと Agent Skill を選ぶ](development-environment/(advanced)/choose-verification-tools.mdx) を追加した。
* **Creation**: [Code Proof と Lean 4 で、実コードの反例探索と証明を分けて進める](delivery/(advanced)/(checks)/verify-code-with-code-proof.mdx) を追加した。
* **Creation**: [clever-wasm の例で、Wasm 実行基盤を証明・仕様テスト・差分検査で確かめる](delivery/(advanced)/(checks)/verify-wasm-runtime-with-clever-wasm.mdx) を追加した。
* **Creation**: [UI Research で既存製品の根拠を集めてから、画面の設計を決める](web-app/(advanced)/(ui)/research-ui-before-implementation.mdx) を追加した。
* **Creation**: [Dylint で Rust のプロジェクト独自の決まりを検査する](delivery/(advanced)/(checks)/custom-rust-lints-with-dylint.mdx) を追加した。
* **Creation**: [撮影と画像差分を分け、reg-cli で見た目の回帰を検査する](delivery/(advanced)/(checks)/visual-regression-with-reg-cli.mdx) を追加した。
* **Update**: [配送や再送の設計を、TypeScript のモデルで全状態探索する](web-app/(advanced)/(server)/model-check-delivery-with-tla.mdx) に、導入例と用途、検査結果の読み方、ライセンスの注意点を追記した。

## 2026-12-25
* **Update**: 7 分類の手法を「基礎」と「応用」に分けた。記事の URL は変えていない。
* **Update**: サイドバーの 7 分類を折りたためるようにした。
* **Update**: ハーネス、Web アプリ、CI・配備・運用の 3 分類で、サイドバーに段を追加した。記事の URL は変えていない。
* **Creation**: [Stitch で Gemini に画面のたたき台を作らせる](web-app/(basics)/(ui)/rough-design-with-stitch.mdx) を追加した。
* **Creation**: [OpenSpec と AEL を Claude Code と併用して、要件と仕様を洗い出す](harness/(basics)/(verification)/requirements-with-openspec-and-ael.mdx) を追加した。
* **Update**: 技術の分野ごとの分類を、ハーネス、Web アプリ、モノレポなど作るものごとの分類に組み替えた。既存の記事 72 件を分類し直し、技術名の旧ディレクトリは廃止した。
* **Creation**: [やりたいこと 1 つに Agent を 1 つ割り当てる](harness/(basics)/(delegation)/one-agent-per-goal.mdx) を追加した。
* **Creation**: 各分類の先頭に置く「全体の構成」の記事 10 件を追加した。
* **Creation**: 「Web フロントエンド」にモダンな CSS の記事 2 件を追加した。
* **Creation**: 「Claude Code とエージェント」に 14 件を追加した。
* **Creation**: 「CI とリリース」に 9 件を追加した。
* **Creation**: 「開発環境」に 8 件を追加した。
* **Creation**: 「Rust とバックエンド」に 8 件を追加した。
* **Creation**: 「Tauri」に 6 件を追加した。
* **Creation**: [CLI と gh 拡張](cli/index.md) に 6 件を追加した。
* **Creation**: 「Web フロントエンド」に 8 件を追加した。
* **Creation**: 「Cloudflare とサーバーレス運用」に 6 件を追加した。
* **Creation**: 「記事・書籍・動画の制作」に 5 件を追加した。
* **Initialization**: OKF v0.3 の書き方に沿った bundle として目次と履歴を置いた。
