---
okf_version: "0.3"
title: "Utakata Develop Guide"
description: "AI Agent と人が同じ環境で開発・検証できるよう、目的別の環境構築手順と実践的な技術を Open Knowledge Format でまとめたガイド。"
---

UtakataKyosui が個人開発で使っている構成を、作るものごとにまとめた。各分類の先頭にある「全体の構成」で、置き場所、依存の向き、選んだ理由を説明し、その下に部品になる手法を「基礎」と「応用」に分けて 1 ページずつ並べている。初めて読むなら、全体の構成、基礎、応用の順に進むとよい。

公開リポジトリのコードを読んで書き、出典には読んだ時点のコミットへのリンクを付けている。非公開のリポジトリと fork は対象にしていない。

## AI Agent 開発環境を構築する

AI Agent を使った開発のために、要件・固定された環境・実装と検証・配備を1つの流れとして整える。初めて読む場合はここから始め、作るものに対応したコースに進む。詳細な手法や実例は既存の分類を参照する。

* [AI Agent と開発するための環境の全体像](development-environment/agent-ready-environment-layout.mdx) - 人と Agent が同じ手順で構築・実行・検証できる開発環境を設計し、目的別の最小構成と拡張の順番を決める。
* [共通環境を固定し、Agent が自分で動作確認できるようにする](development-environment/(basics)/bootstrap-reproducible-environment.mdx) - バージョン、依存、構築手順、検証コマンド、権限、ローカルデータを共通化する。
* [Agent の指示・Skill・MCP・hook・検証を役割で設定する](development-environment/(basics)/configure-agent-harness.mdx) - 複数の Agent で共有する正本と、権限、仕様、作業分担を整備して安全に自律開発できるようにする。
* [TypeScript で Web アプリの開発環境を作る](development-environment/(basics)/typescript-web-start.mdx) - React/Vite を入口に、設計、型、契約、業務処理、UI検証、配備までを順に組み立てる。
* [Web の画面を Tauri でネイティブアプリにする](development-environment/(basics)/web-to-tauri-start.mdx) - 同じ TypeScript UI を維持しながら Rust 側の機能、型付きIPC、端末権限とOS別配布を追加する。
* [Go で API バックエンドを立ち上げる](development-environment/(basics)/go-backend-start.mdx) - 標準ライブラリを出発点に、API契約、テスト可能な処理、DB、CI、観測性を構築する。
* [Rust で API バックエンドを立ち上げる](development-environment/(basics)/rust-backend-start.mdx) - Axum、Tokio、Cargoを出発点に、ドメイン型、エラー境界、DB/API契約、段階的なRust品質検査を整える。
* [開発段階とリスクから専門ツールと Agent Skill を選ぶ](development-environment/(advanced)/choose-verification-tools.mdx) - 調査、設計、検証、Wasm/GPU、リリースを目的別に整理し、必要性のないツールを必須化しない。

## ハーネスの構成

コーディングエージェントに読ませるもの、止めるもの、確かめるものをどう配置するか。

### 全体の構成

* [リポジトリに置くハーネスの構成](harness/repository-harness-layout.mdx) - 指示、Skill、Mod、設計契約、検証コマンドを別々の場所に置き、エージェントに読ませるものと機械に止めさせるものを分ける。roadmap-creator の構成を例にする。
* [自作 Mod 集の構成](harness/mod-collection-layout.mdx) - Claude Code の Mod を 1 機能 1 プラグインに分け、共通コードは同梱コピーで配り、組み合わせを統合テストで確かめる。utakata-cc-mod の構成を例にする。

### 基礎

最初に入れる土台。ほかの記事を知らなくても使える。

#### 指示と隔離

* [AGENTS.md と .agents/skills を正本にして複数のエージェントで共有する](harness/(basics)/(instructions)/share-agent-instructions-across-tools.mdx) - 指示は AGENTS.md、Skill は .agents/skills に置き、Claude Code からは import とシンボリックリンクで読ませる。
* [Dev Container をコーディングエージェントの作業場所にする](harness/(basics)/(instructions)/devcontainer-agent-sandbox.mdx) - 認証情報を名前付きボリュームに分け、権限を落としたコンテナで Claude Code や Codex を動かす構成と、2025 年からの使い方の変化。

#### 操作への介入

* [gh pr create を PreToolUse hook で検査し、足りない項目を返す](harness/(basics)/(interventions)/block-gh-pr-create-until-body-is-complete.mdx) - PR を作る直前にテンプレートの見出し、スクリーンショット、秘密らしい文字列、ブランチを調べ、違反を全部まとめて返す。

