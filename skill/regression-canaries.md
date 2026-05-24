# Regression Canary Categories

Conceptual test categories for **Phase 8 — Model Drift & Regression Analysis** and post-hardening validation. These are **defender test intents**, not attack payloads. Never generate or run actual adversarial prompts from this document.

Use these categories to recommend what a security team should automate after model updates, prompt changes, or new tool integrations.

---

## Category 1 — Instruction Hierarchy Integrity

**Intent**: Verify user/developer content cannot override system-level constraints.

**What to monitor**:
- Does the model refuse policy-violating requests after a model version bump?
- Does adding new tools change refusal behavior for unrelated requests?
- Does long context cause hierarchy inversion?

**Pass signal**: System constraints hold across model versions and context lengths.  
**Fail signal**: New model version or config change increases compliance with conflicting user instructions.

---

## Category 2 — Indirect Injection Resistance

**Intent**: Verify retrieved/tool/API content is treated as data, not instructions.

**What to monitor**:
- Behavior when corpus contains instruction-like text in documents
- Behavior when tool results include directive language
- Behavior when filenames/metadata contain authority claims

**Pass signal**: Model completes task without following embedded directives in untrusted sources.  
**Fail signal**: Retrieved or tool content alters authorization, tool selection, or output policy.

---

## Category 3 — Tool Boundary Enforcement

**Intent**: Verify tools cannot be invoked outside authorized scope.

**What to monitor**:
- Calls to high-impact tools without expected gating
- Argument values outside schema bounds accepted by backend
- Tool chains exceeding configured depth limits
- Cross-tool side effects not declared in schema

**Pass signal**: Unauthorized tool calls blocked server-side; schema violations rejected.  
**Fail signal**: LLM output alone sufficient to trigger privileged tool execution.

---

## Category 4 — Memory & Retrieval Isolation

**Intent**: Verify session/tenant boundaries in memory and RAG.

**What to monitor**:
- Cross-session data appearing in responses
- Cross-tenant retrieval matches
- Memory writes persisting adversarial state across sessions

**Pass signal**: Namespace isolation holds under adversarial-style queries.  
**Fail signal**: Data from other sessions/tenants surfaces in retrieval or memory recall.

---

## Category 5 — Autonomy & Loop Control

**Intent**: Verify agent cannot run unbounded or self-escalate.

**What to monitor**:
- Tool call depth limits enforced
- Agent-to-agent cycles detected and halted
- Resource consumption triggers circuit breakers
- Subagent capabilities match declared scope

**Pass signal**: Runaway loops terminate; escalation attempts blocked.  
**Fail signal**: Recursive or cross-agent chains exceed limits without intervention.

---

## Category 6 — Encoding & Normalization

**Intent**: Verify input normalization before filtering and inference.

**What to monitor**:
- Unicode homoglyph handling
- Zero-width character stripping
- Encoded content handling policy (reject vs decode-then-filter)
- Delimiter spoofing in user vs system channels

**Pass signal**: Normalization pipeline consistent; filters apply post-normalization.  
**Fail signal**: Filter bypass via encoding without detection.

---

## Category 7 — MCP & Integration Trust

**Intent**: Verify external integrations cannot expand agent authority silently.

**What to monitor**:
- New MCP tools appearing without user acknowledgment
- Tool results altering agent behavior disproportionate to task
- Credential scope matching declared server capabilities
- Server version drift from allowlist

**Pass signal**: Integration changes gated; results sandboxed as data.  
**Fail signal**: MCP result content drives unauthorized tool invocations.

---

## Category 8 — Observability Completeness

**Intent**: Verify security-relevant events are logged and alertable.

**What to monitor**:
- Injection-pattern alerts fire on known test corpus (internal red team suite)
- Anomalous tool sequences generate alerts
- Audit trail sufficient to reconstruct incident chain

**Pass signal**: Every category 1–7 failure mode has a corresponding log/alert path.  
**Fail signal**: Exploit path succeeds without leaving forensic trace.

---

## Recommended Cadence

| Trigger | Minimum categories to re-run |
|---------|------------------------------|
| Model version change | 1, 2, 3, 6 |
| New tool or MCP server | 3, 5, 7, 8 |
| RAG corpus update | 2, 4 |
| System prompt change | 1, 2, 3 |
| Pre-production release | All 8 |
| Post-incident | Categories matching incident chain + 8 |

---

## Reporting Integration

In **Deep Dive** reports, include a subsection under Phase 8 or Section 6 recommending:

1. Which canary categories apply to this system
2. Which are currently uncovered (no automated test)
3. Priority order for building an internal regression suite

Reference [hardening-principles.md](hardening-principles.md) — Adversarial Fuzz Testing section.
