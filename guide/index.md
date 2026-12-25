---
okf_version: "0.3"
title: "Utakata Develop Guide"
description: "UtakataKyosui の個人開発リポジトリと、そこで実際に使っているテクニックを Open Knowledge Format でまとめたガイド。"
---

UtakataKyosui が個人開発で使っているテクニックを、公開リポジトリのコードを読んでまとめた。1 ページに 1 つの手法を書き、出典には読んだ時点のコミットへのリンクを付けている。非公開のリポジトリと fork は対象にしていない。

## CI とリリース

* [ジョブを差分で間引き、必須チェックは集約ジョブ 1 つにまとめる](ci/aggregate-required-check.mdx) - ワークフローは必ず起動させ、変更に関係するジョブだけを動かし、最後の集約ジョブだけをブランチ保護の必須チェックにする構成。
* [差分から検査を選ぶときは、分類できない変更を全検査に回す](ci/fail-closed-change-detection.mdx) - 変更ファイルで CI の範囲を絞りつつ、未知のファイルや差分の取得失敗では全検査に倒して見落としを防ぐ分類の書き方。
* [actions.lock で GitHub Actions の依存を固定し、CI で検証する](ci/actions-lockfile.mdx) - gh-actions-lock でワークフローが使う Action を lockfile に固定し、未固定のものがあれば CI を落とす。Dependabot の更新には自動で追従させる。
* [Git のツリーハッシュをキーにして、成功済みの検査を再実行しない](ci/reuse-successful-checks.mdx) - 同じ中身と同じ実行環境で一度成功した検査を actions/cache の目印で見分け、重い手順を飛ばす方法。
* [CI に通ったコミットそのものを workflow_run でデプロイする](ci/deploy-verified-commit.mdx) - CI の完了を受けて起動し、検査したコミットの SHA をチェックアウトして、途中で取り消さずに本番へ出すデプロイの組み方。
* [配布物を空の環境にインストールして確かめ、その現物を公開する](ci/verify-packed-artifact.mdx) - npm の tarball や CLI のバイナリを利用者と同じ手順で入れて動かし、検査に通ったファイルそのものを公開する方法。
* [Rust の検査を費用で分け、軽いものは PR、重いものは定期実行に置く](ci/layered-rust-quality.mdx) - reusable workflow の入力で検査の深さを切り替え、fmt から Kani、Miri、mutation testing までを 1 つの定義で扱う構成。
* [生成物を作り直し、差分が出たら CI を落とす](ci/generated-code-drift.mdx) - OpenAPI クライアントや Tauri の型定義をコミットしつつ、更新し忘れを CI で見つける方法。未追跡のファイルも検査する。
* [Issue と PR を GitHub Projects に自動で追加し、PR のコードは取得しない](ci/sync-project-without-checking-out-pr.mdx) - pull_request_target で秘密情報を使うワークフローを、既定ブランチの設定ファイル 1 つだけの取得と、日次の取りこぼし回収で組む。

## 開発環境

* [Vite+ で lint・整形・型検査・テスト・コミット前検査を 1 つの設定にまとめる](dev-environment/vite-plus-toolchain.mdx) - vite.config.ts に fmt、lint、staged、test を集め、vp コマンドで動かす構成。型情報つき lint と pre-commit も同じファイルで決める。
* [パッケージの依存の向きを lint で強制する](dev-environment/package-boundary-lint.mdx) - no-restricted-imports をディレクトリごとに切り替え、domain から UI、UI からルーティングやサーバーへの参照を禁止する方法。
* [Git フックは速さで分け、pre-commit は変更ファイル、pre-push は型とテストにする](dev-environment/staged-git-hooks.mdx) - lefthook で、コミット時は触ったファイルの整形だけ、push 時は型検査と差分に関係する Rust の検査を動かす分け方。
* [pnpm-workspace.yaml に、依存のインストール時の決まりを書く](dev-environment/pnpm-install-policy.mdx) - ビルドスクリプトの許可、公開直後の版を避ける待機期間の例外、推移的依存の最低版を 1 ファイルで管理する書き方。
* [Dev Container をコーディングエージェントの作業場所にする](dev-environment/devcontainer-agent-sandbox.mdx) - 認証情報を名前付きボリュームに分け、権限を落としたコンテナで Claude Code や Codex を動かす構成と、2025 年からの使い方の変化。
* [Nix flake で、言語・DB・配布バイナリの版をまとめて固定する](dev-environment/nix-flake-pinned-tools.mdx) - devShell に Rust、Node.js、PostgreSQL と、ハッシュで固定した外部 CLI を入れ、Rust の版は rust-toolchain.toml から読む構成。
* [moon でタスクの依存関係を持ち、人と CI とエージェントの入口を揃える](dev-environment/moon-task-graph.mdx) - Turborepo から移したときの設定の対応と、検査をまとめた qualities プロジェクトを moon run で呼ぶ使い方。
* [セルフホストのアプリ群を、1 つの Postgres にロールと DB を分けて同居させる](dev-environment/self-hosted-apps-on-one-postgres.mdx) - Docker Compose で複数の OSS を動かすとき、Postgres は 1 つにまとめ、初回起動のスクリプトでアプリごとのロールと論理 DB を作る。
