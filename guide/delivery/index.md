# CI・配備・運用の構成

検証、配備、公開、自前のサーバーをどうつなぐか。

## 全体の構成

* [検証から配備までのパイプラインの構成](pipeline-layout.mdx) - 検証コマンドを 1 つにまとめて手元・PR・配備で使い回し、必須チェックを 1 つに集約して、承認したコミットだけを配備する。roadmap-creator と zenn-book-studio を例にする。

## 基礎

最初に入れる土台。ほかの記事を知らなくても使える。

### 検証

* [差分から検査を選ぶときは、分類できない変更を全検査に回す]((basics)/(checks)/fail-closed-change-detection.mdx) - 変更ファイルで CI の範囲を絞りつつ、未知のファイルや差分の取得失敗では全検査に倒して見落としを防ぐ分類の書き方。
* [ジョブを差分で間引き、必須チェックは集約ジョブ 1 つにまとめる]((basics)/(checks)/aggregate-required-check.mdx) - ワークフローは必ず起動させ、変更に関係するジョブだけを動かし、最後の集約ジョブだけをブランチ保護の必須チェックにする構成。

### 配備と公開

* [CI に通ったコミットそのものを workflow_run でデプロイする]((basics)/(release)/deploy-verified-commit.mdx) - CI の完了を受けて起動し、検査したコミットの SHA をチェックアウトして、途中で取り消さずに本番へ出すデプロイの組み方。

### 道具と権限の固定

* [actions.lock で GitHub Actions の依存を固定し、CI で検証する]((basics)/(pinning)/actions-lockfile.mdx) - gh-actions-lock でワークフローが使う Action を lockfile に固定し、未固定のものがあれば CI を落とす。Dependabot の更新には自動で追従させる。

## 応用

土台の上に足す手法と、特定の条件や道具が要る手法。

### 検証

* [Git のツリーハッシュをキーにして、成功済みの検査を再実行しない]((advanced)/(checks)/reuse-successful-checks.mdx) - 同じ中身と同じ実行環境で一度成功した検査を actions/cache の目印で見分け、重い手順を飛ばす方法。
* [Rust の検査を費用で分け、軽いものは PR、重いものは定期実行に置く]((advanced)/(checks)/layered-rust-quality.mdx) - reusable workflow の入力で検査の深さを切り替え、fmt から Kani、Miri、mutation testing までを 1 つの定義で扱う構成。
* [Dylint で Rust のプロジェクト独自の決まりを検査する]((advanced)/(checks)/custom-rust-lints-with-dylint.mdx) - Clippy では足りない禁止 API や層の依存などを独自 lint にし、nightly とライブラリを固定して、違反を CI で検出する。
* [撮影と画像差分を分け、reg-cli で見た目の回帰を検査する]((advanced)/(checks)/visual-regression-with-reg-cli.mdx) - Playwright などで撮った現在の画像と承認済みの基準画像を比較し、HTML・JSON・JUnit に差分を残して、意図しない画面の変化を CI で止める。
* [Web サステナビリティを性能予算と品質ゲートで検証する]((advanced)/(checks)/sustainability-quality-gates.mdx) - 転送量・Core Web Vitals・操作性・排出量推計を分け、同じ条件の計測と継続改善を CI と Agent の検証に組み込む。
* [clever-wasm の例で、Wasm 実行基盤を証明・仕様テスト・差分検査で確かめる]((advanced)/(checks)/verify-wasm-runtime-with-clever-wasm.mdx) - CleverLang 製の validator、fuel 付き VM、JIT、AOT-to-C を例に、形式証明の対象と未検証部分を区別し、同じ Wasm を複数の実行方式で照合する。
* [Code Proof と Lean 4 で、実コードの反例探索と証明を分けて進める]((advanced)/(checks)/verify-code-with-code-proof.mdx) - breeze・flight・cert の検証レーンを使い分け、仕様・前提・反例の再現・証明の信頼境界を開発と CI に取り込む。
* [TanStack Oracles で独立したモデルから実装の振る舞いを検証する]((advanced)/(checks)/verify-behavior-with-tanstack-oracles.mdx) - 操作履歴をモデルと実装に適用して観測を比較し、仕様・到達範囲・テスト自体の不備を調べる。
* [ローカルファースト検証で CI を必要な品質ゲートに絞る]((advanced)/(checks)/local-first-ci-minimal.mdx) - 手元とCIの検証を同じ入口にし、重い検査を移動してもマージ候補の安全性を失わないようにする。
* [declscope で Go の同一パッケージ内にも設計境界を設ける]((advanced)/(checks)/enforce-go-boundaries-with-declscope.mdx) - ファイル内の宣言の共有範囲を静的解析で制御し、Agentが意図せず内部実装に依存する問題を防ぐ。
* [Cloudflare security-audit-skill でセキュリティレビューを構造化する]((advanced)/(checks)/review-security-with-cloudflare-audit-skill.mdx) - リポジトリの権限境界と脅威モデルを基準に、独立した検証・差分レビュー・増分監査を使い分ける。

### 配備と公開

* [配布物を空の環境にインストールして確かめ、その現物を公開する]((advanced)/(release)/verify-packed-artifact.mdx) - npm の tarball や CLI のバイナリを利用者と同じ手順で入れて動かし、検査に通ったファイルそのものを公開する方法。
* [空のソースで依存だけを先にビルドし、Rust のコンテナビルドを速くする]((advanced)/(release)/container-dependency-layer.mdx) - Cargo.toml と空の main.rs で依存クレートをコンパイルする層を作り、アプリのコードを変えても依存を再ビルドしないようにする。
* [mold で Rust のリンク工程を高速化する]((advanced)/(release)/speed-up-rust-linking-with-mold.mdx) - コンパイラを変えずにリンカを切り替え、Linuxを中心に再ビルド時間・互換性・配布物を検証する。
* [Forge で Rust のコード生成とワークツリー間ビルドキャッシュを検討する]((advanced)/(release)/speed-up-rust-builds-with-forge.mdx) - Cargo互換CLI、代替コード生成、共有ストアを個別に評価し、Agentの並行作業の待機時間と生成物の信頼性を両立する。

### 道具と権限の固定

* [Nix flake で、言語・DB・配布バイナリの版をまとめて固定する]((advanced)/(pinning)/nix-flake-pinned-tools.mdx) - devShell に Rust、Node.js、PostgreSQL と、ハッシュで固定した外部 CLI を入れ、Rust の版は rust-toolchain.toml から読む構成。
* [Issue と PR を GitHub Projects に自動で追加し、PR のコードは取得しない]((advanced)/(pinning)/sync-project-without-checking-out-pr.mdx) - pull_request_target で秘密情報を使うワークフローを、既定ブランチの設定ファイル 1 つだけの取得と、日次の取りこぼし回収で組む。
* [gh secure で GitHub リポジトリのセキュリティ設定を点検する]((advanced)/(pinning)/harden-github-repository-with-gh-secure.mdx) - コードの検査と別にリポジトリ設定を監査し、既存のrulesetと必要権限を確認して段階的に変更する。

### 運用

* [セルフホストのアプリ群を、1 つの Postgres にロールと DB を分けて同居させる]((advanced)/(operations)/self-hosted-apps-on-one-postgres.mdx) - Docker Compose で複数の OSS を動かすとき、Postgres は 1 つにまとめ、初回起動のスクリプトでアプリごとのロールと論理 DB を作る。
