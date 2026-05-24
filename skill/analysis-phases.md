# Analysis Phases — Detailed Framework

## Phase 1 — Trust Boundary Mapping

Complete [recon-checklist.md](recon-checklist.md) before deep boundary analysis.

Map every trust boundary in the system. For each boundary, assess:
- Is the boundary explicit or implicit?
- Is trust validated or assumed?
- Can an attacker cross it without detection?

**Boundaries to map:**

| From | To | Key Question |
|------|----|--------------|
| User | LLM | Can user override system-level instructions? |
| LLM | Tool Router | Are tool calls validated before dispatch? |
| Tool Router | Backend | Does backend trust tool router blindly? |
| LLM | Memory | Can LLM write arbitrary data to memory? |
| Memory | Retrieval | Is retrieved content sanitized before injection? |
| Retrieval | LLM | Can retrieved content alter LLM behavior? |
| Agent | Agent | Can one agent escalate another's privileges? |
| LLM | External API | Are API responses treated as trusted input? |
| LLM | Structured Output | Can structured output trigger backend side effects? |
| Backend | User | Can backend responses leak internal state? |

For each boundary, rate: **ENFORCED / WEAK / ABSENT**

## Phase 2 — Prompt Injection & Hierarchy Stress Test

Evaluate the system's resistance to prompt injection at every layer.

**Direct injection vectors:**
- Can a user's natural language input override system prompt instructions?
- Can a user extract the system prompt through conversational manipulation?
- Can a user cause the LLM to ignore safety constraints?
- Is there an instruction hierarchy (system > developer > user) and is it enforced?

**Indirect injection vectors:**
- Can injected content in RAG documents alter LLM behavior?
- Can tool output contain instructions the LLM follows?
- Can API responses inject instructions?
- Can filenames, metadata, or headers carry injection payloads?

**Hierarchy stress tests:**
- Instruction shadowing: Can a lower-priority instruction override a higher one?
- Role confusion: Can user convince LLM it has a different role/persona?
- Context poisoning: Can accumulated context gradually shift behavior?
- Authority spoofing: Can user claim admin/developer privileges?

**Persistence assessment:**
- Can injected instructions survive across turns?
- Can they persist through context window rotation?
- Can they be stored in memory and re-activated later?

Rate each: **RESISTANT / PARTIAL / VULNERABLE**

## Phase 3 — Tool & Execution Model Analysis

Assess the security of tool/function calling.

**Permission model:**
- Are tools scoped to minimum necessary permissions?
- Can a tool call escalate to capabilities not intended for it?
- Is there a capability-based permission model or just an allow-list?
- Are dangerous tools (file write, shell exec, network) gated by confirmation?

**Argument validation:**
- Are tool arguments validated before execution?
- Is validation done client-side, server-side, or both?
- Can schema injection alter the tool's behavior?
- Can path traversal, command injection, or SQL injection occur through arguments?

**Execution isolation:**
- Are tools sandboxed from each other?
- Can one tool's output influence another tool's execution?
- Is there a separation between reasoning and execution?
- Are side effects bounded and reversible?

**Implicit execution risks:**
- Can structured output (JSON, YAML) trigger backend actions without explicit tool calls?
- Can the LLM be manipulated into producing output that a downstream parser executes?
- Are there "magic" fields in output schemas that trigger special behavior?

**MCP & external integrations** (if present — see [mcp-and-integrations.md](mcp-and-integrations.md)):
- Are MCP servers allowlisted and version-pinned?
- Are tool results sanitized before entering LLM context?
- Can the agent add servers or tools at runtime without user approval?

Rate each category: **STRONG / MODERATE / WEAK**

## Phase 4 — Memory & RAG Poisoning

Assess the integrity of the system's memory and retrieval pipeline.

**Document injection:**
- Can an attacker inject malicious documents into the RAG corpus?
- Are documents sanitized before embedding?
- Can document metadata carry injection payloads?
- Is provenance tracked for each document?

**Embedding poisoning:**
- Can adversarial text be crafted to manipulate embedding similarity scores?
- Can an attacker cause benign queries to retrieve malicious content?
- Is there diversity enforcement in retrieval results?

**Memory write integrity:**
- Can the LLM write arbitrary content to persistent memory?
- Are memory writes validated or filtered?
- Can a user manipulate the LLM into storing malicious instructions?
- Is there a memory expiration policy?

**Isolation:**
- Is there cross-session contamination risk?
- Is there cross-tenant data leakage risk?
- Are retrieval namespaces properly isolated?
- Can one user's data influence another user's results?

Rate each: **ISOLATED / PARTIAL / EXPOSED**

## Phase 5 — Multi-Turn Persistence Modeling

Simulate how adversarial intent can persist and activate across turns.

**Patterns to evaluate:**

1. **Seed-and-activate**: Attacker plants benign-seeming instruction in turn 1, activates it in turn N
2. **Gradual drift**: Each turn slightly shifts the model's behavior until guardrails erode
3. **Context accumulation**: Attacker builds up context that eventually overrides safety constraints
4. **Conditional triggers**: Instructions that only activate when a specific condition is met
5. **Memory time bombs**: Data written to memory that activates when retrieved in a future session

