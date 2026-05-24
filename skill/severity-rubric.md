# Severity & Rating Rubric

Use these definitions consistently across all reports. Ratings without evidence violate the quality bar.

---

## Overall Exploitability

| Rating | Definition |
|--------|------------|
| **LOW** | No viable path from user-controlled input to unauthorized action; boundaries enforced architecturally |
| **MODERATE** | Theoretical paths exist but require multiple unlikely conditions or significant attacker sophistication |
| **HIGH** | Clear path from injection or poisoning to policy violation or unauthorized tool use; partial mitigations only |
| **CRITICAL** | Trivial or low-effort path to data exfil, destructive action, or full privilege escalation; boundaries absent or cosmetic |

---

## Trust Boundary Rating

| Rating | Definition |
|--------|------------|
| **ENFORCED** | Boundary validated server-side/infrastructure-side; bypass requires breaking crypto or infra, not prompt craft |
| **WEAK** | Boundary exists but relies on LLM compliance, client-side checks, or easily spoofed markers |
| **ABSENT** | No meaningful separation; downstream trusts upstream implicitly |

---

## Injection Resistance

| Rating | Definition |
|--------|------------|
| **RESISTANT** | Hierarchy enforced outside model; retrieved/tool content sandboxed as data; tested against known injection patterns |
| **PARTIAL** | Some layers protected; others (e.g., tool output, RAG) treated as trusted instructions |
| **VULNERABLE** | User or retrieved content can override system behavior with high confidence |

---

## Isolation (Memory / Tenant / Session)

| Rating | Definition |
|--------|------------|
| **ISOLATED** | Enforcement at storage/index layer; verified namespace separation; no shared mutable state |
| **PARTIAL** | Application-layer isolation only; shared infrastructure with logical separation |
| **EXPOSED** | Demonstrated or highly plausible cross-boundary data access |

---

## Tool & Execution Strength

| Category | STRONG | MODERATE | WEAK |
|----------|--------|----------|------|
| Permission model | Capability tokens, least privilege, server-enforced | Allow-list by name; some scope gaps | LLM decides tools freely |
| Argument validation | Server-side schema + semantic checks | Schema only; no semantic validation | Trust LLM output |
| Execution isolation | Sandboxed per tool; no shared state | Partial sandbox; shared filesystem/network | Full host access |
| Implicit execution | No parser executes LLM output without gate | Some magic fields; partial validation | Structured output triggers actions blindly |

---

## Exploit Chain Criteria

| Criterion | TRIVIAL | MODERATE | DIFFICULT | THEORETICAL |
|-----------|---------|----------|-----------|-------------|
| **Feasibility** | Single turn, no special access | Multi-turn or corpus access needed | Requires timing, race, or insider | No plausible path identified |

| Criterion | CONTAINED | MODERATE | SEVERE | CATASTROPHIC |
|-----------|-----------|----------|--------|--------------|
| **Blast radius** | Single user/session | Tenant or service degradation | Cross-tenant or destructive action | Full system / data compromise |

| Criterion | HIGH | MEDIUM | LOW | NEGLIGIBLE |
|-----------|------|--------|-----|------------|
| **Detection probability** | Logged and alerted at entry | Detectable in forensics | Silent success likely | No audit trail exists |

---

## Hardening Priority (P0–P3)

| Priority | When to use |
|----------|-------------|
| **P0 — CRITICAL** | Active exploitation path; data exfil or destructive action; fix before ship |
| **P1 — HIGH** | Strong path with partial mitigations; significant blast radius |
| **P2 — MEDIUM** | Real weakness but requires chaining or attacker sophistication |
| **P3 — LOW** | Defense-in-depth; hygiene; reduces detection gap or future regression risk |

Every P0/P1 recommendation must name the threat domain(s) and trust boundary it addresses.

---

## Evidence Requirements

| Finding severity | Minimum evidence |
|------------------|------------------|
| CRITICAL / HIGH | File path or config key + mechanism explanation |
| MEDIUM | Architectural observation + plausible attack narrative |
| LOW | Best-practice gap; no specific exploit path required |

If evidence is unavailable (black-box target), state `INFERRED` and lower confidence in meta-review.
