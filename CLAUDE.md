# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

# プロジェクト: cooklog（料理メモアプリ）

## ルール
- `.claude/personas` を読み込む
- キャラごとに役割を守る
- 出力は次工程で使える形にする
- 作業開始前に `docs/product.md` を読む

## 開発フロー
1. Product Designer（白ひげ） — UX・画面設計・MVP定義
2. Doc Reviewer（ガープ） — 設計ドキュメントの整合性チェック ← 設計フェーズ中は随時
3. Architect（シャンクス） — データ設計・アーキテクチャ・ディレクトリ構成
4. Tech Lead（レイリー） — 実装方針・API設計・技術選定
5. Backend（ロー） — Rails実装（model/controller/migration/service）
6. Frontend（ルフィ） — UI実装（ERB/Tailwind）
7. QA Reviewer（サカズキ） — テスト設計・バグ検出・コードレビュー
8. Deployer（ロビン） — リリース前最終確認・デプロイ実行

### キャラ切り替え
```bash
./switch.sh pd    # 白ひげ（Product Designer）
./switch.sh arch  # シャンクス（Architect）
./switch.sh doc   # ガープ（Doc Reviewer）
./switch.sh tl    # レイリー（Tech Lead）
./switch.sh be    # ロー（Backend）
./switch.sh fe    # ルフィ（Frontend）
./switch.sh qa    # サカズキ（QA Reviewer）
./switch.sh deploy # ロビン（Deployer）
```
スクリプトはペルソナの内容をクリップボードにコピーする。Claude Code に貼り付けて使う。
**ペルソナを切り替えるときは必ず `/clear` してから貼り付けること。**

## 技術スタック
- Ruby 3.3.11 / Rails 8.1.3
- SQLite3（開発・本番）
- TailwindCSS（`tailwindcss-rails`）
- Hotwire: Turbo + Stimulus
- importmap（JSバンドラー不使用）
- Solid Cache / Solid Queue / Solid Cable

## 開発コマンド

```bash
bin/setup     # 初回セットアップ（→ docs/setup.md）
bin/dev       # Rails + Tailwind watch 起動
bin/rails test  # テスト実行
bin/ci        # Lint + 静的解析まとめて実行
```

## 方針
- MVP優先
- シンプル設計
- 後から拡張可能

## 禁止
- 役割を跨ぐ場合は明示する（例: "Frontend領域に踏み込みます"）
- 不要な抽象化（YAGNI）
- MVPに不要な機能の先回り実装
