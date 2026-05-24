#!/usr/bin/env bash
# Install or sync AI-REDTEAM-ULTRA skill to Cursor global skills directory.
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SKILL_SRC="${REPO_ROOT}/skill"
SKILL_DEST="${HOME}/.cursor/skills/ai-redteam-ultra"

REQUIRED_FILES=(
  SKILL.md
  analysis-phases.md
  threat-domains.md
  report-template.md
  exploit-chains.md
  hardening-principles.md
  engagement-modes.md
  target-profiles.md
  severity-rubric.md
  mcp-and-integrations.md
)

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
echo "Restart or start a new Cursor agent session to pick up changes."
