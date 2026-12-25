import ael
import ael.impl
import ael.ref

ael.Component("docs_site") {
    runtime = "blume_static_site"
    title = "ドキュメントサイト"
    statement = "guide/ を OKF v0.3 の書き方に沿った bundle として読み、Blume で静的サイトにする。"
    preserves = [
        ref.invariant("okf_keys_are_declared")
        ref.invariant("concepts_cite_pinned_sources")
        ref.invariant("private_repositories_stay_out")
        ref.invariant("indexes_list_every_concept")
        ref.invariant("site_stays_out_of_search")
    ]
}

ael.Invariant("okf_keys_are_declared") {
    title = "OKF のキーは宣言してから使う"
    statement = "guide/ の frontmatter で使う OKF のキーは、blume.config.ts の okfFrontmatter に宣言してある。"
    description = "Blume は未宣言のキーがあるとビルドを止める。確認は bun run build で行う。"
    category = "consistency"
    scope = [ref.component("docs_site")]
}

ael.Invariant("concepts_cite_pinned_sources") {
    title = "手法は固定した出典を持つ"
    statement = "テクニックの concept は type を持ち、sources にコミット SHA を含む GitHub のリンクを書く。"
    description = "自動の検査はない。レビューで確かめる。"
    category = "consistency"
    scope = [ref.component("docs_site")]
}

ael.Invariant("private_repositories_stay_out") {
    title = "非公開リポジトリを載せない"
    statement = "guide/ には、非公開リポジトリの名前と中身を書かない。"
    description = "このリポジトリは公開されている。自動の検査はない。レビューで確かめる。"
    category = "security"
    scope = [ref.component("docs_site")]
}

ael.Invariant("indexes_list_every_concept") {
    title = "目次と concept が一致する"
    statement = "changelog を除く concept は、分類の index.md と guide/index.md の両方に載っている。"
    description = "自動の検査はない。リンク切れだけは blume validate で見つかる。"
    category = "consistency"
    scope = [ref.component("docs_site")]
}

ael.Invariant("site_stays_out_of_search") {
    title = "検索結果に載せない"
    statement = "配信する全 URL の応答に X-Robots-Tag: noindex, nofollow を付け、robots.txt ではクロールを禁止しない。"
    description = "robots.txt で禁止すると、クローラーがヘッダーを読めず noindex が効かない。自動の検査はない。wrangler dev の応答ヘッダーで確かめる。"
    category = "consistency"
    scope = [ref.component("docs_site")]
}

ael.Decision("classify_by_what_is_built") {
    title = "作るもので分類する"
    statement = "guide/ の分類は、技術名ではなくハーネスや Web アプリなど作るもので分け、各分類の先頭に全体の構成の記事を置く。"
    rationale = "技術の分野で分けると手法が並ぶだけになり、1 つのものをどう組み立てるかが読み取れない。"
    governs = [ref.component("docs_site")]
}

ael.Decision("noindex_by_response_header") {
    title = "noindex はレスポンスヘッダーで付ける"
    statement = "noindex は記事の frontmatter ではなく public/_headers で全 URL にまとめて付ける。"
    rationale = "記事ごとの指定は新しい記事で書き忘れる。ヘッダーなら HTML 以外のファイルにも効く。"
    rejected_alternatives = {
        frontmatter_noindex = "全記事に必要で、書き忘れた記事が検索に載る。"
        seo_metatags = "Blume は seo.metatags での robots の指定をエラーにする。"
    }
    governs = [ref.component("docs_site")]
}

ael.Decision("split_basics_and_advanced") {
    title = "手法を基礎と応用に分ける"
    statement = "各分類の手法は、最初に入れる土台で単独でも使えるものを basics、土台の上に足すものと特定の条件や道具が要るものを advanced に置く。"
    rationale = "難しさの違う手法が同じ並びにあると、どこから読めばよいか分からない。"
    governs = [ref.component("docs_site")]
}

ael.Decision("concepts_in_mdx") {
    title = "concept を MDX で書く"
    statement = "concept は .mdx で書き、OKF の予約ファイル index.md と log.md だけを .md にする。"
    rationale = "リポジトリの記事は MDX で書く方針である。OKF v0.3 は .mdx を asset として扱うため、OKF のツールにはビルドが出力する .md を渡す。"
    governs = [ref.component("docs_site")]
}

impl.Bind(ref.component("docs_site")) {
    owns = [impl.glob("blume.config.ts"), impl.glob("guide/**/meta.ts")]
    code = [impl.file("blume.config.ts")]
}

ael.Component("session_recording") {
    runtime = "entire_cli_hooks"
    title = "セッションの記録"
    statement = "Claude Code のフックから Entire CLI を呼び、会話をチェックポイントとしてコミットに紐づける。"
    preserves = [ref.invariant("session_logs_are_not_auto_pushed")]
}

ael.Invariant("session_logs_are_not_auto_pushed") {
    title = "会話ログを自動で push しない"
    statement = "共有設定 .entire/settings.json の strategy_options.push_sessions は false にする。"
    description = "このリポジトリは公開されていて、会話には非公開リポジトリの名前やローカルのパスが混ざりうる。自動の検査はない。entire status の Automatic checkpoint pushing が disabled であることを確かめる。"
    category = "security"
    scope = [ref.component("session_recording")]
}

impl.Bind(ref.component("session_recording")) {
    code = [impl.file(".entire/settings.json"), impl.file(".claude/settings.json")]
}
