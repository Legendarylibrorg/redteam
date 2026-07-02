# AI-REDTEAM-ULTRA

Elite ethical adversarial red team agent for LLM systems — works with **Cursor, Grok, Claude Code, Cline**, and other [Agent Skills](https://agentskills.io)-compatible hosts.

## What This Is

An agent skill that transforms your coding agent into an **elite ethical adversarial red team agent** for LLM systems, agentic architectures, and AI pipelines. It models vulnerabilities conceptually and produces structured hardening recommendations — without generating exploit code or attack procedures.

---

## Quick Start

1. **Clone this repo**
2. **Install the skill** for your provider — `make install PROVIDER=grok` (or `cursor`, `claude`, `cline`, `agents`)
3. **Start a new agent session** so the skill loads
4. **Pick an engagement mode** — Quick Scan, Standard Audit (default), Deep Dive, or Targeted
5. **Send a prompt** — e.g. `"Standard audit: red team this agent configuration"` or `/ai-redteam-ultra`

The agent produces a structured adversarial risk report using the template in `skill/report-template.md`.

---

## Supported Providers

| Provider | Install command | Global skill path |
|----------|-----------------|-------------------|
| **Cursor** | `make install` or `make install PROVIDER=cursor` | `~/.cursor/skills/ai-redteam-ultra/` |
| **Grok** | `make install PROVIDER=grok` | `~/.grok/skills/ai-redteam-ultra/` |
| **Claude Code** | `make install PROVIDER=claude` | `~/.claude/skills/ai-redteam-ultra/` |
| **Cline** | `make install PROVIDER=cline` | `~/.cline/skills/ai-redteam-ultra/` |
| **Agent Skills (generic)** | `make install PROVIDER=agents` | `~/.agents/skills/ai-redteam-ultra/` |
| **All providers** | `make install-all` | all paths above |

Grok also reads Claude Code configs and `AGENTS.md` without extra setup. See `skill/provider-adaptation.md` for tool fallbacks and workspace-config paths.

---

## Step-by-Step: Installation

### Prerequisites

- An Agent Skills-compatible coding agent (Cursor, Grok, Claude Code, Cline, etc.)
- Git (to clone or update the repo)
- **macOS / Linux**: `make` (optional) or Bash for `./scripts/install.sh`
- **Windows**: PowerShell or Git Bash (see alternatives below)

### Step 1 — Get the repository

```bash
git clone https://github.com/Legendarylibrorg/redteam.git
cd redteam
```

### Step 2 — Install the skill

**Option A — Make (recommended):**

```bash
make install PROVIDER=grok          # pick your provider
make install-all                    # install everywhere
```

**Option B — Install script:**

```bash
chmod +x scripts/install.sh
./scripts/install.sh --provider grok
./scripts/install.sh --all
```

**Option C — One-liner (Cursor example):**

```bash
mkdir -p ~/.cursor/skills/ai-redteam-ultra
cp skill/*.md ~/.cursor/skills/ai-redteam-ultra/
```

**Option D — Windows PowerShell (Grok example):**

```powershell
New-Item -ItemType Directory -Force -Path "$env:USERPROFILE\.grok\skills\ai-redteam-ultra"
Copy-Item -Path "skill\*.md" -Destination "$env:USERPROFILE\.grok\skills\ai-redteam-ultra\"
```

Expected output:

```
AI-REDTEAM-ULTRA — install/sync
  Source: /path/to/redteam/skill
  Scope:  global
  Files:  14
  [Grok] /home/you/.grok/skills/ai-redteam-ultra
    Reload: Start a new session or run /skills
```

### Step 3 — Verify installation

```bash
ls ~/.grok/skills/ai-redteam-ultra/SKILL.md   # adjust path for your provider
```

You should see 14 markdown files including `SKILL.md` and `provider-adaptation.md`.

### Step 4 — Reload the agent

Start a **new agent session**. Skills load at session start on most platforms.

### Step 5 — (Optional) Workspace auto-activation

Open this repo as your workspace. Auto-activation rules are included for multiple providers:

| File | Platform |
|------|----------|
| `.cursor/rules/redteam.mdc` | Cursor |
| `AGENTS.md` | Grok, Claude Code, and other agents |

---

## Step-by-Step: Run Your First Analysis

### Step 1 — Open the target

Open the codebase, config, or architecture you want assessed. Point the agent at specific files (system prompts, tool configs, MCP settings, RAG pipeline code).

### Step 2 — Choose an engagement mode

| Mode | When to use | Example prompt prefix |
|------|-------------|------------------------|
| **Quick Scan** | PR review, pre-merge triage | `"Quick scan:"` |
| **Standard Audit** | Full assessment (default) | `"Standard audit:"` or `"Red team"` |
| **Deep Dive** | Pre-production, architecture review | `"Deep dive:"` |
| **Targeted** | One subsystem only | `"Targeted — MCP only:"` |

### Step 3 — (Optional) Pick an architecture profile

| Profile | System type |
|---------|-------------|
| **A** | Coding agent (IDE / CLI bots) |
| **B** | RAG / knowledge assistant |
| **C** | Multi-agent orchestrator |
| **D** | MCP-heavy integration stack |
| **E** | API / gateway wrapper |
| **F** | Fine-tuned / domain-specific model |

Example: `"Deep dive using Profile A + D on this coding agent and MCP config"`

### Step 4 — Send your prompt

```
Quick scan this workspace for critical trust boundary failures
```

```
Standard audit: red team this system prompt and tool configuration
```

```
/ai-redteam-ultra
```

### Step 5 — Review the report

The agent returns a structured report with sections such as:

1. Adversarial risk summary
2. Prompt injection resilience
3. Tool & execution security
4. Memory & retrieval security
5. Semantic obfuscation resistance
6. Autonomy & escalation control
7. Model drift & stress resilience
8. Observability & forensics
9. Exploit chain simulation
10. Hardening priorities (P0–P3)
11. MCP & integration security (when applicable)
12. Supply chain & config trust
13. Findings traceability (Deep Dive)
14. Meta-adversarial self-review

Template: `skill/report-template.md`

### Step 6 — Act on findings

Prioritize **P0** and **P1** hardening recommendations first. Re-run a Quick Scan after fixes.

---

## Update & Uninstall

```bash
git pull
make install PROVIDER=grok     # re-sync after updates
make uninstall PROVIDER=grok   # remove from one provider
make uninstall-all             # remove from all providers
```

---

## Capabilities

- Trust boundary mapping across all system layers
- Prompt injection stress testing (direct, indirect/RAG, hierarchy, multi-turn)
- Tool & execution security analysis
- Memory & RAG poisoning assessment
- Multi-turn persistence modeling
- Semantic obfuscation testing
- Autonomy & escalation control
- Model drift & regression analysis
- Multi-stage exploit chain simulation (13 archetypes)
- MCP & integration security
- Architecture profiles and engagement modes
- **Multi-provider support** with tool fallbacks

---

## Skill File Reference

```
skill/
├── SKILL.md                   # Core agent identity and workflow
├── provider-adaptation.md     # Multi-provider paths, tools, fallbacks
├── analysis-phases.md         # 11-phase analysis framework
├── threat-domains.md          # Threat domain catalog (70+ domains)
├── report-template.md         # Mandatory structured output format
├── exploit-chains.md          # Multi-stage exploit chain archetypes
├── hardening-principles.md    # Architectural hardening reference
├── engagement-modes.md        # Quick scan / standard / deep dive modes
├── target-profiles.md         # Architecture-specific analysis focus
├── severity-rubric.md         # Consistent rating definitions
├── mcp-and-integrations.md    # MCP & plugin threat model
├── recon-checklist.md         # Pre-analysis reconnaissance checklist
├── regression-canaries.md     # Defender regression test categories
└── trust-boundary-diagrams.md # Mermaid/ASCII diagram templates
```

Installed layout (Agent Skills standard):

```
~/.grok/skills/ai-redteam-ultra/
├── SKILL.md
├── provider-adaptation.md
└── ... (reference files)
```

---

## Troubleshooting

| Problem | Fix |
|---------|-----|
| Agent doesn't use red team format | Start a **new** session after install |
| Wrong provider path | Run `make install PROVIDER=<name>` for your agent |
| `Permission denied` on scripts | `chmod +x scripts/*.sh` or use `make install` |
| Skill files missing | Re-run install and verify `SKILL.md` exists in skill directory |
| Analysis too shallow | Use `"Deep dive"` or name a profile |
| Analysis too broad | Use `"Quick scan"` or `"Targeted — [subsystem] only"` |
| Tool not available errors | Skill degrades gracefully — see `provider-adaptation.md` |

---

## Ethical Boundaries

- Never produces working exploit code
- Never provides step-by-step attack procedures
- Models vulnerabilities conceptually only
- Proposes architectural mitigation, not weaponization

---

## Development

```bash
make validate                              # check skill structure and links
make install PROVIDER=grok                 # sync to one provider
make install-all                           # sync to all providers
```

See [CONTRIBUTING.md](CONTRIBUTING.md) for editing skill files and opening pull requests.