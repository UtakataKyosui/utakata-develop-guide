# デスクトップ・モバイルアプリの構成

React で作った画面を Tauri でどうネイティブ化し、Rust の処理との境界をどう守るか。

## 全体の構成

* [React で画面を作ってから Tauri でネイティブ化する構成](react-first-tauri-layout.mdx) - 先に React の画面をブラウザで動かし、あとから Tauri を足してデスクトップアプリにする。ネイティブの呼び出しを 1 か所に集め、重い処理は Tauri に依存しない crate に置く。

## 処理の分離

* [ロジックを Tauri に依存しないクレートに分け、コマンドは薄くする](core-crate-without-tauri.mdx) - ドメインの処理を Tauri 非依存のクレートに置き、コマンドは State の取り出しと呼び出しだけにして、ウィンドウなしでテストできるようにする。

## 画面との境界

* [tauri-specta の bindings.ts をコミットし、古くなったら CI で落とす](generated-bindings-drift-check.mdx) - Rust のコマンド定義から TypeScript を生成し、再生成した結果との差分をテストか git diff で検査して、登録漏れや更新忘れを防ぐ。
* [同じ JSON を Rust と TypeScript のテストで読み、IPC の形をそろえる](ipc-contract-shared-fixtures.mdx) - IPC の要求・応答・イベント・エラーを JSON の fixture にし、Rust の DTO と TypeScript の型の両方のテストで読んで、ずれを検出する。
* [invoke の失敗を種類ごとの型に分け、確信のないものは unknown にする](classify-ipc-rejections.mdx) - tauri-invoke-binding は invoke の例外を判別可能な型に変え、Rust のエラーと通信層の失敗を分け、根拠の弱い判定を区別して書いている。

## OS との連携

* [設定を読んでからウィンドウを作り、起動時のテーマのちらつきをなくす](theme-before-first-paint.mdx) - ウィンドウを tauri.conf.json で作らず setup の中で作り、保存済みのテーマを初期化スクリプトで最初の描画より前に適用する。
* [Android のアラームを保存しておき、再起動後に登録し直す](android-alarm-survives-reboot.mdx) - AlarmManager の登録は端末の再起動で消えるため、内容を SharedPreferences に保存し、起動完了の通知を受けて次の発火時刻を計算し直す。