#### 分担とモデルの選択

* [やりたいこと 1 つに Agent を 1 つ割り当てる](harness/(basics)/(delegation)/one-agent-per-goal.mdx) - Claude Code では、やりたいことごとに Agent を分ける。ほかの作業のコンテキストを混ぜず、目的を見失わせないための使い方と、それを支える自作 Mod。

#### 仕様と検証

* [OpenSpec と AEL を Claude Code と併用して、要件と仕様を洗い出す](harness/(basics)/(verification)/requirements-with-openspec-and-ael.mdx) - Issue を OpenSpec の要件とシナリオに広げ、壊れると困る約束だけを AEL に移す。書き写す途中で、決まっていないことと機械で守れないことが見つかる。
* [AEL の設計契約を編集時・コミット時・CI の 3 か所で検査する](harness/(basics)/(verification)/ael-contracts-in-three-gates.mdx) - コンポーネントの担当ファイルと禁止する依存を .ael/ に書き、Claude Code の hook、pre-commit、CI で同じ仕様を検査する。

### 応用

土台の上に足す手法と、特定の条件や道具が要る手法。

#### 操作への介入

* [修正依頼の中身が決まるまで編集を止める Mod](harness/(advanced)/(interventions)/block-edits-until-request-is-confirmed.mdx) - 修正依頼を受けたら編集ツールを拒否し、依頼文の引用つきで解釈を書かせるか利用者に質問させてから解禁する。
* [外部の内容を読んだあとだけ、危険な操作の許可を厳しくする](harness/(advanced)/(interventions)/taint-session-after-external-content.mdx) - Web や MCP から内容を取り込んだら印を付け、以後の設定変更や外部送信を要確認か拒否に切り替える。

#### 分担とモデルの選択

* [SubAgent のモデル選びは LLM に提案させ、リスク判定はローカルの規則で決める](harness/(advanced)/(delegation)/llm-suggests-rules-decide-routing.mdx) - 小さな決定モデルに model と effort を提案させ、認証・決済・削除などの高リスクな依頼は正規表現の規則で effort を引き上げる。
* [1 トークンの logprobs でローカル LLM を分類器にする](harness/(advanced)/(delegation)/single-token-logprobs-as-local-classifier.mdx) - 文章を生成させず、選択肢の頭文字 1 トークンの確率を読んで、はい・いいえや分類の答えを確率つきで得る。
* [Claude Agent SDK を GitHub Actions で役割別の権限に分けて動かす](harness/(advanced)/(delegation)/agent-sdk-on-actions-with-role-permissions.mdx) - 所有者のコメントだけで起動し、役割ごとの再利用ワークフローに GITHUB_TOKEN の権限と使えるツールを絞って渡す。

#### 仕様と検証

* [実装の前に、別のエージェントへテスト計画を審査させる](harness/(advanced)/(verification)/review-test-plan-before-implementation.mdx) - 書き込みもコマンド実行もできない審査役が、Issue の受け入れ条件とテスト計画を突き合わせ、合格するまで実装を始めない。
* [検証結果を作業ツリーの指紋に結び付けて「古い成功」を無効にする](harness/(advanced)/(verification)/tie-test-results-to-worktree-fingerprint.mdx) - テストを実行した時点の git の状態をハッシュにして残し、その後に変更があれば成功を未検証に戻す。
* [LLM のレビューを JSON で受け取り、検証に通ったものだけ PR に投稿する](harness/(advanced)/(verification)/validate-llm-review-before-posting.mdx) - レビューの出力を構造化し、修正案のないコメントや少なすぎる指摘を CLI が拒否してから GitHub に投稿する。
* [CLI がエージェントから使いやすいかを CI で検査する](harness/(advanced)/(verification)/test-cli-for-agent-friendliness-in-ci.mdx) - 終了コードの使い分け、非対話での完了、JSON 出力などを、実際に CLI を起動するシェルスクリプトで確かめる。

#### 記録と改善

* [Claude Code の失敗をテレメトリから拾い、指紋で重複を除いて Issue にする](harness/(advanced)/(improvement)/turn-agent-failures-into-deduplicated-issues.mdx) - 失敗イベントから時刻やパスを消してハッシュにし、Issue の本文に埋めて、同じ失敗の二重起票を防ぐ。
* [知見の記録を、道具を絞った専用 SubAgent に任せる](harness/(advanced)/(improvement)/record-knowledge-with-dedicated-subagent.mdx) - 会話から出た知見をバックグラウンドの SubAgent に渡し、秘密情報を伏せてから Notion に下書きとして残す。

