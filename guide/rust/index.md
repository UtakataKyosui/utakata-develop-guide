# Rust とバックエンド

* [OpenAPI のスナップショットをコミットし、テストで古さを検出する](openapi-snapshot-test.mdx) - ハンドラーから生成した OpenAPI をリポジトリに置き、コードと食い違ったら通常のテストを失敗させて、フロントの生成コードが古くなるのを防ぐ。
* [derive と inventory で Rust の型を集め、TypeScript の型と Zod を生成する](derive-and-inventory-typescript.mdx) - GearMesh は derive マクロで型の情報を inventory に登録し、型の一覧を手で書かずに Branded Type と Zod スキーマまで書き出す。
* [Protobuf の生成型をアダプターに閉じ込め、復号と同時に検証する](protocol-adapter.mdx) - 生成型を 1 つのモジュールの外へ出さず、受け取ったバイト列を検証済みのドメイン型に変えてから渡す。
* [フレームワークのエラー応答をミドルウェアで RFC 9457 にそろえる](problem-details-middleware.mdx) - Loco が返すエラー本文は差し替えられないため、ルーター全体を 1 つのミドルウェアで包み、/api/ 以下の 4xx と 5xx を application/problem+json に変換する。
* [空のソースで依存だけを先にビルドし、Rust のコンテナビルドを速くする](container-dependency-layer.mdx) - Cargo.toml と空の main.rs で依存クレートをコンパイルする層を作り、アプリのコードを変えても依存を再ビルドしないようにする。
* [条件付き UPDATE の件数で状態遷移を判定し、副作用を 1 回だけ起こす](conditional-update-transition.mdx) - 「未完了なら完了にする」更新の件数が 1 のときだけ在庫を減らし、同時実行や二重送信でも在庫が二重に減らないようにする。
* [Verus の証明と出荷コードが同じ本文であることを CI で確かめる](verus-proof-sync.mdx) - 証明用ファイルと本体の関数を目印のコメントで対応させ、本文と定数が一致しなければ証明を走らせる前に失敗させる。
* [配送や再送の設計を、TypeScript のモデルで全状態探索する](model-check-delivery-with-tla.mdx) - メッセージの消失・再送・重複を小さなモデルに書き、tla-ts で起こりうる順序をすべて試して不変条件を確かめる。
