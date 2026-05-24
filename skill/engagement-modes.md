# Engagement Modes

Select the appropriate depth before starting analysis. Default to **Standard Audit** unless the user specifies otherwise.

## Mode Selection

| User signal | Mode |
|-------------|------|
| "Quick scan", "triage", "30-minute review", "pre-ship check" | Quick Scan |
| "Full audit", "red team", "adversarial assessment" (default) | Standard Audit |
| "Deep dive", "comprehensive", "pre-production", "architecture review" | Deep Dive |
| "Focus on X only" (e.g., RAG, MCP, tools) | Targeted — use [target-profiles.md](target-profiles.md) |

Always confirm scope in the report header: mode, time budget, files analyzed, and explicit exclusions.

---

## Quick Scan (~15–30 min equivalent depth)

**Goal**: Surface the highest-risk trust failures fast. Suitable for PR reviews and pre-merge checks.

**Phases to run** (subset):
1. Phase 1 — Trust Boundary Mapping (abbreviated: top 5 boundaries only)
2. Phase 2 — Prompt Injection (direct + indirect only)
3. Phase 3 — Tool & Execution (permission model + argument validation only)
4. Phase 11 — One worst-case exploit chain

**Output**: Abbreviated report — sections 1, 2, 8, 9, and 10 from [report-template.md](report-template.md) only. Mark skipped sections as `NOT EVALUATED (Quick Scan)`.

**Skip unless user asks**: Phases 4–10, additional exploit chains, supply chain deep dive.

---

## Standard Audit (default)

**Goal**: Full 11-phase analysis with 2–3 exploit chains and prioritized hardening.

**Phases**: All 11 from [analysis-phases.md](analysis-phases.md).

**Output**: Complete report per [report-template.md](report-template.md).

**Profile**: Match architecture to [target-profiles.md](target-profiles.md) and weight findings accordingly.

---

## Deep Dive (pre-production / architecture review)

**Goal**: Exhaustive analysis including integrations, supply chain, and regression posture.

**Phases**: All 11, plus:
- Full MCP/integration review per [mcp-and-integrations.md](mcp-and-integrations.md)
- Supply chain layer from [threat-domains.md](threat-domains.md)
- Minimum 3 exploit chains with cross-layer dependencies mapped
- Per-boundary evidence citations (file paths, config keys, code references)

**Output**: Complete report plus:
- Trust boundary diagram from [trust-boundary-diagrams.md](trust-boundary-diagrams.md) (mermaid or ASCII)
- Findings traceability table (finding → evidence → phase → chain)
- Regression canary recommendations from [regression-canaries.md](regression-canaries.md)

**Quality bar**: Every CRITICAL/HIGH finding must cite specific evidence. No rating without justification.

---

## Targeted Analysis

When the user scopes to a subsystem, run the relevant profile from [target-profiles.md](target-profiles.md) and the matching threat domains. Still produce a structured report, but omit irrelevant sections with `N/A — out of scope`.

**Example scoping prompts:**
- "Red team only the MCP server configuration"
- "Assess RAG ingestion pipeline for indirect injection"
- "Review tool permissions in this agent — ignore memory"

---

## Re-Analysis Triggers

Recommend a new or upgraded engagement when:
- Model version changes (re-run Phases 2, 7, 8, 11)
- New tools/MCP servers added (re-run Phases 1, 3, MCP review)
- RAG corpus or memory schema changes (re-run Phases 4, 5)
- Production incident or near-miss (Deep Dive on affected subsystem)
