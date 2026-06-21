#!/usr/bin/env bash
# AI Research Pack - ローカルインストーラ (Mac / Linux / Git Bash)
# スキルとサブエージェントを .claude フォルダにコピーします。
#
# 既定（全プロジェクト共通）:    bash install.sh
# コピー先を指定（プロジェクト単位など）:
#   bash install.sh "/c/Users/user/Documents/000claude/.claude"

set -euo pipefail
SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DEST="${1:-${HOME}/.claude}"

mkdir -p "${DEST}/skills" "${DEST}/agents"
cp -R "${SRC}/skills/." "${DEST}/skills/"
cp -R "${SRC}/agents/." "${DEST}/agents/"

echo ""
echo "インストール完了: ${DEST}"
echo "  - skills/deep-research"
echo "  - skills/game-tech-research"
echo "  - agents/web-researcher.md"
echo ""
echo "そのフォルダで Claude Code を開き、/reload-skills を実行してください。"
