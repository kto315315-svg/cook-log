#!/bin/bash

# 開発作業開始スクリプト
# 使い方: ./start-dev.sh

PROJECT_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "  cooklog 開発開始"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "📁 プロジェクト: $PROJECT_DIR"
echo ""

# VS Codeを開く
if command -v code &> /dev/null; then
  echo "🖥️  VS Code を起動中..."
  code "$PROJECT_DIR"
else
  echo "⚠️  VS Codeが見つかりません。手動で開いてください。"
fi

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "  キャラ切り替えコマンド"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "  ./switch.sh pd    → 白ひげ（Product Designer）"
echo "  ./switch.sh arch  → シャンクス（Architect）"
echo "  ./switch.sh tl    → レイリー（Tech Lead）"
echo "  ./switch.sh be    → ロー（Backend）"
echo "  ./switch.sh fe    → ルフィ（Frontend）"
echo "  ./switch.sh qa    → サカズキ（QA Reviewer）"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "🚂 Rails サーバーを起動するには別タブで："
echo "  bin/dev"
echo ""
echo "🤖 Claude Code を起動します..."
echo ""

# プロジェクトディレクトリでClaude Codeを起動
cd "$PROJECT_DIR"
claude
