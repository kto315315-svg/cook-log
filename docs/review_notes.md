# ガープのレビューノート

ガープ（Doc Reviewer）が指摘した内容を蓄積するファイル。
次回レビュー時は未解決の項目だけ確認すること。

---

## 2026-04-25

対象: docs/architecture.md, docs/db_schema.md, CLAUDE.md

| 重大度 | 内容 | 状態 |
|---|---|---|
| 中 | CLAUDE.md の `bin/dev` コマンド行が欠落していた | ✅ 修正済み |
| 中 | architecture.md の shopping_list が単数形（実態は複数形） | ✅ 修正済み |
| 中 | db_schema.md の users テーブルに `reset_password_token` / `reset_password_sent_at` 未記載 | ✅ 修正済み |
| 低 | architecture.md に `tab_controller.js` の記載なし | ✅ 修正済み |
| 低 | `hello_controller.js` が野良で残っている（Rails デフォルト） | ✅ 調査済み・ファイル不在（削除済みまたは未生成） |

---

## 2026-04-26

対象: .claude/personas/backend.md, .claude/personas/doc_reviewer.md, .claude/settings.json, CLAUDE.md, docs/db_schema.md

| 重大度 | 内容 | 状態 |
|---|---|---|
| 中 | `doc_reviewer.md` のレビュー手順で `git diff main..HEAD --name-only` を使っているが、このプロジェクトは main 直プッシュ運用のため常に空を返す。未コミット変更には `git diff HEAD --name-only` が正しい | ✅ 修正済み |
| 低 | `docs/review_notes.md` が git 未追跡のまま。ドキュメントとして陣形に加えるべき | ✅ 修正済み |
| 低 | `hello_controller.js` 残留（前回指摘・継続未対応） | ✅ 調査済み・ファイル不在（削除済みまたは未生成） |