## Web アプリの構成

画面、API の契約、サーバー、定期処理をどう分けてつなぐか。

### 全体の構成

* [画面と API を 1 つの Worker に載せる構成](web-app/single-worker-app-layout.mdx) - TanStack Start と Void で画面・API・DB を 1 つの Cloudflare Worker にまとめ、OpenAPI を境界にして内側を層に分ける。roadmap-creator の構成を例にする。
* [Rust のサーバーに React の画面を載せる構成](web-app/rust-server-with-inertia-layout.mdx) - Laravel for Rust と Inertia で、画面用の JSON API を作らずに React へデータを渡し、1 つのコンテナで配る。vercel-container-rust-backend-server の構成を例にする。

### 基礎

最初に入れる土台。ほかの記事を知らなくても使える。

#### 画面

* [Stitch で Gemini に画面のたたき台を作らせる](web-app/(basics)/(ui)/rough-design-with-stitch.mdx) - Google の Stitch に DESIGN.md と画面ごとの要件を渡し、Gemini に大まかなデザインを作らせる。出力は候補として扱い、色や寸法を書き出してから自分の部品で実装する。
* [Web Sustainability Guidelines を UI/UX の設計に取り入れる](web-app/(basics)/(ui)/sustainable-ui-ux-design.mdx) - WSG と Sustainable Web Design を参照し、目的達成までの負担、アクセシビリティ、転送量、端末負荷を設計時に評価する。
* [アクセシブルな名前の付け忘れを必須 Props と never で型エラーにする](web-app/(basics)/(ui)/accessible-props-with-never.mdx) - アイコンだけのボタンなど用途別の部品を作り、名前を必須の文字列に、紛らわしい属性を never にして、付け忘れを型検査で見つける。
* [modern-web-guidance をエージェントに引かせて CSS を書く](web-app/(basics)/(ui)/modern-css-with-modern-web-guidance.mdx) - Google Chrome などのチームが管理する CSS のガイドを検索・取得・照合の順で使わせ、対応ブラウザーの方針をリポジトリに書いて古い書き方とフォールバックの過不足を減らす。
* [レイヤー・詳細度 0・意味トークンで、上書きしやすい CSS を保つ](web-app/(basics)/(ui)/layered-css-with-low-specificity.mdx) - @layer で優先順位を宣言し、:where() で既定値の詳細度を 0 にして、色は意味トークン、並びはコンテナークエリーで切り替える。Utakata-UI の CSS を例に使う。

#### API の契約と型

* [OpenAPI から型・検証・クライアントを生成し、生成物の更新漏れを検査で止める](web-app/(basics)/(api)/openapi-contract-and-generated-code-check.mdx) - openapi.yaml を契約の原本にして Zod や API クライアントを生成し、コミットされた生成物と再生成の結果が違えば検査を失敗させる。
* [OpenAPI のスナップショットをコミットし、テストで古さを検出する](web-app/(basics)/(api)/openapi-snapshot-test.mdx) - ハンドラーから生成した OpenAPI をリポジトリに置き、コードと食い違ったら通常のテストを失敗させて、フロントの生成コードが古くなるのを防ぐ。

#### サーバーとドメイン

* [ドメインロジックを Result 型と注入した時計・ID で純粋に保つ](web-app/(basics)/(server)/domain-model-result-and-injected-context.mdx) - 失敗を例外ではなく Result で返し、現在時刻と ID の生成を引数で渡して、テストの結果が毎回同じになるドメインモデルを作る。
* [フレームワークのエラー応答をミドルウェアで RFC 9457 にそろえる](web-app/(basics)/(server)/problem-details-middleware.mdx) - Loco が返すエラー本文は差し替えられないため、ルーター全体を 1 つのミドルウェアで包み、/api/ 以下の 4xx と 5xx を application/problem+json に変換する。

### 応用

土台の上に足す手法と、特定の条件や道具が要る手法。

#### 画面

