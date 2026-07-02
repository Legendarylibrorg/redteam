#!/usr/bin/env bash
# Install or sync AI-REDTEAM-ULTRA to one or more agent skill directories.
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
# shellcheck source=scripts/providers.sh
source "${REPO_ROOT}/scripts/providers.sh"

SKILL_SRC="${REPO_ROOT}/skill"
MANIFEST="${REPO_ROOT}/scripts/skill-files.txt"
SCOPE="global"
PROVIDERS=()

usage() {
  cat <<'EOF'
AI-REDTEAM-ULTRA — install/sync

Usage:
  ./scripts/install.sh [options]

Options:
  --provider <name>   Install to one provider (cursor, grok, claude, cline, agents)
  --all               Install to every supported provider
  --auto              Install only to providers that already have this skill
  --scope <scope>     global (default) or project
  -h, --help          Show this help

Examples:
  ./scripts/install.sh --provider grok
  ./scripts/install.sh --all
  make install PROVIDER=grok
EOF
}

parse_args() {
  if [[ $# -eq 0 ]]; then
    PROVIDERS=("cursor")
    return 0
  fi

  while [[ $# -gt 0 ]]; do
    case "$1" in
      --provider)
        [[ $# -ge 2 ]] || { echo "ERROR: --provider requires a value" >&2; exit 1; }
        PROVIDERS+=("$2")
        shift 2
        ;;
      --all)
        while IFS= read -r id; do
          PROVIDERS+=("${id}")
        done < <(provider_ids)
        shift
        ;;
      --auto)
        while IFS= read -r id; do
          PROVIDERS+=("${id}")
        done < <(provider_detect)
        if [[ ${#PROVIDERS[@]} -eq 0 ]]; then
          echo "No existing installs detected. Defaulting to cursor."
          PROVIDERS=("cursor")
        fi
        shift
        ;;
      --scope)
        [[ $# -ge 2 ]] || { echo "ERROR: --scope requires a value" >&2; exit 1; }
        SCOPE="$2"
        shift 2
        ;;
      -h|--help)
        usage
        exit 0
        ;;
      *)
        echo "ERROR: unknown argument: $1" >&2
        usage >&2
        exit 1
        ;;
    esac
  done
}

validate_skill_bundle() {
  local f
  if [[ ! -f "${MANIFEST}" ]]; then
    echo "ERROR: missing manifest: ${MANIFEST}" >&2
    exit 1
  fi
  if [[ ! -f "${SKILL_SRC}/SKILL.md" ]]; then
    echo "ERROR: missing ${SKILL_SRC}/SKILL.md" >&2
    exit 1
  fi
  while IFS= read -r f || [[ -n "${f}" ]]; do
    [[ -n "${f}" ]] || continue
    if [[ ! -f "${SKILL_SRC}/${f}" ]]; then
      echo "ERROR: missing required skill file: ${f}" >&2
      exit 1
    fi
  done < "${MANIFEST}"
}

project_dest_for_provider() {
  local provider="$1"
  case "${provider}" in
    cursor) printf '%s/.cursor/skills/%s' "${REPO_ROOT}" "${SKILL_NAME}" ;;
    grok) printf '%s/.grok/skills/%s' "${REPO_ROOT}" "${SKILL_NAME}" ;;
    claude) printf '%s/.claude/skills/%s' "${REPO_ROOT}" "${SKILL_NAME}" ;;
    cline) printf '%s/.cline/skills/%s' "${REPO_ROOT}" "${SKILL_NAME}" ;;
    agents) printf '%s/.agents/skills/%s' "${REPO_ROOT}" "${SKILL_NAME}" ;;
    *) return 1 ;;
  esac
}

install_to_provider() {
  local provider="$1"
  local dest reload_hint label

  if ! provider_is_valid "${provider}"; then
    echo "ERROR: unknown provider: ${provider}" >&2
    echo "Supported: $(provider_ids | paste -sd ', ' -)" >&2
    exit 1
  fi

  if [[ "${SCOPE}" == "project" ]]; then
    dest="$(project_dest_for_provider "${provider}")"
  else
    dest="$(provider_dest "${provider}")"
  fi

  label="$(provider_label "${provider}")"
  reload_hint="$(provider_reload_hint "${provider}")"

  mkdir -p "${dest}"
  cp "${SKILL_SRC}/"*.md "${dest}/"

  echo "  [${label}] ${dest}"
  echo "    Reload: ${reload_hint}"
}

main() {
  parse_args "$@"
  validate_skill_bundle

  local count
  count="$(grep -cve '^\s*$' "${MANIFEST}")"

  echo "AI-REDTEAM-ULTRA — install/sync"
  echo "  Source: ${SKILL_SRC}"
  echo "  Scope:  ${SCOPE}"
  echo "  Files:  ${count}"
  echo ""

  local provider
  for provider in "${PROVIDERS[@]}"; do
    install_to_provider "${provider}"
  done

  echo ""
  echo "Installed to ${#PROVIDERS[@]} provider(s)."
  echo ""
  echo "Next steps:"
  echo "  1. Start a new agent session so skills reload"
  echo "  2. Open the target codebase or config to assess"
  echo '  3. Try: "Standard audit: red team this agent configuration"'
  echo ""
  echo "Slash command (when supported): /ai-redteam-ultra"
  echo "Docs: README.md"
  echo "Remove: make uninstall PROVIDER=<name>  (or --all)"
}

main "$@"