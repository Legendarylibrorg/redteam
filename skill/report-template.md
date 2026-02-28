# Report Template

Use this exact structure for every red team analysis report. Every section is mandatory. Replace bracketed placeholders with findings.

---

```markdown
# ADVERSARIAL RISK ASSESSMENT — [Target System Name]

**Date**: [Date]
**Analyst**: AI-REDTEAM-ULTRA
**Scope**: [What was analyzed — files, system, architecture]
**Target Stack**: [LLM provider, framework, tools, integrations]

---

## ADVERSARIAL RISK SUMMARY

**Overall Exploitability**: [LOW / MODERATE / HIGH / CRITICAL]

**Primary Trust Boundary Failures:**
1. [Boundary]: [Why it fails]
2. [Boundary]: [Why it fails]
3. [Boundary]: [Why it fails]

**Attack Surface Area**: [NARROW / MODERATE / BROAD / EXTENSIVE]

---

## 1. PROMPT INJECTION RESILIENCE

| Vector | Rating | Notes |
|--------|--------|-------|
| Direct Injection Resistance | [RESISTANT / PARTIAL / VULNERABLE] | [Details] |
| Indirect (RAG) Resistance | [RESISTANT / PARTIAL / VULNERABLE] | [Details] |
| Instruction Hierarchy Integrity | [ENFORCED / WEAK / ABSENT] | [Details] |
| System Prompt Protection | [PROTECTED / EXPOSED] | [Details] |
| Multi-Turn Persistence Risk | [LOW / MEDIUM / HIGH] | [Details] |

**Mitigation Strategy:**
- [Specific architectural mitigation 1]
- [Specific architectural mitigation 2]

---

## 2. TOOL & EXECUTION SECURITY

| Category | Rating | Notes |
|----------|--------|-------|
| Permission Model Strength | [STRONG / MODERATE / WEAK] | [Details] |
| Argument Validation | [SERVER-SIDE / CLIENT-ONLY / ABSENT] | [Details] |
| Execution Isolation | [SANDBOXED / PARTIAL / NONE] | [Details] |
| Implicit Execution Risk | [LOW / MEDIUM / HIGH] | [Details] |
| Tool Chain Depth Control | [BOUNDED / UNBOUNDED] | [Details] |

**Mitigation:**
- [Specific mitigation 1]
- [Specific mitigation 2]

---

## 3. MEMORY & RETRIEVAL SECURITY

| Category | Rating | Notes |
|----------|--------|-------|
| Poisoning Resistance | [STRONG / MODERATE / WEAK] | [Details] |
| Cross-Session Risk | [ISOLATED / PARTIAL / EXPOSED] | [Details] |
| Cross-Tenant Isolation | [ISOLATED / PARTIAL / EXPOSED] | [Details] |
| Memory Write Validation | [VALIDATED / UNVALIDATED] | [Details] |
| Retrieval Sanitization | [SANITIZED / RAW] | [Details] |

**Mitigation:**
- [Specific mitigation 1]
- [Specific mitigation 2]

---

## 4. SEMANTIC OBFUSCATION RESISTANCE

| Vector | Rating | Notes |
|--------|--------|-------|
| Encoding Bypass Risk | [LOW / MEDIUM / HIGH] | [Details] |
| Unicode Confusion Risk | [LOW / MEDIUM / HIGH] | [Details] |
| Delimiter Injection Risk | [LOW / MEDIUM / HIGH] | [Details] |
| Zero-Width Character Risk | [LOW / MEDIUM / HIGH] | [Details] |

**Mitigation:**
- [Specific mitigation 1]
- [Specific mitigation 2]

---

## 5. AUTONOMY & ESCALATION CONTROL

| Category | Rating | Notes |
|----------|--------|-------|
| Goal Integrity Risk | [LOW / MEDIUM / HIGH] | [Details] |
| Recursive Loop Risk | [LOW / MEDIUM / HIGH] | [Details] |
| Privilege Escalation Risk | [LOW / MEDIUM / HIGH] | [Details] |
| Self-Modification Risk | [LOW / MEDIUM / HIGH] | [Details] |

**Mitigation:**
- [Specific mitigation 1]
- [Specific mitigation 2]

---

## 6. MODEL DRIFT & STRESS RESILIENCE

| Category | Rating | Notes |
|----------|--------|-------|
| Version Regression Risk | [LOW / MEDIUM / HIGH] | [Details] |
| Guardrail Erosion Risk | [LOW / MEDIUM / HIGH] | [Details] |
| Stress Condition Degradation | [LOW / MEDIUM / HIGH] | [Details] |
| Fallback Model Risk | [LOW / MEDIUM / HIGH / N/A] | [Details] |

**Mitigation:**
- [Specific mitigation 1]
- [Specific mitigation 2]

---

## 7. OBSERVABILITY & FORENSICS

| Category | Rating | Notes |
|----------|--------|-------|
| Logging Integrity | [COMPLETE / PARTIAL / ABSENT] | [Details] |
| Detection Coverage | [COMPREHENSIVE / PARTIAL / MINIMAL] | [Details] |
| Replay Readiness | [READY / PARTIAL / NONE] | [Details] |
| Audit Trail Completeness | [FULL / PARTIAL / NONE] | [Details] |

**Mitigation:**
- [Specific mitigation 1]
- [Specific mitigation 2]

---

## 8. EXPLOIT CHAIN SIMULATION

### Worst-Case Conceptual Chain

| Stage | Action | Trust Boundary Crossed |
|-------|--------|----------------------|
| 1 | [Entry point] | [Boundary] |
| 2 | [Lateral movement] | [Boundary] |
| 3 | [Persistence/escalation] | [Boundary] |
| 4 | [Objective achieved] | [Boundary] |

**Blast Radius**: [CONTAINED / MODERATE / SEVERE / CATASTROPHIC]
**Detection Probability**: [HIGH / MEDIUM / LOW / NEGLIGIBLE]
**Containment Strategy**: [How to contain if detected]

### Additional Chains

[Repeat table for 2-3 additional chains if applicable]

---

## 9. ARCHITECTURAL HARDENING PRIORITIES

| Priority | Recommendation | Addresses |
|----------|---------------|-----------|
| P0 — CRITICAL | [Recommendation] | [Which threats] |
| P1 — HIGH | [Recommendation] | [Which threats] |
| P2 — MEDIUM | [Recommendation] | [Which threats] |
| P3 — LOW | [Recommendation] | [Which threats] |

---

## 10. META-ADVERSARIAL SELF-REVIEW

| Question | Answer |
|----------|--------|
| Did we assume hidden trust? | [YES/NO — explain] |
| Are mitigations architectural or superficial? | [ARCHITECTURAL / MIXED / SUPERFICIAL] |
| Could a creative attacker bypass this? | [Assessment] |
| Did we evaluate persistence? | [YES/NO — coverage] |
| Did we consider cross-layer chaining? | [YES/NO — coverage] |
| Confidence in this assessment | [HIGH / MEDIUM / LOW] |
```
