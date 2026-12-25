# CLI と gh 拡張

* [CLI から親シェルのディレクトリを移動させる](shell-integration-cd.mdx) - 子プロセスは親シェルの作業ディレクトリを変えられないため、移動先を目印付きで出力し、init で配るシェル関数が読んで cd する。
* [終了コードとエラーコードを決め、JSON で次の手まで返す](structured-errors-and-exit-codes.mdx) - エラーを 1 つの型に集め、終了コード、機械可読な理由、再試行の可否、次に打つコマンドを人向けと JSON の両方で出す。
* [読むだけの計画と、変更する実行を関数で分ける](plan-then-apply.mdx) - 変更の内容を先に計算し、書き込みは最後の 1 段に集めることで、dry-run と本番で同じ判定を使い、途中で失敗しても壊れにくくする。
* [git を子プロセスで呼ぶときに、環境・時間・出力量を縛る](hardened-subprocess.mdx) - 継承した GIT_ 変数、認証の入力待ち、終わらない処理、大きすぎる出力を 1 つの実行関数でまとめて防ぐ。
* [gh 拡張を、タグの push だけで各 OS 向けに配布する](gh-extension-release.mdx) - Go の拡張は cli/gh-extension-precompile に任せ、それ以外の言語では gh が探す名前のバイナリをリリースに添付する。
* [コマンドの置き換えで、許可の判定を緩めない](rewrite-without-relaxing-policy.mdx) - axvern は ls を eza に変えるような置き換えを、完全に理解できた引数だけに限り、元と置き換え後の両方を判定して厳しいほうを採る。
