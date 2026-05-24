#!/usr/bin/env bash
# Remove AI-REDTEAM-ULTRA skill from Cursor global skills directory.
set -euo pipefail

SKILL_DEST="${HOME}/.cursor/skills/ai-redteam-ultra"

echo "AI-REDTEAM-ULTRA — uninstall"
echo "  Target: ${SKILL_DEST}"

if [[ ! -d "${SKILL_DEST}" ]]; then
  echo "Skill not installed (directory not found). Nothing to do."
  exit 0
fi

rm -rf "${SKILL_DEST}"
echo "Removed ${SKILL_DEST}"
echo ""
echo "Start a new Cursor Agent chat to clear the skill from active sessions."