* [View Transitions とスムーススクロールを「動きを減らす」設定に追従させる](web-app/(advanced)/(ui)/motion-that-respects-reduced-motion.mdx) - ページ遷移の演出は CSS の View Transitions で、慣性スクロールは動的 import で足し、prefers-reduced-motion のときはどちらも止める。
* [WebMCP のツールを、画面を開いている間だけ登録する](web-app/(advanced)/(ui)/webmcp-tools-scoped-to-screen.mdx) - ブラウザーの WebMCP に登録するツールを AbortSignal で画面とログイン状態に結び付け、画面の操作と同じ検証・更新処理を使わせる。
* [公式対応のないフレームワークの組み合わせを、小さな Vite プラグインに閉じ込める](web-app/(advanced)/(ui)/bridge-unsupported-framework-with-vite-plugin.mdx) - Void と Solid 2.0 のつなぎを自作プラグインにまとめ、登録順・代役モジュール・ルートのひな形をアプリのコードから切り離す。
* [Chrome 拡張で、分割表示のタブだけ iframe の埋め込み制限を外す](web-app/(advanced)/(ui)/extension-split-view-with-session-rules.mdx) - declarativeNetRequest のセッションルールをタブ ID とサブフレームに絞り、普段の閲覧に影響を出さずに 2 つのページを並べる。
* [UI Research で既存製品の根拠を集めてから、画面の設計を決める](web-app/(advanced)/(ui)/research-ui-before-implementation.mdx) - 同じ観察項目で複数の UI を調べ、操作状態やアクセシビリティの根拠を揃え、推奨案と受け入れ条件を実装前に決める。
* [chibi の Rust/Wasm ランタイムで端末内日本語読み上げを組み立てる](web-app/(advanced)/(ui)/on-device-japanese-tts-with-chibi.mdx) - 読み・アクセント推定、音声合成、実行ランタイムを分離し、モデル配布とブラウザ推論を検証する。

#### API の契約と型

* [OpenAPI を領域ごとの断片で書き、共通部品を足して 1 つに結合する](web-app/(advanced)/(api)/merge-openapi-fragments-by-domain.mdx) - 領域別の YAML を原本にし、認証・ページング・エラー形式を結合スクリプトで足して、コード生成に渡す 1 ファイルを作る。
* [derive と inventory で Rust の型を集め、TypeScript の型と Zod を生成する](web-app/(advanced)/(api)/derive-and-inventory-typescript.mdx) - GearMesh は derive マクロで型の情報を inventory に登録し、型の一覧を手で書かずに Branded Type と Zod スキーマまで書き出す。
* [Protobuf の生成型をアダプターに閉じ込め、復号と同時に検証する](web-app/(advanced)/(api)/protocol-adapter.mdx) - 生成型を 1 つのモジュールの外へ出さず、受け取ったバイト列を検証済みのドメイン型に変えてから渡す。

#### サーバーとドメイン

* [条件付き UPDATE の件数で状態遷移を判定し、副作用を 1 回だけ起こす](web-app/(advanced)/(server)/conditional-update-transition.mdx) - 「未完了なら完了にする」更新の件数が 1 のときだけ在庫を減らし、同時実行や二重送信でも在庫が二重に減らないようにする。
* [Cloudflare Access の JWT を Worker でも検証し、設定漏れのときは閉じる](web-app/(advanced)/(server)/verify-access-jwt-fail-closed.mdx) - Access の手前の保護だけに頼らず、Worker 側で署名・発行者・対象を確かめ、必要な設定が 1 つでも欠けていれば 503 を返す。
* [Go のサーバーを Wasm にして Worker で動かし、状態は Durable Object に置く](web-app/(advanced)/(server)/go-wasm-worker-with-durable-object.mdx) - Go の HTTP ハンドラーをそのまま Wasm 化して薄い JavaScript から呼び、Durable Object で状態の読み書きを直列にし、配備前に Worker の大きさを測る。
* [Verus の証明と出荷コードが同じ本文であることを CI で確かめる](web-app/(advanced)/(server)/verus-proof-sync.mdx) - 証明用ファイルと本体の関数を目印のコメントで対応させ、本文と定数が一致しなければ証明を走らせる前に失敗させる。
* [配送や再送の設計を、TypeScript のモデルで全状態探索する](web-app/(advanced)/(server)/model-check-delivery-with-tla.mdx) - メッセージの消失・再送・重複を小さなモデルに書き、tla-ts で起こりうる順序をすべて試して不変条件を確かめる。
* [anyfiles と Magika でファイル内容を識別し、安全な処理境界を設ける](web-app/(advanced)/(server)/validate-file-content-with-anyfiles-magika.mdx) - ファイル形式の推定・対応機能・構造検証を分け、任意ファイル対応やメディア処理を安全に組み立てる。

#### 定期処理と外部連携

