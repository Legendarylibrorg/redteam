#!/usr/bin/env bash
# Validate skill bundle structure, Agent Skills compliance, and internal links.
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
MANIFEST="${REPO_ROOT}/scripts/skill-files.txt"
SKILL_DIR="${REPO_ROOT}/skill"
SKILL_NAME="ai-redteam-ultra"

cd "${REPO_ROOT}"

if [[ ! -f "${MANIFEST}" ]]; then
  echo "ERROR: missing manifest: ${MANIFEST}" >&2
  exit 1
fi

count=0
while IFS= read -r f || [[ -n "${f}" ]]; do
  [[ -n "${f}" ]] || continue
  test -f "skill/${f}" || { echo "Missing skill/${f}"; exit 1; }
  count=$((count + 1))
done < "${MANIFEST}"

grep -q '^name: ai-redteam-ultra' skill/SKILL.md
grep -q '^description:' skill/SKILL.md

# Agent Skills: name must match install directory
if ! grep -q "^name: ${SKILL_NAME}\$" skill/SKILL.md; then
  echo "ERROR: SKILL.md name must be '${SKILL_NAME}' per Agent Skills spec" >&2
  exit 1
fi

test -x scripts/install.sh
test -x scripts/uninstall.sh
test -x scripts/validate.sh
test -f scripts/providers.sh

manifest_count="${count}"
skill_md_count="$(find skill -maxdepth 1 -name '*.md' | wc -l | tr -d ' ')"
if [[ "${manifest_count}" -ne "${skill_md_count}" ]]; then
  echo "Manifest lists ${manifest_count} files but skill/ has ${skill_md_count} .md files" >&2
  exit 1
fi

broken=0
for src in skill/*.md; do
  while IFS= read -r link; do
    target="${link#./}"
    if [[ ! -f "skill/${target}" ]]; then
      echo "Broken link in ${src}: ${link}" >&2
      broken=1
    fi
  done < <(grep -oE '\[[^]]+\]\([a-zA-Z0-9_.-]+\.md\)' "${src}" | sed -E 's/\[[^]]+\]\(([^)]+)\)/\1/' || true)
done

if [[ "${broken}" -ne 0 ]]; then
  exit 1
fi

echo "Validation OK (${manifest_count} skill files, links intact, Agent Skills name aligned)"