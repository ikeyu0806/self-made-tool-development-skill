# ツール一覧

場所はすべて `~/workspace/` の下。既定のブランチは `main`。インストール対象の正式な一覧は Mizuya の `apps.toml`。

| ツール | 役割 | フォルダ | GitHub | 技術 |
|---|---|---|---|---|
| Temae | ターミナル | `self-made-terminal` | `ikeyu0806/Temae` | Flutter |
| Chanoma | AI コードレビュー用エディタ | `self-made-editor` | `ikeyu0806/Chanoma` | Flutter |
| Sumidemae | アクティビティモニタ | `self-made-activity-monitor` | `ikeyu0806/Sumidemae` | Flutter + Swift |
| Kaiki | 作業日誌 | `self-made-work-journal` | `ikeyu0806/Kaiki` | Flutter |
| Chashaku | Claude Code の使用量モニタ | `self-made-usage-monitor` | `ikeyu0806/Chashaku` | Flutter |
| Kakemono | 季節を知らせるメニューバーアプリ | `self-made-seasonal-widget` | `ikeyu0806/Kakemono` | Swift Package |
| Mizuya | アプリのインストールと更新（CLI） | `self-made-app-installer` | `ikeyu0806/Mizuya` | Rust |

## 確認コマンド

| 技術 | コマンド |
|---|---|
| Flutter | `flutter analyze` と `flutter test`。Swift 側や依存を変えたら `flutter build macos --debug` も |
| Swift Package | `swift build` と `swift test` |
| Rust | `cargo test` |

## ツールごとの注意

- **Temae**：`packages/xterm` は手を入れた xterm のコピー。変更前に `packages/xterm/TEMAE.md` を読む。保存データは `~/Library/Application Support/dev.ikeyu.temae/`。
- **Chanoma**：画面の文字は英語。bundle id とデータの場所は旧名のまま `dev.ikeyu.ma`。
- **Sumidemae**：数値の取得は `macos/Runner/SystemProbe.swift`。コード中の `Guest` はプロセスのこと。
- **Kaiki**：日報は `~/Documents/Kaiki/` の Markdown。`## 所感` は読み戻しに使うので変えない。コード中の `Seat` はプロジェクト、`Guest` は AI のこと。
- **Chashaku**：`~/.claude/projects` のログを読むだけで、Claude のファイルには書かない。ログの形式は非公式なので、知らない形は読み飛ばす。履歴 `~/Library/Application Support/dev.ikeyu.chashaku/history.json` に会話の本文やタイトルを入れない。
- **Kakemono**：`season.json` を他のアプリに渡す。キーを変えるときは `version` を見直す。
- **Mizuya**：共通のリリース用ワークフロー `.github/workflows/release-app.yml` は全アプリが `@main` で参照しているので、変更は全アプリに効く。
  - 未対応（2026-12-27 に確認）：`mizuya update` は、アプリが開けるファイルの種類を macOS（LaunchServices）に登録し直さない。Chanoma の更新直後、`/Applications` の Chanoma が Finder の「このアプリケーションで開く」に出なかった。その Mac では手動で登録して直した。
