#!/bin/bash

# キャラ切り替えスクリプト - cooklog
# 使い方: ./switch.sh [キャラ名]
# 例: ./switch.sh arch

PERSONA_DIR=".claude/personas"
SETTINGS_FILE=".claude/settings.json"

show_usage() {
  echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
  echo "  cooklog キャラ切り替え"
  echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
  echo "使い方: ./switch.sh [キャラ名]"
  echo ""
  echo "キャラ一覧:"
  echo "  pd    → 白ひげ（Product Designer）"
  echo "  arch  → シャンクス（Architect）"
  echo "  doc   → ガープ（Doc Reviewer）"
  echo "  tl    → レイリー（Tech Lead）"
  echo "  be    → ロー（Backend）"
  echo "  fe    → ルフィ（Frontend）"
  echo "  qa    → サカズキ（QA Reviewer）"
  echo "  deploy → ロビン（Deployer）"
  echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
}

switch_persona() {
  local persona_file="$PERSONA_DIR/$1.md"

  if [ ! -f "$persona_file" ]; then
    echo "❌ エラー: $persona_file が見つかりません"
    exit 1
  fi

  local content=$(cat "$persona_file")

  # settings.json の systemPrompt を更新
  python3 -c "
import json, sys

content = sys.stdin.read()
try:
    with open('$SETTINGS_FILE', 'r') as f:
        settings = json.load(f)
except:
    settings = {}

settings['systemPrompt'] = content

with open('$SETTINGS_FILE', 'w') as f:
    json.dump(settings, f, ensure_ascii=False, indent=2)
" <<< "$content"

  echo "✅ [$2] に切り替えました"
  echo "👉 /clear で新しい会話を始めると $2 として動作します"

  # クリップボードにもコピー（初回貼り付け用）
  if command -v pbcopy &> /dev/null; then
    echo "$content" | pbcopy
    echo "📋 クリップボードにもコピーしました（現在の会話に即時反映したい場合は Cmd+V）"
  fi
}

case "$1" in
  pd)
    switch_persona "product_designer" "白ひげ（Product Designer）"
    ;;
  arch)
    switch_persona "architect" "シャンクス（Architect）"
    ;;
  doc)
    switch_persona "doc_reviewer" "ガープ（Doc Reviewer）"
    ;;
  tl)
    switch_persona "tech_lead" "レイリー（Tech Lead）"
    ;;
  be)
    switch_persona "backend" "ロー（Backend）"
    ;;
  fe)
    switch_persona "frontend" "ルフィ（Frontend）"
    ;;
  qa)
    switch_persona "qa_reviewer" "サカズキ（QA Reviewer）"
    ;;
  deploy)
    switch_persona "deployer" "ロビン（Deployer）"
    ;;
  *)
    show_usage
    ;;
esac
