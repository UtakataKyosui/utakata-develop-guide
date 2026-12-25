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

## Rust とバックエンド

* [OpenAPI のスナップショットをコミットし、テストで古さを検出する](rust/openapi-snapshot-test.mdx) - ハンドラーから生成した OpenAPI をリポジトリに置き、コードと食い違ったら通常のテストを失敗させて、フロントの生成コードが古くなるのを防ぐ。
* [derive と inventory で Rust の型を集め、TypeScript の型と Zod を生成する](rust/derive-and-inventory-typescript.mdx) - GearMesh は derive マクロで型の情報を inventory に登録し、型の一覧を手で書かずに Branded Type と Zod スキーマまで書き出す。
* [Protobuf の生成型をアダプターに閉じ込め、復号と同時に検証する](rust/protocol-adapter.mdx) - 生成型を 1 つのモジュールの外へ出さず、受け取ったバイト列を検証済みのドメイン型に変えてから渡す。
* [フレームワークのエラー応答をミドルウェアで RFC 9457 にそろえる](rust/problem-details-middleware.mdx) - Loco が返すエラー本文は差し替えられないため、ルーター全体を 1 つのミドルウェアで包み、/api/ 以下の 4xx と 5xx を application/problem+json に変換する。
* [空のソースで依存だけを先にビルドし、Rust のコンテナビルドを速くする](rust/container-dependency-layer.mdx) - Cargo.toml と空の main.rs で依存クレートをコンパイルする層を作り、アプリのコードを変えても依存を再ビルドしないようにする。
* [条件付き UPDATE の件数で状態遷移を判定し、副作用を 1 回だけ起こす](rust/conditional-update-transition.mdx) - 「未完了なら完了にする」更新の件数が 1 のときだけ在庫を減らし、同時実行や二重送信でも在庫が二重に減らないようにする。
* [Verus の証明と出荷コードが同じ本文であることを CI で確かめる](rust/verus-proof-sync.mdx) - 証明用ファイルと本体の関数を目印のコメントで対応させ、本文と定数が一致しなければ証明を走らせる前に失敗させる。
* [配送や再送の設計を、TypeScript のモデルで全状態探索する](rust/model-check-delivery-with-tla.mdx) - メッセージの消失・再送・重複を小さなモデルに書き、tla-ts で起こりうる順序をすべて試して不変条件を確かめる。

## Tauri

* [tauri-specta の bindings.ts をコミットし、古くなったら CI で落とす](tauri/generated-bindings-drift-check.mdx) - Rust のコマンド定義から TypeScript を生成し、再生成した結果との差分をテストか git diff で検査して、登録漏れや更新忘れを防ぐ。
* [ロジックを Tauri に依存しないクレートに分け、コマンドは薄くする](tauri/core-crate-without-tauri.mdx) - ドメインの処理を Tauri 非依存のクレートに置き、コマンドは State の取り出しと呼び出しだけにして、ウィンドウなしでテストできるようにする。
* [同じ JSON を Rust と TypeScript のテストで読み、IPC の形をそろえる](tauri/ipc-contract-shared-fixtures.mdx) - IPC の要求・応答・イベント・エラーを JSON の fixture にし、Rust の DTO と TypeScript の型の両方のテストで読んで、ずれを検出する。
* [設定を読んでからウィンドウを作り、起動時のテーマのちらつきをなくす](tauri/theme-before-first-paint.mdx) - ウィンドウを tauri.conf.json で作らず setup の中で作り、保存済みのテーマを初期化スクリプトで最初の描画より前に適用する。
* [Android のアラームを保存しておき、再起動後に登録し直す](tauri/android-alarm-survives-reboot.mdx) - AlarmManager の登録は端末の再起動で消えるため、内容を SharedPreferences に保存し、起動完了の通知を受けて次の発火時刻を計算し直す。
* [invoke の失敗を種類ごとの型に分け、確信のないものは unknown にする](tauri/classify-ipc-rejections.mdx) - tauri-invoke-binding は invoke の例外を判別可能な型に変え、Rust のエラーと通信層の失敗を分け、根拠の弱い判定を区別して書いている。

## CLI と gh 拡張

* [CLI から親シェルのディレクトリを移動させる](cli/shell-integration-cd.mdx) - 子プロセスは親シェルの作業ディレクトリを変えられないため、移動先を目印付きで出力し、init で配るシェル関数が読んで cd する。
* [終了コードとエラーコードを決め、JSON で次の手まで返す](cli/structured-errors-and-exit-codes.mdx) - エラーを 1 つの型に集め、終了コード、機械可読な理由、再試行の可否、次に打つコマンドを人向けと JSON の両方で出す。
* [読むだけの計画と、変更する実行を関数で分ける](cli/plan-then-apply.mdx) - 変更の内容を先に計算し、書き込みは最後の 1 段に集めることで、dry-run と本番で同じ判定を使い、途中で失敗しても壊れにくくする。
* [git を子プロセスで呼ぶときに、環境・時間・出力量を縛る](cli/hardened-subprocess.mdx) - 継承した GIT_ 変数、認証の入力待ち、終わらない処理、大きすぎる出力を 1 つの実行関数でまとめて防ぐ。
* [gh 拡張を、タグの push だけで各 OS 向けに配布する](cli/gh-extension-release.mdx) - Go の拡張は cli/gh-extension-precompile に任せ、それ以外の言語では gh が探す名前のバイナリをリリースに添付する。
* [コマンドの置き換えで、許可の判定を緩めない](cli/rewrite-without-relaxing-policy.mdx) - axvern は ls を eza に変えるような置き換えを、完全に理解できた引数だけに限り、元と置き換え後の両方を判定して厳しいほうを採る。