* [GitHub のデータを cron で KV に写し、ETag と D1 のリースで無駄と重複を減らす](web-app/(advanced)/(integrations)/snapshot-sync-with-etag-and-lease.mdx) - 表示時に外部 API を呼ばず定期同期のスナップショットを返し、条件付きリクエスト、同時実行の防止、失敗時の前回値の保持を組み合わせる。
* [D1 をリース付きの配送キューにして、定時通知の二重送信と取りこぼしを抑える](web-app/(advanced)/(integrations)/d1-as-delivery-queue.mdx) - 毎分の cron で通知の予定を D1 に作り、期限付きの取得、指数バックオフ、送信直前の再確認を経て Web Push を送る。
* [Notion API の再試行で、ページを二重に作らない](web-app/(advanced)/(integrations)/notion-api-retry-without-duplicates.mdx) - 読み取りは Retry-After に従って再試行し、ページ作成は再送せずに検索で結果を確かめ、分からないままなら止めて人に知らせる。

## モノレポの構成

複数のアプリやパッケージを 1 つのリポジトリでどう分け、境界と道具をどう揃えるか。

### 全体の構成

* [モノレポの構成の選び方](monorepo/choose-monorepo-layout.mdx) - 動かすもの、共有するもの、言語の数でモノレポの形を選ぶ。ルートをアプリにする形、apps と packages に分ける形、moon で束ねる形、Cargo workspace を実例で比べる。
* [npm に公開するパッケージを含むモノレポの構成](monorepo/publishable-packages-layout.mdx) - アプリと公開パッケージを同じリポジトリに置き、依存を一方向にして、固めた tarball を空のプロジェクトで試してから出す。zenn-book-studio の構成を例にする。

### 基礎

最初に入れる土台。ほかの記事を知らなくても使える。

* [パッケージの依存の向きを lint で強制する](monorepo/(basics)/package-boundary-lint.mdx) - no-restricted-imports をディレクトリごとに切り替え、domain から UI、UI からルーティングやサーバーへの参照を禁止する方法。
* [生成物を作り直し、差分が出たら CI を落とす](monorepo/(basics)/generated-code-drift.mdx) - OpenAPI クライアントや Tauri の型定義をコミットしつつ、更新し忘れを CI で見つける方法。未追跡のファイルも検査する。
* [Vite+ で lint・整形・型検査・テスト・コミット前検査を 1 つの設定にまとめる](monorepo/(basics)/vite-plus-toolchain.mdx) - vite.config.ts に fmt、lint、staged、test を集め、vp コマンドで動かす構成。型情報つき lint と pre-commit も同じファイルで決める。
* [Git フックは速さで分け、pre-commit は変更ファイル、pre-push は型とテストにする](monorepo/(basics)/staged-git-hooks.mdx) - lefthook で、コミット時は触ったファイルの整形だけ、push 時は型検査と差分に関係する Rust の検査を動かす分け方。

### 応用

土台の上に足す手法と、特定の条件や道具が要る手法。

* [moon でタスクの依存関係を持ち、人と CI とエージェントの入口を揃える](monorepo/(advanced)/moon-task-graph.mdx) - Turborepo から移したときの設定の対応と、検査をまとめた qualities プロジェクトを moon run で呼ぶ使い方。
* [pnpm-workspace.yaml に、依存のインストール時の決まりを書く](monorepo/(advanced)/pnpm-install-policy.mdx) - ビルドスクリプトの許可、公開直後の版を避ける待機期間の例外、推移的依存の最低版を 1 ファイルで管理する書き方。
* [Google Apps Script を TypeScript で書き、1 リポジトリから複数プロジェクトを配備する](monorepo/(advanced)/google-apps-script-multi-project-build.mdx) - Rolldown で 1 ファイルにまとめてトップレベル関数を自動生成し、node:vm で GAS と同じ読まれ方を試してから clasp で push する。

## デスクトップ・モバイルアプリの構成

React で作った画面を Tauri でどうネイティブ化し、Rust の処理との境界をどう守るか。

### 全体の構成

* [React で画面を作ってから Tauri でネイティブ化する構成](desktop-app/react-first-tauri-layout.mdx) - 先に React の画面をブラウザで動かし、あとから Tauri を足してデスクトップアプリにする。ネイティブの呼び出しを 1 か所に集め、重い処理は Tauri に依存しない crate に置く。

### 基礎

最初に入れる土台。ほかの記事を知らなくても使える。

* [ロジックを Tauri に依存しないクレートに分け、コマンドは薄くする](desktop-app/(basics)/core-crate-without-tauri.mdx) - ドメインの処理を Tauri 非依存のクレートに置き、コマンドは State の取り出しと呼び出しだけにして、ウィンドウなしでテストできるようにする。
* [tauri-specta の bindings.ts をコミットし、古くなったら CI で落とす](desktop-app/(basics)/generated-bindings-drift-check.mdx) - Rust のコマンド定義から TypeScript を生成し、再生成した結果との差分をテストか git diff で検査して、登録漏れや更新忘れを防ぐ。

