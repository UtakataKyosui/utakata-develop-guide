# AI Agent 開発環境を構築する

AI Agent を使った開発のために、要件・固定された環境・実装と検証・配備を1つの流れとして整える。初めて読む場合はここから始め、作るものに対応したコースに進む。詳細な手法や実例は既存の分類を参照する。

## 全体の構成

* [AI Agent と開発するための環境の全体像](agent-ready-environment-layout.mdx) - 人と Agent が同じ手順で構築・実行・検証できる開発環境を設計し、目的別の最小構成と拡張の順番を決める。

## 基礎

* [共通環境を固定し、Agent が自分で動作確認できるようにする]((basics)/bootstrap-reproducible-environment.mdx) - バージョン、依存、構築手順、検証コマンド、権限、ローカルデータを共通化する。
* [Agent の指示・Skill・MCP・hook・検証を役割で設定する]((basics)/configure-agent-harness.mdx) - 複数の Agent で共有する正本と、権限、仕様、作業分担を整備して安全に自律開発できるようにする。
* [TypeScript で Web アプリの開発環境を作る]((basics)/typescript-web-start.mdx) - React/Vite を入口に、設計、型、契約、業務処理、UI検証、配備までを順に組み立てる。
* [Web の画面を Tauri でネイティブアプリにする]((basics)/web-to-tauri-start.mdx) - 同じ TypeScript UI を維持しながら Rust 側の機能、型付きIPC、端末権限とOS別配布を追加する。
* [Go で API バックエンドを立ち上げる]((basics)/go-backend-start.mdx) - 標準ライブラリを出発点に、API契約、テスト可能な処理、DB、CI、観測性を構築する。
* [Rust で API バックエンドを立ち上げる]((basics)/rust-backend-start.mdx) - Axum、Tokio、Cargoを出発点に、ドメイン型、エラー境界、DB/API契約、段階的なRust品質検査を整える。

## 応用

* [開発段階とリスクから専門ツールと Agent Skill を選ぶ]((advanced)/choose-verification-tools.mdx) - 調査、設計、検証、Wasm/GPU、リリースを目的別に整理し、必要性のないツールを必須化しない。
