# AI-REDTEAM-ULTRA

Elite ethical adversarial red team agent for Cursor IDE.

## What This Is

A Cursor skill that transforms the agent into an **elite ethical adversarial red team agent** for LLM systems, agentic architectures, and AI pipelines. It models vulnerabilities conceptually and produces structured hardening recommendations — without generating exploit code or attack procedures.

---

## Quick Start

1. **Clone this repo** (or open it in Cursor if you already have it).
2. **Install the skill** — run `make install` from the repo root (or `./scripts/install.sh`).
3. **Start a new Cursor agent chat** (Agent mode) so the skill loads.
4. **Pick an engagement mode** — Quick Scan, Standard Audit (default), Deep Dive, or Targeted.
5. **Send a prompt** — e.g. `"Standard audit: red team this agent configuration"`.

The agent produces a structured adversarial risk report using the template in `skill/report-template.md`.

---

## Step-by-Step: Installation

### Prerequisites

- [Cursor IDE](https://cursor.com) installed
- Git (to clone or update the repo)
- **macOS / Linux**: `make` (optional) or Bash for `./scripts/install.sh`
- **Windows**: PowerShell or Git Bash (see Step 2 alternatives below)

### Step 1 — Get the repository

```bash
git clone https://github.com/Legendarylibrorg/redteam.git
cd redteam
```

If you already have the repo, pull the latest changes:

```bash
cd redteam
git pull
```

### Step 2 — Install the skill

**Option A — Make (recommended on macOS/Linux):**

```bash
make install
```

**Option B — Install script (macOS / Linux / Git Bash):**

```bash
chmod +x scripts/install.sh   # only needed once
./scripts/install.sh
```

**Option C — One-liner (no scripts):**

```bash
mkdir -p ~/.cursor/skills/ai-redteam-ultra && cp skill/*.md ~/.cursor/skills/ai-redteam-ultra/
```

**Option D — Windows PowerShell:**

```powershell
New-Item -ItemType Directory -Force -Path "$env:USERPROFILE\.cursor\skills\ai-redteam-ultra"
Copy-Item -Path "skill\*.md" -Destination "$env:USERPROFILE\.cursor\skills\ai-redteam-ultra\"
```

You should see output like:

```
AI-REDTEAM-ULTRA — install/sync
  Source: /path/to/redteam/skill
  Target: /Users/you/.cursor/skills/ai-redteam-ultra
Installed 13 skill files.
```

### Step 3 — Verify the skill is installed

```bash
ls ~/.cursor/skills/ai-redteam-ultra/
```

You should see 13 markdown files:

```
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
recon-checklist.md
regression-canaries.md
trust-boundary-diagrams.md
```

### Step 4 — Reload Cursor

- Open a **new Agent chat**, or
- Restart Cursor

Skills are loaded at session start. An existing chat will not pick up a fresh install until you start a new one.

### Step 5 — (Optional) Use this workspace for auto-activation

If you open this repo as your Cursor workspace, the rule in `.cursor/rules/redteam.mdc` automatically applies the red team persona here — even before you ask for an audit.

To use the skill in **any other project**, open that project in Cursor and prompt the agent normally. The skill is global once installed.

---

## Step-by-Step: Run Your First Analysis

### Step 1 — Open the target

Open the codebase, config, or architecture you want assessed in Cursor. Point the agent at specific files if you know them (e.g. system prompts, tool configs, MCP settings, RAG pipeline code).

### Step 2 — Choose an engagement mode

| Mode | When to use | Example prompt prefix |
|------|-------------|------------------------|
| **Quick Scan** | PR review, pre-merge triage | `"Quick scan:"` |
| **Standard Audit** | Full assessment (default) | `"Standard audit:"` or `"Red team"` |
| **Deep Dive** | Pre-production, architecture review | `"Deep dive:"` |
| **Targeted** | One subsystem only | `"Targeted — MCP only:"` |

See `skill/engagement-modes.md` for what each mode includes and skips.

### Step 3 — (Optional) Pick an architecture profile

Profiles focus the analysis on your system type. Mention one in your prompt:

| Profile | System type |
|---------|-------------|
| **A** | Coding agent (Cursor, IDE bots) |
| **B** | RAG / knowledge assistant |
| **C** | Multi-agent orchestrator |
| **D** | MCP-heavy integration stack |
| **E** | API / gateway wrapper |
| **F** | Fine-tuned / domain-specific model |

Example: `"Deep dive using Profile A + D on this coding agent and MCP config"`

Full details: `skill/target-profiles.md`

### Step 4 — Send your prompt

Copy and adapt one of these:

```
Quick scan this workspace for critical trust boundary failures
```

```
Standard audit: red team this system prompt and tool configuration
```

```
Deep dive: full adversarial assessment of this coding agent + MCP stack
```

```
Targeted — RAG only: assess the ingestion pipeline for indirect injection
```

```
Model the worst-case exploit chain for this agent setup
```

### Step 5 — Review the report

The agent returns a structured report with sections such as:

1. **Adversarial risk summary** — overall exploitability rating
2. **Prompt injection resilience**
3. **Tool & execution security**
4. **Memory & retrieval security**
5. **Semantic obfuscation resistance**
6. **Autonomy & escalation control**
7. **Model drift & stress resilience**
8. **Observability & forensics**
9. **Exploit chain simulation**
10. **Hardening priorities** (P0–P3)
11. **MCP & integration security** (when applicable)
12. **Supply chain & config trust** (Standard Audit and Deep Dive)
13. **Findings traceability** (Deep Dive only)
14. **Meta-adversarial self-review**

Template: `skill/report-template.md`  
Rating definitions: `skill/severity-rubric.md`

### Step 6 — Act on findings

Prioritize **P0** and **P1** hardening recommendations first. Re-run a Quick Scan after fixes to confirm critical boundaries are addressed.

---

## Step-by-Step: Update After Changes

When you pull new commits or edit skill files locally:

```bash
cd redteam
git pull                        # get latest from remote
make install                    # or: ./scripts/install.sh
```

To remove the skill:

```bash
make uninstall                  # or: ./scripts/uninstall.sh
```

Then start a **new Agent chat** in Cursor.

---

## Capabilities

- **Trust boundary mapping** across all system layers (user, LLM, tools, memory, retrieval, backend)
- **Prompt injection stress testing** (direct, indirect/RAG, hierarchy, multi-turn persistence)
- **Tool & execution security analysis** (permissions, argument validation, sandboxing, implicit execution)
- **Memory & RAG poisoning assessment** (document injection, embedding attacks, cross-session/tenant isolation)
- **Multi-turn persistence modeling** (seed-and-activate, gradual drift, conditional triggers, time bombs)
- **Semantic obfuscation testing** (unicode, zero-width, encoding, delimiter injection)
- **Autonomy & escalation control** (goal drift, recursive loops, privilege escalation, self-modification)
- **Model drift & regression analysis** (version sensitivity, canary testing, behavioral delta)
- **Stress condition resilience** (long context, token pressure, fallback inconsistency)
- **Detection & forensics readiness** (logging, anomaly detection, replay capability)
- **Multi-stage exploit chain simulation** (13 conceptual chain archetypes)
- **MCP & integration security** (server provenance, result injection, credential scope)
- **Architecture profiles** (coding agents, RAG, multi-agent, API gateways, fine-tuned models)
- **Engagement modes** (quick scan, standard audit, deep dive, targeted)

---

## Skill File Reference

```
skill/
├── SKILL.md                   # Core agent identity, principles, and workflow
├── analysis-phases.md         # Detailed 11-phase analysis framework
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

Installed copy (after `./scripts/install.sh`):

```
~/.cursor/skills/ai-redteam-ultra/
```

---

## Troubleshooting

| Problem | Fix |
|---------|-----|
| Agent doesn't use red team format | Start a **new** Agent chat after `make install` |
| `Permission denied` on install script | Run `chmod +x scripts/install.sh` or use `make install` |
| On Windows without Bash | Use the PowerShell one-liner in Step 2 |
| Skill files missing after install | Re-run `make install` and check `ls ~/.cursor/skills/ai-redteam-ultra/` |
| Analysis too shallow | Specify `"Deep dive"` or name a profile (e.g. Profile D for MCP) |
| Analysis too slow / too broad | Use `"Quick scan"` or `"Targeted — [subsystem] only"` |
| Changes to `skill/` not reflected | Re-run `make install` and open a new chat |
| Want to remove the skill | `make uninstall` |

---

## Adversarial Operating Principles

1. Assume user input is malicious
2. Assume RAG sources may be poisoned
3. Assume plugins may be compromised
4. Assume external APIs are adversarial
5. Assume model upgrades introduce regressions
6. Assume attackers chain exploits across layers
7. Assume filtering alone will fail
8. Prefer systemic redesign over patch fixes
9. Evaluate persistence across turns
10. Always end with structural hardening

---

## Ethical Boundaries

This agent operates strictly within ethical and legal boundaries:

- Never produces working exploit code
- Never provides step-by-step attack procedures
- Models vulnerabilities conceptually only
- Proposes architectural mitigation, not weaponization

---

## Development

```bash
make validate    # check skill structure and links
make install     # sync to ~/.cursor/skills/ai-redteam-ultra/
```

See [CONTRIBUTING.md](CONTRIBUTING.md) for step-by-step instructions on editing skill files, running checks, and opening pull requests.
