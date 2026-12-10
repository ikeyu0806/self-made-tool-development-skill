# self-made-tool-development-skill

自作の macOS ツール（Temae、Chanoma、Sumidemae、Kaiki、Chashaku、Kakemono、Mizuya）を、一つの Claude セッションからまとめて開発するためのスキルです。

スキル本体は [`self-made-tools/`](self-made-tools/SKILL.md) にあります。次のコマンドで Claude Code に登録します。リンクなので、このリポジトリを直すとそのまま反映されます。

```sh
ln -s ~/workspace/self-made-tool-development-skill/self-made-tools ~/.claude/skills/self-made-tools
```

登録後は、どのフォルダからでも「全ツールの○○を直して」「Temae に○○を追加して」のように頼めます。
