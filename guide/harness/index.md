# ハーネスの構成

コーディングエージェントに読ませるもの、止めるもの、確かめるものをどう配置するか。

## 全体の構成

* [リポジトリに置くハーネスの構成](repository-harness-layout.mdx) - 指示、Skill、Mod、設計契約、検証コマンドを別々の場所に置き、エージェントに読ませるものと機械に止めさせるものを分ける。roadmap-creator の構成を例にする。
* [自作 Mod 集の構成](mod-collection-layout.mdx) - Claude Code の Mod を 1 機能 1 プラグインに分け、共通コードは同梱コピーで配り、組み合わせを統合テストで確かめる。utakata-cc-mod の構成を例にする。

## 基礎

最初に入れる土台。ほかの記事を知らなくても使える。

### 指示と隔離

* [AGENTS.md と .agents/skills を正本にして複数のエージェントで共有する]((basics)/(instructions)/share-agent-instructions-across-tools.mdx) - 指示は AGENTS.md、Skill は .agents/skills に置き、Claude Code からは import とシンボリックリンクで読ませる。
* [Dev Container をコーディングエージェントの作業場所にする]((basics)/(instructions)/devcontainer-agent-sandbox.mdx) - 認証情報を名前付きボリュームに分け、権限を落としたコンテナで Claude Code や Codex を動かす構成と、2025 年からの使い方の変化。

### 操作への介入

* [gh pr create を PreToolUse hook で検査し、足りない項目を返す]((basics)/(interventions)/block-gh-pr-create-until-body-is-complete.mdx) - PR を作る直前にテンプレートの見出し、スクリーンショット、秘密らしい文字列、ブランチを調べ、違反を全部まとめて返す。

### 分担とモデルの選択

* [やりたいこと 1 つに Agent を 1 つ割り当てる]((basics)/(delegation)/one-agent-per-goal.mdx) - Claude Code では、やりたいことごとに Agent を分ける。ほかの作業のコンテキストを混ぜず、目的を見失わせないための使い方と、それを支える自作 Mod。

### 仕様と検証

* [OpenSpec と AEL を Claude Code と併用して、要件と仕様を洗い出す]((basics)/(verification)/requirements-with-openspec-and-ael.mdx) - Issue を OpenSpec の要件とシナリオに広げ、壊れると困る約束だけを AEL に移す。書き写す途中で、決まっていないことと機械で守れないことが見つかる。
* [AEL の設計契約を編集時・コミット時・CI の 3 か所で検査する]((basics)/(verification)/ael-contracts-in-three-gates.mdx) - コンポーネントの担当ファイルと禁止する依存を .ael/ に書き、Claude Code の hook、pre-commit、CI で同じ仕様を検査する。

## 応用

土台の上に足す手法と、特定の条件や道具が要る手法。

### 操作への介入

* [修正依頼の中身が決まるまで編集を止める Mod]((advanced)/(interventions)/block-edits-until-request-is-confirmed.mdx) - 修正依頼を受けたら編集ツールを拒否し、依頼文の引用つきで解釈を書かせるか利用者に質問させてから解禁する。
* [外部の内容を読んだあとだけ、危険な操作の許可を厳しくする]((advanced)/(interventions)/taint-session-after-external-content.mdx) - Web や MCP から内容を取り込んだら印を付け、以後の設定変更や外部送信を要確認か拒否に切り替える。

### 分担とモデルの選択

* [SubAgent のモデル選びは LLM に提案させ、リスク判定はローカルの規則で決める]((advanced)/(delegation)/llm-suggests-rules-decide-routing.mdx) - 小さな決定モデルに model と effort を提案させ、認証・決済・削除などの高リスクな依頼は正規表現の規則で effort を引き上げる。
* [1 トークンの logprobs でローカル LLM を分類器にする]((advanced)/(delegation)/single-token-logprobs-as-local-classifier.mdx) - 文章を生成させず、選択肢の頭文字 1 トークンの確率を読んで、はい・いいえや分類の答えを確率つきで得る。
* [Claude Agent SDK を GitHub Actions で役割別の権限に分けて動かす]((advanced)/(delegation)/agent-sdk-on-actions-with-role-permissions.mdx) - 所有者のコメントだけで起動し、役割ごとの再利用ワークフローに GITHUB_TOKEN の権限と使えるツールを絞って渡す。

### 仕様と検証

* [実装の前に、別のエージェントへテスト計画を審査させる]((advanced)/(verification)/review-test-plan-before-implementation.mdx) - 書き込みもコマンド実行もできない審査役が、Issue の受け入れ条件とテスト計画を突き合わせ、合格するまで実装を始めない。
* [検証結果を作業ツリーの指紋に結び付けて「古い成功」を無効にする]((advanced)/(verification)/tie-test-results-to-worktree-fingerprint.mdx) - テストを実行した時点の git の状態をハッシュにして残し、その後に変更があれば成功を未検証に戻す。
* [LLM のレビューを JSON で受け取り、検証に通ったものだけ PR に投稿する]((advanced)/(verification)/validate-llm-review-before-posting.mdx) - レビューの出力を構造化し、修正案のないコメントや少なすぎる指摘を CLI が拒否してから GitHub に投稿する。
* [CLI がエージェントから使いやすいかを CI で検査する]((advanced)/(verification)/test-cli-for-agent-friendliness-in-ci.mdx) - 終了コードの使い分け、非対話での完了、JSON 出力などを、実際に CLI を起動するシェルスクリプトで確かめる。

### 記録と改善

* [Claude Code の失敗をテレメトリから拾い、指紋で重複を除いて Issue にする]((advanced)/(improvement)/turn-agent-failures-into-deduplicated-issues.mdx) - 失敗イベントから時刻やパスを消してハッシュにし、Issue の本文に埋めて、同じ失敗の二重起票を防ぐ。
* [知見の記録を、道具を絞った専用 SubAgent に任せる]((advanced)/(improvement)/record-knowledge-with-dedicated-subagent.mdx) - 会話から出た知見をバックグラウンドの SubAgent に渡し、秘密情報を伏せてから Notion に下書きとして残す。