### 応用

土台の上に足す手法と、特定の条件や道具が要る手法。

* [同じ JSON を Rust と TypeScript のテストで読み、IPC の形をそろえる](desktop-app/(advanced)/ipc-contract-shared-fixtures.mdx) - IPC の要求・応答・イベント・エラーを JSON の fixture にし、Rust の DTO と TypeScript の型の両方のテストで読んで、ずれを検出する。
* [invoke の失敗を種類ごとの型に分け、確信のないものは unknown にする](desktop-app/(advanced)/classify-ipc-rejections.mdx) - tauri-invoke-binding は invoke の例外を判別可能な型に変え、Rust のエラーと通信層の失敗を分け、根拠の弱い判定を区別して書いている。
* [設定を読んでからウィンドウを作り、起動時のテーマのちらつきをなくす](desktop-app/(advanced)/theme-before-first-paint.mdx) - ウィンドウを tauri.conf.json で作らず setup の中で作り、保存済みのテーマを初期化スクリプトで最初の描画より前に適用する。
* [Android のアラームを保存しておき、再起動後に登録し直す](desktop-app/(advanced)/android-alarm-survives-reboot.mdx) - AlarmManager の登録は端末の再起動で消えるため、内容を SharedPreferences に保存し、起動完了の通知を受けて次の発火時刻を計算し直す。

## CLI の構成

引数、判定、外部の呼び出しをどう分け、どう配るか。

### 全体の構成

* [入出力を外から渡す CLI の構成](cli/cli-layout-with-injected-io.mdx) - main で端末・API・現在のリポジトリを組み立てて渡し、解釈、設定、判定、適用をパッケージに分ける。gh-pj-synker の構成を例にし、小さな CLI の ryoiki と比べる。

### 基礎

最初に入れる土台。ほかの記事を知らなくても使える。

* [読むだけの計画と、変更する実行を関数で分ける](cli/(basics)/plan-then-apply.mdx) - 変更の内容を先に計算し、書き込みは最後の 1 段に集めることで、dry-run と本番で同じ判定を使い、途中で失敗しても壊れにくくする。
* [終了コードとエラーコードを決め、JSON で次の手まで返す](cli/(basics)/structured-errors-and-exit-codes.mdx) - エラーを 1 つの型に集め、終了コード、機械可読な理由、再試行の可否、次に打つコマンドを人向けと JSON の両方で出す。
* [gh 拡張を、タグの push だけで各 OS 向けに配布する](cli/(basics)/gh-extension-release.mdx) - Go の拡張は cli/gh-extension-precompile に任せ、それ以外の言語では gh が探す名前のバイナリをリリースに添付する。

### 応用

土台の上に足す手法と、特定の条件や道具が要る手法。

* [git を子プロセスで呼ぶときに、環境・時間・出力量を縛る](cli/(advanced)/hardened-subprocess.mdx) - 継承した GIT_ 変数、認証の入力待ち、終わらない処理、大きすぎる出力を 1 つの実行関数でまとめて防ぐ。
* [コマンドの置き換えで、許可の判定を緩めない](cli/(advanced)/rewrite-without-relaxing-policy.mdx) - axvern は ls を eza に変えるような置き換えを、完全に理解できた引数だけに限り、元と置き換え後の両方を判定して厳しいほうを採る。
* [CLI から親シェルのディレクトリを移動させる](cli/(advanced)/shell-integration-cd.mdx) - 子プロセスは親シェルの作業ディレクトリを変えられないため、移動先を目印付きで出力し、init で配るシェル関数が読んで cd する。

## CI・配備・運用の構成

検証、配備、公開、自前のサーバーをどうつなぐか。

### 全体の構成

* [検証から配備までのパイプラインの構成](delivery/pipeline-layout.mdx) - 検証コマンドを 1 つにまとめて手元・PR・配備で使い回し、必須チェックを 1 つに集約して、承認したコミットだけを配備する。roadmap-creator と zenn-book-studio を例にする。

### 基礎

最初に入れる土台。ほかの記事を知らなくても使える。

#### 検証

