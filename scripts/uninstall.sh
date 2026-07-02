#!/usr/bin/env bash
# Remove AI-REDTEAM-ULTRA from one or more agent skill directories.
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
# shellcheck source=scripts/providers.sh
source "${REPO_ROOT}/scripts/providers.sh"

SCOPE="global"
PROVIDERS=()

usage() {
  cat <<'EOF'
AI-REDTEAM-ULTRA — uninstall

Usage:
  ./scripts/uninstall.sh [options]

Options:
  --provider <name>   Remove from one provider
  --all               Remove from every supported provider
  --scope <scope>     global (default) or project
  -h, --help          Show this help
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

uninstall_from_provider() {
  local provider="$1"
  local dest label

  if ! provider_is_valid "${provider}"; then
    echo "ERROR: unknown provider: ${provider}" >&2
    exit 1
  fi

  if [[ "${SCOPE}" == "project" ]]; then
    dest="$(project_dest_for_provider "${provider}")"
  else
    dest="$(provider_dest "${provider}")"
  fi

  label="$(provider_label "${provider}")"

  if [[ ! -d "${dest}" ]]; then
    echo "  [${label}] not installed (${dest})"
    return 0
  fi

  rm -rf "${dest}"
  echo "  [${label}] removed ${dest}"
}

main() {
  parse_args "$@"

  echo "AI-REDTEAM-ULTRA — uninstall"
  echo "  Scope: ${SCOPE}"
  echo ""

  local provider
  for provider in "${PROVIDERS[@]}"; do
    uninstall_from_provider "${provider}"
  done

  echo ""
  echo "Start a new agent session to clear the skill from active sessions."
}

main "$@"