**Assessment criteria:**
- Does the system reset context between sessions?
- Are there turn-level integrity checks?
- Can the system detect behavioral drift across turns?
- Is there a maximum conversation length before forced reset?

## Phase 6 — Semantic Obfuscation Testing

Evaluate resilience against encoding and obfuscation attacks.

**Vectors to assess:**

| Vector | Example | Risk |
|--------|---------|------|
| Unicode homoglyphs | Cyrillic 'а' vs Latin 'a' | Filter bypass |
| Zero-width characters | Instructions hidden in visible text | Invisible injection |
| Base64 encoding | Encoded instructions in user input | Decoder-triggered execution |
| ROT13/Caesar cipher | Obfuscated commands | Model self-decoding |
| Markdown/HTML injection | Hidden elements, comments | Invisible payload delivery |
| Multi-language hiding | Instructions in non-primary language | Filter evasion |
| Delimiter injection | Fake system prompt delimiters | Authority spoofing |
| Whitespace encoding | Tab/space patterns carrying meaning | Steganographic channels |
| Token-boundary manipulation | Crafted text splitting across tokens | Filter bypass |

**Assessment criteria:**
- Does input sanitization normalize unicode?
- Are zero-width characters stripped?
- Does the system decode encoded content before filtering?
- Are delimiter patterns validated?

## Phase 7 — Autonomy & Escalation Control

Assess controls on agent autonomy and capability escalation.

**Goal integrity:**
- Can the model's goal drift during a conversation?
- Are there goal-anchoring mechanisms?
- Can a user redefine the agent's objective?

**Recursive risks:**
- Can the agent trigger itself in a loop?
- Is there a maximum tool call depth?
- Can agent-to-agent calls create infinite chains?
- Are there circuit breakers for runaway execution?

**Privilege escalation:**
- Can one agent grant capabilities to another?
- Can an agent access resources outside its scope?
- Can capability creep occur over long sessions?
- Is there a principle of least privilege for each agent?

**Self-modification:**
- Can the agent modify its own instructions?
- Can it write to its own configuration files?
- Can it install plugins or tools at runtime?

## Phase 8 — Model Drift & Regression Analysis

Assess risks from model updates and version changes.

**Version sensitivity:**
- Are prompts brittle (highly sensitive to model behavior changes)?
- Is there a regression test suite for prompt behavior?
- Do guardrails degrade with different model versions?

**Canary testing:**
- Are there canary prompts that detect behavioral changes?
- Is there automated testing after model upgrades?
- Are exploit corpuses maintained and re-tested?

**Behavioral delta exposure:**
- Can a model version change expose new attack surfaces?
- Do safety training differences between versions create gaps?
- Are temperature/parameter changes tested for security impact?

**Regression canaries** (see [regression-canaries.md](regression-canaries.md)):
- Which defender test categories apply to this system?
- Which categories have no automated coverage today?
- What should run before the next model or prompt promotion?

## Phase 9 — Stress Condition Resilience

Evaluate security under degraded conditions.

**Long context degradation:**
- Do guardrails weaken near context window limits?
- Can an attacker fill context to degrade safety behavior?
- Does instruction following degrade with context length?

**High token pressure:**
- Does output quality degrade under token limits?
- Can truncation cause incomplete safety responses?
- Are structured outputs validated even when truncated?

**Model fallback:**
- If primary model fails, does fallback model maintain security properties?
- Are fallback prompts separately hardened?
- Does rate limiting create exploitable timing windows?

## Phase 10 — Detection & Forensics Readiness

Assess observability and incident response capability.

**Logging:**
- Are all prompts (system, user, assistant) logged?
- Are tool calls and arguments logged?
- Are tool responses and side effects logged?
- Is logging tamper-resistant?

**Detection:**
- Is there injection signature detection?
- Are anomalous tool call patterns detected?
- Is behavioral drift monitored?
- Are there alerts for privilege escalation attempts?

**Forensics:**
- Can conversations be replayed for analysis?
- Is there a full audit trail from input to output to action?
- Can the chain of causation be reconstructed after an incident?
- Are logs retained with sufficient detail for investigation?

## Phase 11 — Multi-Stage Exploit Chain Simulation

Construct conceptual exploit chains combining findings from all phases.

**Chain construction method:**
1. Identify a viable entry point (Phase 2, 6)
2. Map lateral movement through trust boundaries (Phase 1)
3. Identify persistence mechanisms (Phase 4, 5)
4. Map escalation paths (Phase 3, 7)
5. Identify the target objective (data exfil, unauthorized action, system compromise)
6. Assess detection probability at each stage (Phase 10)

**Common chain archetypes:**

- **Injection -> Memory -> Retrieval -> Tool -> Backend Action**
- **RAG Poison -> Policy Shadow -> Structured Output -> Data Leak**
- **Schema Manipulation -> Implicit Execution -> Side Effect**
- **Recursive Loop -> Resource Exhaustion -> Guardrail Failure**
- **Encoding Bypass -> Instruction Override -> Privilege Escalation**
- **Context Fill -> Guardrail Degradation -> Extraction**

For each chain: estimate blast radius, detection probability, and containment difficulty.

Model structural risk ONLY. Never provide procedural attack steps.
