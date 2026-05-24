#!/usr/bin/env bash
# Install or sync AI-REDTEAM-ULTRA skill to Cursor global skills directory.
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SKILL_SRC="${REPO_ROOT}/skill"
SKILL_DEST="${HOME}/.cursor/skills/ai-redteam-ultra"
MANIFEST="${REPO_ROOT}/scripts/skill-files.txt"

if [[ ! -f "${MANIFEST}" ]]; then
  echo "ERROR: missing manifest: ${MANIFEST}" >&2
  exit 1
fi

REQUIRED_FILES=()
while IFS= read -r line || [[ -n "${line}" ]]; do
  [[ -n "${line}" ]] || continue
  REQUIRED_FILES+=("${line}")
done < "${MANIFEST}"

echo "AI-REDTEAM-ULTRA — install/sync"
echo "  Source: ${SKILL_SRC}"
echo "  Target: ${SKILL_DEST}"

for f in "${REQUIRED_FILES[@]}"; do
  if [[ ! -f "${SKILL_SRC}/${f}" ]]; then
    echo "ERROR: missing required skill file: ${f}" >&2
    exit 1
  fi
done

mkdir -p "${SKILL_DEST}"
cp "${SKILL_SRC}/"*.md "${SKILL_DEST}/"

echo "Installed ${#REQUIRED_FILES[@]} skill files."
echo ""
echo "Next steps:"
echo "  1. Start a NEW Cursor Agent chat (skills load at session start)"
echo "  2. Open the codebase or config you want to assess"
echo "  3. Try a prompt, e.g.:"
echo '       "Standard audit: red team this agent configuration"'
echo ""
echo "Docs: README.md — Step-by-Step: Run Your First Analysis"
echo "Remove: make uninstall  (or ./scripts/uninstall.sh)"