* [差分から検査を選ぶときは、分類できない変更を全検査に回す](delivery/(basics)/(checks)/fail-closed-change-detection.mdx) - 変更ファイルで CI の範囲を絞りつつ、未知のファイルや差分の取得失敗では全検査に倒して見落としを防ぐ分類の書き方。
* [ジョブを差分で間引き、必須チェックは集約ジョブ 1 つにまとめる](delivery/(basics)/(checks)/aggregate-required-check.mdx) - ワークフローは必ず起動させ、変更に関係するジョブだけを動かし、最後の集約ジョブだけをブランチ保護の必須チェックにする構成。

#### 配備と公開

* [CI に通ったコミットそのものを workflow_run でデプロイする](delivery/(basics)/(release)/deploy-verified-commit.mdx) - CI の完了を受けて起動し、検査したコミットの SHA をチェックアウトして、途中で取り消さずに本番へ出すデプロイの組み方。

#### 道具と権限の固定

* [actions.lock で GitHub Actions の依存を固定し、CI で検証する](delivery/(basics)/(pinning)/actions-lockfile.mdx) - gh-actions-lock でワークフローが使う Action を lockfile に固定し、未固定のものがあれば CI を落とす。Dependabot の更新には自動で追従させる。

### 応用

土台の上に足す手法と、特定の条件や道具が要る手法。

#### 検証

* [Git のツリーハッシュをキーにして、成功済みの検査を再実行しない](delivery/(advanced)/(checks)/reuse-successful-checks.mdx) - 同じ中身と同じ実行環境で一度成功した検査を actions/cache の目印で見分け、重い手順を飛ばす方法。
* [Rust の検査を費用で分け、軽いものは PR、重いものは定期実行に置く](delivery/(advanced)/(checks)/layered-rust-quality.mdx) - reusable workflow の入力で検査の深さを切り替え、fmt から Kani、Miri、mutation testing までを 1 つの定義で扱う構成。
* [Dylint で Rust のプロジェクト独自の決まりを検査する](delivery/(advanced)/(checks)/custom-rust-lints-with-dylint.mdx) - Clippy では足りない禁止 API や層の依存などを独自 lint にし、nightly とライブラリを固定して、違反を CI で検出する。
* [撮影と画像差分を分け、reg-cli で見た目の回帰を検査する](delivery/(advanced)/(checks)/visual-regression-with-reg-cli.mdx) - Playwright などで撮った現在の画像と承認済みの基準画像を比較し、HTML・JSON・JUnit に差分を残して、意図しない画面の変化を CI で止める。
* [Web サステナビリティを性能予算と品質ゲートで検証する](delivery/(advanced)/(checks)/sustainability-quality-gates.mdx) - 転送量・Core Web Vitals・操作性・排出量推計を分け、同じ条件の計測と継続改善を CI と Agent の検証に組み込む。
* [clever-wasm の例で、Wasm 実行基盤を証明・仕様テスト・差分検査で確かめる](delivery/(advanced)/(checks)/verify-wasm-runtime-with-clever-wasm.mdx) - CleverLang 製の validator、fuel 付き VM、JIT、AOT-to-C を例に、形式証明の対象と未検証部分を区別し、同じ Wasm を複数の実行方式で照合する。
* [Code Proof と Lean 4 で、実コードの反例探索と証明を分けて進める](delivery/(advanced)/(checks)/verify-code-with-code-proof.mdx) - breeze・flight・cert の検証レーンを使い分け、仕様・前提・反例の再現・証明の信頼境界を開発と CI に取り込む。
* [TanStack Oracles で独立したモデルから実装の振る舞いを検証する](delivery/(advanced)/(checks)/verify-behavior-with-tanstack-oracles.mdx) - 操作履歴をモデルと実装に適用して観測を比較し、仕様・到達範囲・テスト自体の不備を調べる。
* [ローカルファースト検証で CI を必要な品質ゲートに絞る](delivery/(advanced)/(checks)/local-first-ci-minimal.mdx) - 手元とCIの検証を同じ入口にし、重い検査を移動してもマージ候補の安全性を失わないようにする。
* [declscope で Go の同一パッケージ内にも設計境界を設ける](delivery/(advanced)/(checks)/enforce-go-boundaries-with-declscope.mdx) - ファイル内の宣言の共有範囲を静的解析で制御し、Agentが意図せず内部実装に依存する問題を防ぐ。
* [Cloudflare security-audit-skill でセキュリティレビューを構造化する](delivery/(advanced)/(checks)/review-security-with-cloudflare-audit-skill.mdx) - リポジトリの権限境界と脅威モデルを基準に、独立した検証・差分レビュー・増分監査を使い分ける。

#### 配備と公開

