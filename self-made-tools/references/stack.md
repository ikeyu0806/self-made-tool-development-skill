# 技術スタックとフォルダ構成

## 選び方

| 作るもの | 技術 | 例 |
|---|---|---|
| ふつうのウィンドウのアプリ | Flutter（macOS）。**迷ったらこれ** | Temae、Chanoma、Sumidemae、Kaiki、Chashaku |
| メニューバー常駐、ウィジェット | Swift Package + SwiftUI | Kakemono |
| CLI、インストーラー | Rust（clap + anyhow） | Mizuya |

macOS の API が要るときは、Flutter のまま `macos/Runner/*.swift` に書き、MethodChannel `dev.ikeyu.<name>/<用途>` で渡す。

## Flutter アプリ

- 依存は必要になってから足す。共通で使うのは `material_ui`、`cupertino_icons`、`flutter_lints`。
- 画面部品は `package:material_ui/material_ui.dart` を import する（既存アプリと同じ）。
- 状態管理のパッケージは使わず、`ChangeNotifier` と `ListenableBuilder` で書く。
- 自分用なので App Sandbox は切る。署名はアドホック。

```
lib/
  main.dart          起動だけ
  app.dart           アプリ本体と最上位の画面
  theme/             palette.dart（配色）、theme.dart（書体とテーマ）
  widgets/           画面部品（washi.dart は和紙の背景）
  <機能名>/          機能ごとのロジック（shell/、probe/、journal/ など）。画面には依存させない
macos/Runner/        ネイティブ側の Swift
assets/fonts/        同梱フォントとライセンス
scripts/             make_icon.swift など
test/                ロジックのテスト
.github/workflows/release.yml
```

## Swift Package アプリ

```
Package.swift
Sources/<Name>Core/  画面に依存しないロジック
Sources/<Name>/      SwiftUI の画面
Tests/<Name>CoreTests/
Resources/
scripts/             bundle.sh（.app にまとめる）、make_icon.swift
```

## Rust CLI

```
Cargo.toml
src/main.rs          コマンドの定義と表示
src/lib.rs ほか      処理本体。テストできるよう main から分ける
```

## 新しいツールを作るとき

1. 名前、役割、ブランドを `branding.md` に沿って提案し、決めてもらう。
2. フォルダは `~/workspace/self-made-<英語の役割>`、bundle id は `dev.ikeyu.<小文字の名前>`。
3. 似た既存ツールの構成に合わせて作る。README に名前の由来、画面、仕組み、開発コマンドを書く。
4. Mizuya の `templates/release.yml` を `.github/workflows/release.yml` に写して値を埋める。以後は `main` への push で自動リリースされる。
5. GitHub リポジトリの作成は、名前と公開範囲を確認してから。
6. Mizuya の `apps.toml` と README、このスキルの `tools.md` に追加する。
