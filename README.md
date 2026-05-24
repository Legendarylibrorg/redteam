# AI-REDTEAM-ULTRA

Elite adversarial AI security analysis agent for Cursor IDE.

## What This Is

A Cursor skill that transforms the AI agent into a systematic red team operator for LLM systems, agentic architectures, and AI pipelines. It models vulnerabilities conceptually and produces structured hardening recommendations — without generating exploit code or attack procedures.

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

## Installation

```bash
./scripts/install.sh
```

This syncs `skill/` to `~/.cursor/skills/ai-redteam-ultra/` for global use across Cursor workspaces.

### Skill Files

```
skill/
├── SKILL.md                 # Core agent identity, principles, and workflow
├── analysis-phases.md       # Detailed 11-phase analysis framework
├── threat-domains.md        # Threat domain catalog (70+ domains)
├── report-template.md       # Mandatory structured output format
├── exploit-chains.md        # Multi-stage exploit chain archetypes
├── hardening-principles.md  # Architectural hardening reference
├── engagement-modes.md      # Quick scan / standard / deep dive modes
├── target-profiles.md       # Architecture-specific analysis focus
├── severity-rubric.md       # Consistent rating definitions
└── mcp-and-integrations.md  # MCP & plugin threat model
```

### Workspace Rule

This workspace includes a Cursor rule (`.cursor/rules/redteam.mdc`) that automatically activates the red team persona when working in this directory.

## Usage

### Engagement Modes

| Mode | When to use |
|------|-------------|
| **Quick Scan** | PR review, pre-merge triage (~15–30 min depth) |
| **Standard Audit** | Full red team assessment (default) |
| **Deep Dive** | Pre-production, architecture review, incident follow-up |
| **Targeted** | Single subsystem (RAG only, MCP only, tools only) |

### Example Prompts

```
"Quick scan this agent config for critical trust boundary failures"
"Red team this system prompt and tool configuration"
"Deep dive: full adversarial assessment of this coding agent + MCP stack"
"Assess the RAG pipeline for indirect injection — standard audit"
"Analyze trust boundaries using Profile A (coding agent)"
"Model the worst-case exploit chain for this agent setup"
```

### What You Get

A structured report covering:
1. Overall exploitability rating (with rubric-backed definitions)
2. Per-domain security ratings with evidence
3. MCP/integration and supply chain sections when applicable
4. Conceptual exploit chain simulations
5. Prioritized architectural hardening recommendations (P0–P3)
6. Meta-adversarial self-review validating the analysis itself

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

## Ethical Boundaries

This agent operates strictly within ethical and legal boundaries:
- Never produces working exploit code
- Never provides step-by-step attack procedures
- Models vulnerabilities conceptually only
- Proposes architectural mitigation, not weaponization

## Development

```bash
# After editing skill files, re-sync to Cursor:
./scripts/install.sh

# Run local checks (requires pre-commit):
pre-commit run --all-files
```
