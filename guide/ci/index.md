# CI とリリース

* [ジョブを差分で間引き、必須チェックは集約ジョブ 1 つにまとめる](aggregate-required-check.mdx) - ワークフローは必ず起動させ、変更に関係するジョブだけを動かし、最後の集約ジョブだけをブランチ保護の必須チェックにする構成。
* [差分から検査を選ぶときは、分類できない変更を全検査に回す](fail-closed-change-detection.mdx) - 変更ファイルで CI の範囲を絞りつつ、未知のファイルや差分の取得失敗では全検査に倒して見落としを防ぐ分類の書き方。
* [actions.lock で GitHub Actions の依存を固定し、CI で検証する](actions-lockfile.mdx) - gh-actions-lock でワークフローが使う Action を lockfile に固定し、未固定のものがあれば CI を落とす。Dependabot の更新には自動で追従させる。
* [Git のツリーハッシュをキーにして、成功済みの検査を再実行しない](reuse-successful-checks.mdx) - 同じ中身と同じ実行環境で一度成功した検査を actions/cache の目印で見分け、重い手順を飛ばす方法。
* [CI に通ったコミットそのものを workflow_run でデプロイする](deploy-verified-commit.mdx) - CI の完了を受けて起動し、検査したコミットの SHA をチェックアウトして、途中で取り消さずに本番へ出すデプロイの組み方。
* [配布物を空の環境にインストールして確かめ、その現物を公開する](verify-packed-artifact.mdx) - npm の tarball や CLI のバイナリを利用者と同じ手順で入れて動かし、検査に通ったファイルそのものを公開する方法。
* [Rust の検査を費用で分け、軽いものは PR、重いものは定期実行に置く](layered-rust-quality.mdx) - reusable workflow の入力で検査の深さを切り替え、fmt から Kani、Miri、mutation testing までを 1 つの定義で扱う構成。
* [生成物を作り直し、差分が出たら CI を落とす](generated-code-drift.mdx) - OpenAPI クライアントや Tauri の型定義をコミットしつつ、更新し忘れを CI で見つける方法。未追跡のファイルも検査する。
* [Issue と PR を GitHub Projects に自動で追加し、PR のコードは取得しない](sync-project-without-checking-out-pr.mdx) - pull_request_target で秘密情報を使うワークフローを、既定ブランチの設定ファイル 1 つだけの取得と、日次の取りこぼし回収で組む。
