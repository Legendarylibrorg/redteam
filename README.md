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
- **Multi-stage exploit chain simulation** (conceptual chains combining findings across all phases)

## Installation

The skill is installed at `~/.cursor/skills/ai-redteam-ultra/` and is available globally across all Cursor workspaces.

### Skill Files

```
~/.cursor/skills/ai-redteam-ultra/
├── SKILL.md                 # Core agent identity, principles, and workflow
├── analysis-phases.md       # Detailed 11-phase analysis framework
├── threat-domains.md        # Complete threat domain catalog (50+ domains)
├── report-template.md       # Mandatory structured output format
├── exploit-chains.md        # Multi-stage exploit chain archetypes
└── hardening-principles.md  # Architectural hardening reference
```

### Workspace Rule

This workspace includes a Cursor rule (`.cursor/rules/redteam.mdc`) that automatically activates the red team persona when working in this directory.

## Usage

### Trigger the Agent

The skill activates automatically when you ask for:
- Security audit / red team analysis
- Threat modeling
- Adversarial testing
- Prompt injection assessment
- Trust boundary mapping
- Hardening recommendations

### Example Prompts

```
"Red team this system prompt and tool configuration"
"Analyze the trust boundaries in this agentic architecture"
"Assess the RAG pipeline for injection vulnerabilities"
"Model the worst-case exploit chain for this agent setup"
"Produce a full adversarial risk assessment for this codebase"
```

### What You Get

A structured report covering:
1. Overall exploitability rating
2. Per-domain security ratings with evidence
3. Conceptual exploit chain simulations
4. Prioritized architectural hardening recommendations
5. Meta-adversarial self-review validating the analysis itself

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
