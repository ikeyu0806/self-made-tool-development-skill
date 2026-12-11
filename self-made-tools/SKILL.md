---
name: self-made-tools
description: "Use when developing, fixing, rewording, restyling, releasing or planning the user's self-made macOS tools in ~/workspace/self-made-* (Temae terminal, Chanoma editor, Sumidemae activity monitor, Kaiki work journal, Chashaku Claude Code usage monitor, Kakemono seasonal widget, Mizuya installer), one at a time or all together, or when creating a new self-made tool. Triggers include a tool's name, 自作ツール, 自作アプリ, 各ツールまとめて, 全ツールで, 新しいツールを作りたい. Holds the tool list, tech stack, folder layout, branding and UI wording rules, and the change-test-commit-push workflow across the repositories."
---

# 自作ツールの開発

`~/workspace/self-made-*` にある自作ツールを、どのフォルダで動いていてもここからまとめて変更する。ツールごとに独立した git リポジトリなので、コミットと push もツールごとに分ける。

## 読むもの

| いつ | ファイル |
|---|---|
| 毎回 | [references/tools.md](references/tools.md)：ツールの一覧、場所、確認コマンド |
| Flutter アプリのコードを書くとき | [references/flutter-structure.md](references/flutter-structure.md)：フォルダ構成の規則 |
| 画面の文字を足す・直すとき | [references/wording.md](references/wording.md)：用語のルールと置き換え表 |
| 見た目、アイコン、名前を決めるとき | [references/branding.md](references/branding.md)：ブランドの方針と配色 |
| 構成や依存を変えるとき、新しいツールを作るとき | [references/stack.md](references/stack.md)：技術スタックとフォルダ構成 |

## 進め方

1. **対象を決める。** 名前があればそのツール、「まとめて」「全部」なら `tools.md` の全ツール。該当箇所がないツールは変更せず、その旨を報告する。
2. **状態を見る。** `scripts/status.sh` で全リポジトリのブランチ、未コミットの変更、未 push を確認する。自分のものでない変更があるリポジトリでは、それを残したまま作業し、混ぜてコミットしない。
3. **一つずつ変更する。** 複数にまたがる共通の変更も、ツールごとに変更から push まで終えて次へ進む。一つが失敗しても、ほかは続ける。
4. **確認する。** `tools.md` のコマンドを通す。画面が変わるときは、できれば起動して見る。
5. **コミットして push する。** ツールごとに、現在のブランチ（ふだんは `main`）へ。手順の詳細は `commit-and-push` スキルに従う。関連する変更は一回の push にまとめる（push ごとにリリースされるため）。コミットメッセージは英語の命令形の一文（既存の履歴に合わせる）。
6. **リリースを確かめる。** `gh run list -R ikeyu0806/<名前> --limit 1` で Actions の結果を見る（数分かかるので、待つならバックグラウンドで）。失敗したら直して push し直す。ほかの Mac へは、持ち主が `mizuya update` を打って入れる。
7. **まとめて報告する。** ツールごとに、変えたこと、確認の結果、コミット、リリースの版。

## 守ること

- **`main` への push はそのまま公開になる。** GitHub Actions がテストとビルドを通し、パッチ番号を一つ上げたリリースを作る。だから確認が通っていないものを push しない。文書だけの変更（`*.md`、`docs/`）はリリースされない。リリースしたくない変更は、コミットメッセージに `[skip ci]` を入れる。
- **`v*` タグは、版を大きく上げる指示があったときだけ打つ。** ふだんの版は自動で上がる。
- **保存データの互換を壊さない。** 文言を変えるときも、bundle id、設定や保存ファイルのパスとキー、保存済みファイルの読み取りに使う文字列は変えない。
- **フォルダ構成を守る。** Dart のファイルを足す前に `flutter-structure.md` で置き場所を決める。対象のリポジトリに `CLAUDE.md` があればそれも読む。
- **README も合わせる。** 画面の文言や操作を変えたら、同じコミットで README を直す。
- **ルールを育てる。** 用語や見た目について新しい決まりができたら、該当する `references/` に書き足し、このリポジトリにもコミットする。