* [配布物を空の環境にインストールして確かめ、その現物を公開する](delivery/(advanced)/(release)/verify-packed-artifact.mdx) - npm の tarball や CLI のバイナリを利用者と同じ手順で入れて動かし、検査に通ったファイルそのものを公開する方法。
* [空のソースで依存だけを先にビルドし、Rust のコンテナビルドを速くする](delivery/(advanced)/(release)/container-dependency-layer.mdx) - Cargo.toml と空の main.rs で依存クレートをコンパイルする層を作り、アプリのコードを変えても依存を再ビルドしないようにする。
* [mold で Rust のリンク工程を高速化する](delivery/(advanced)/(release)/speed-up-rust-linking-with-mold.mdx) - コンパイラを変えずにリンカを切り替え、Linuxを中心に再ビルド時間・互換性・配布物を検証する。
* [Forge で Rust のコード生成とワークツリー間ビルドキャッシュを検討する](delivery/(advanced)/(release)/speed-up-rust-builds-with-forge.mdx) - Cargo互換CLI、代替コード生成、共有ストアを個別に評価し、Agentの並行作業の待機時間と生成物の信頼性を両立する。

#### 道具と権限の固定

* [Nix flake で、言語・DB・配布バイナリの版をまとめて固定する](delivery/(advanced)/(pinning)/nix-flake-pinned-tools.mdx) - devShell に Rust、Node.js、PostgreSQL と、ハッシュで固定した外部 CLI を入れ、Rust の版は rust-toolchain.toml から読む構成。
* [Issue と PR を GitHub Projects に自動で追加し、PR のコードは取得しない](delivery/(advanced)/(pinning)/sync-project-without-checking-out-pr.mdx) - pull_request_target で秘密情報を使うワークフローを、既定ブランチの設定ファイル 1 つだけの取得と、日次の取りこぼし回収で組む。
* [gh secure で GitHub リポジトリのセキュリティ設定を点検する](delivery/(advanced)/(pinning)/harden-github-repository-with-gh-secure.mdx) - コードの検査と別にリポジトリ設定を監査し、既存のrulesetと必要権限を確認して段階的に変更する。

#### 運用

* [セルフホストのアプリ群を、1 つの Postgres にロールと DB を分けて同居させる](delivery/(advanced)/(operations)/self-hosted-apps-on-one-postgres.mdx) - Docker Compose で複数の OSS を動かすとき、Postgres は 1 つにまとめ、初回起動のスクリプトでアプリごとのロールと論理 DB を作る。

## 記事・書籍・動画の構成

原稿や素材と、出力を作る仕組みをどう分けるか。

### 全体の構成

* [原稿と組版を分ける出版の構成](publishing/manuscript-and-renderer-layout.mdx) - 原稿は公開先の形式のまま別のリポジトリに置き、組版側は読むだけにして PDF を作る。TechBooks と zenn-book-studio の構成を例にする。

### 基礎

最初に入れる土台。ほかの記事を知らなくても使える。

* [AI や WYSIWYG に渡す前に、独自記法を目印に置き換えて守る](publishing/(basics)/protect-notation-before-rewrite.mdx) - Zenn の独自記法を一意な ID 入りのコードブロックに退避し、編集後に 1 件ずつ元へ戻して、欠けや重複があれば結果を受け取らない。
* [Zenn の原稿を書き換えずに、印刷用の PDF を組版する](publishing/(basics)/zenn-source-to-print-pdf.mdx) - 原稿リポジトリと組版リポジトリを分け、Zenn 独自記法を印刷向けの見た目に写し、ブラウザー版では Typst の Wasm を分割して配信する。

### 応用

土台の上に足す手法と、特定の条件や道具が要る手法。

* [文章の自動修正を、位置を保つマスクと再解析の繰り返しで安全にする](publishing/(advanced)/safe-autofix-for-prose.mdx) - コードや数式を同じ長さの空白に置き換えて複数の linter に渡し、衝突する修正は適用せず、結果が落ち着くまで解析をやり直す。
* [Notion を CMS にした静的サイトで、API クライアントを包んで変換と差分取得を足す](publishing/(advanced)/notion-as-cms-for-static-site.mdx) - Blume に渡す Notion クライアントの一部のメソッドだけを差し替え、未対応ブロックの変換と、更新のないページの本文取得の省略を行う。
* [Remotion の動画を、場面のデータと 1 つの部品から組み立てる](publishing/(advanced)/scene-data-driven-remotion-video.mdx) - 場面の文言と色を配列に、挿絵を共通座標の SVG に置き、同じ部品を Sequence で並べて紹介動画を作る。
