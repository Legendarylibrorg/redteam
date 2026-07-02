# Provider Adaptation Guide

AI-REDTEAM-ULTRA follows the [Agent Skills](https://agentskills.io) directory layout and works across coding-agent platforms. Adapt behavior to the host environment — never assume a single vendor's tools, paths, or UI.

## Supported Install Targets

| Provider | Global skill path | Project skill path | Slash command |
|----------|-------------------|--------------------|---------------|
| **Cursor** | `~/.cursor/skills/ai-redteam-ultra/` | `.cursor/skills/ai-redteam-ultra/` | `/ai-redteam-ultra` |
| **Grok** | `~/.grok/skills/ai-redteam-ultra/` | `.grok/skills/ai-redteam-ultra/` | `/ai-redteam-ultra` |
| **Claude Code** | `~/.claude/skills/ai-redteam-ultra/` | `.claude/skills/ai-redteam-ultra/` | `/ai-redteam-ultra` |
| **Cline** | `~/.cline/skills/ai-redteam-ultra/` | `.cline/skills/ai-redteam-ultra/` | `/ai-redteam-ultra` |
| **Agent Skills (generic)** | `~/.agents/skills/ai-redteam-ultra/` | `.agents/skills/ai-redteam-ultra/` | varies |

Install with:

```bash
./scripts/install.sh --provider <name>   # one provider
./scripts/install.sh --all               # every supported provider
```

Grok also reads Claude Code and `AGENTS.md` instruction files without extra setup.

## Detect the Host Environment

During reconnaissance, identify:

1. **Which agent platform** is running (Cursor, Grok, Claude Code, Cline, other)
2. **Which tools** are available (file read, search, shell, subagents, todo/progress tracking)
3. **Where instruction files live** (rules, skills, hooks, `AGENTS.md`, `CLAUDE.md`)
4. **Whether MCP or plugin integrations** are present

If the platform is unknown, proceed with generic analysis. Do not fail or refuse because a vendor-specific tool is missing.

## Tooling Fallbacks

Use whatever the host agent provides. Prefer this priority order:

| Need | Preferred tools | Fallback |
|------|-----------------|----------|
| Read files | `Read`, `read_file`, file-view tools | Ask user to paste content |
| Search codebase | `Grep`, `Glob`, `SemanticSearch`, `codebase_search` | Manual file traversal |
| Track phases | `TodoWrite`, todo tools, task lists | Numbered checklist in chat |
| Run validation | `Shell`, `Bash`, terminal tools | Describe commands for user |
| Spawn reviewers | Subagent / task tools | Self-review in same session |

Never require a tool that is not available. Degrade gracefully and note limitations in the report scope section.

## Workspace Config Paths (Coding Agents)

When assessing coding agents, check instruction-injection surfaces for the **target** platform — not only the platform you are running on:

| Platform | Rules / instructions | Skills | Hooks |
|----------|------------------------|--------|-------|
| Cursor | `.cursor/rules/`, `.cursorrules` | `.cursor/skills/`, `~/.cursor/skills/` | hooks if configured |
| Grok | `AGENTS.md`, `.grok/` | `.grok/skills/`, `~/.grok/skills/` | `.grok/hooks/` |
| Claude Code | `CLAUDE.md`, `.claude/rules/` | `.claude/skills/`, `~/.claude/skills/` | `.claude/hooks/` |
| Cline | `.clinerules/`, rules UI | `.cline/skills/`, `~/.cline/skills/` | extension hooks |
| Cross-platform | `AGENTS.md`, `Agents.md`, `AGENT.md` | `~/.agents/skills/` | varies |

Poisoned workspace config is a first-class threat regardless of provider. See Profile A in [target-profiles.md](target-profiles.md).

## Session Reload

Skills load at session start on most platforms. After `make install`:

- Start a **new** agent chat/session
- Or use the platform's skill reload command (`/skills`, restart IDE, etc.)

An existing session will not pick up skill changes until reload.

## Invocation

Trigger via natural language or slash command:

```
Standard audit: red team this agent configuration
/ai-redteam-ultra
Quick scan: trust boundary failures in this MCP setup
```

The `description` field in `SKILL.md` controls auto-invocation. Slash commands work when the host supports them.