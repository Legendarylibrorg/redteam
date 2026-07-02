#!/usr/bin/env bash
# Provider registry for AI-REDTEAM-ULTRA install targets.
# Follows the Agent Skills directory layout: <skills-root>/<skill-name>/SKILL.md
set -euo pipefail

SKILL_NAME="ai-redteam-ultra"

# provider_id|global_skills_root|display_name|reload_hint
PROVIDER_REGISTRY=(
  "cursor|${HOME}/.cursor/skills|Cursor|Start a new Agent chat"
  "grok|${HOME}/.grok/skills|Grok|Start a new session or run /skills"
  "claude|${HOME}/.claude/skills|Claude Code|Start a new session"
  "cline|${HOME}/.cline/skills|Cline|Start a new task or reload skills"
  "agents|${HOME}/.agents/skills|Agent Skills (generic)|Start a new agent session"
)

provider_ids() {
  local id
  for entry in "${PROVIDER_REGISTRY[@]}"; do
    IFS='|' read -r id _ _ _ <<< "${entry}"
    printf '%s\n' "${id}"
  done
}

provider_entry() {
  local want="$1"
  local entry id
  for entry in "${PROVIDER_REGISTRY[@]}"; do
    IFS='|' read -r id _ _ _ <<< "${entry}"
    if [[ "${id}" == "${want}" ]]; then
      printf '%s' "${entry}"
      return 0
    fi
  done
  return 1
}

provider_dest() {
  local provider="$1"
  local entry root
  entry="$(provider_entry "${provider}")" || return 1
  IFS='|' read -r _ root _ _ <<< "${entry}"
  printf '%s/%s' "${root}" "${SKILL_NAME}"
}

provider_label() {
  local provider="$1"
  local entry
  entry="$(provider_entry "${provider}")" || return 1
  IFS='|' read -r _ _ label _ <<< "${entry}"
  printf '%s' "${label}"
}

provider_reload_hint() {
  local provider="$1"
  local entry
  entry="$(provider_entry "${provider}")" || return 1
  IFS='|' read -r _ _ _ hint <<< "${entry}"
  printf '%s' "${hint}"
}

provider_detect() {
  local id dest
  for id in $(provider_ids); do
    dest="$(provider_dest "${id}")"
    if [[ -d "${dest}" && -f "${dest}/SKILL.md" ]]; then
      printf '%s\n' "${id}"
    fi
  done
}

provider_is_valid() {
  local provider="$1"
  provider_entry "${provider}" >/dev/null 2>&1
}