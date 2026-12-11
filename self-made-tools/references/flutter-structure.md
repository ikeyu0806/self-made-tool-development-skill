# Flutter アプリのフォルダ構成

Dart のファイルを足す、動かす、分けるときは必ずこれに従う。

すべての Flutter アプリ（Temae、Chanoma、Sumidemae、Kaiki、Chashaku）を feature-first で書く。新しいアプリも最初からこの構成にする。

## 構成

```
lib/
  main.dart          起動だけ
  app/               アプリ本体、最上位の画面、コマンド、複数の機能をつなぐもの
  features/<機能名>/ 機能ごとのロジックと状態
    widgets/         その機能の画面部品
  shared/            複数の機能で使うもの（theme/、widgets/、git/、utils/ など）
test/                lib と同じ階層
```

新しいファイルは、上から順に当てはまるところへ置く。

1. 一つの機能だけで使う → `features/<機能名>/`。画面部品ならその `widgets/`
2. 二つ以上の機能をつなぐ、またはウィンドウ全体のもの → `app/`
3. 二つ以上の機能で使い、どの機能も知らないもの → `shared/`

守ること：

- import は `app → features → shared` の一方向。**機能どうしは import しない。** つなぐときは `app/` で組み合わせ、値やコールバックで渡す。二つの機能が同じデータを使うなら、その型を `shared/` に置く（例：Temae の `shared/session/`、Kaiki の `shared/records/`）。共通で使うものなら `shared/` へ移す。
- 最上位に `widgets/`、`models/`、`screens/` などの種類別フォルダを作らない。
- `features/` の名前は役割を英語の snake_case で付ける（例：`test_runner`）。「使うかもしれない」だけで `shared/` に置かない。
- テストは対応する `test/` の階層に置く。import の向きは各アプリの `test/architecture_test.dart` が確かめるので（新しいアプリには Sumidemae のものを写し、パッケージ名を直す）、通すためにテストのほうを緩めない。

## 書き方

- 1 ファイル 500 行を目安にし、超えて役割が二つ以上あるなら分ける。
- アプリ内の import は相対パスで書く（テストからは `package:`）。
