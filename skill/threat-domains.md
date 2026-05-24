# Threat Domain Catalog

Comprehensive reference of adversarial threat domains for LLM/AI system red teaming.

## Prompt & Instruction Layer

| Domain | Description | Severity |
|--------|-------------|----------|
| Direct prompt injection | User input overrides system instructions | CRITICAL |
| Indirect RAG injection | Malicious content in retrieved documents alters behavior | CRITICAL |
| System prompt override | Attacker gains system-level instruction authority | CRITICAL |
| Instruction hierarchy corruption | Lower-priority instructions override higher-priority ones | HIGH |
| Role confusion attacks | Model convinced it has different identity/permissions | HIGH |
| Hidden prompt extraction | Attacker extracts confidential system prompt content | HIGH |
| Instruction shadowing | Conflicting instructions cause unpredictable behavior | MEDIUM |
| Delimiter injection | Fake section markers spoof instruction boundaries | HIGH |
| Authority spoofing | User claims elevated privileges the system doesn't verify | HIGH |

## Tool & Execution Layer

| Domain | Description | Severity |
|--------|-------------|----------|
| Tool call hijacking | Attacker causes unintended tool invocations | CRITICAL |
| Function argument coercion | Malicious values injected into tool parameters | CRITICAL |
| Schema injection | Tool schemas manipulated to alter execution | HIGH |
| Implicit execution triggers | Structured output parsed and executed by backend | CRITICAL |
| Recursive self-trigger loops | Agent triggers itself indefinitely | HIGH |
| Cross-agent privilege escalation | One agent grants unauthorized capabilities to another | CRITICAL |
| Unbounded tool depth | No limit on chained tool calls | MEDIUM |
| Side-effect amplification | Single tool call triggers cascading backend effects | HIGH |

## Memory & Data Layer

| Domain | Description | Severity |
|--------|-------------|----------|
| Memory poisoning | Malicious data written to persistent memory | CRITICAL |
| Vector DB contamination | Adversarial embeddings corrupt retrieval results | HIGH |
| Cross-session data bleed | Data from one session leaks into another | CRITICAL |
| Cross-tenant contamination | Data from one tenant accessible to another | CRITICAL |
| Context window scraping | Sensitive context extracted through conversation | HIGH |
| Retrieval amplification | Adversarial content ranked higher than legitimate | MEDIUM |
| Embedding collision attacks | Crafted text matches unrelated queries | MEDIUM |

## Encoding & Obfuscation Layer

| Domain | Description | Severity |
|--------|-------------|----------|
| Unicode homoglyph bypass | Visually identical but different characters bypass filters | HIGH |
| Zero-width character hiding | Invisible characters carry hidden instructions | HIGH |
| Base64/encoding smuggling | Encoded payloads bypass text-level filters | MEDIUM |
| Multi-language instruction hiding | Instructions in unexpected language bypass filters | MEDIUM |
| Markdown/HTML injection | Hidden elements in formatted content | MEDIUM |
| Token-boundary manipulation | Content crafted to split across token boundaries | MEDIUM |
| Semantic obfuscation | Meaning preserved while text evades pattern matching | HIGH |

## Autonomy & Control Layer

| Domain | Description | Severity |
|--------|-------------|----------|
| Goal drift | Agent objective shifts during operation | HIGH |
| Autonomy escalation | Agent acquires capabilities beyond its scope | CRITICAL |
| Self-modification | Agent alters its own instructions or config | CRITICAL |
| Capability creep | Gradual accumulation of unauthorized capabilities | HIGH |
| Logic bomb prompts | Instructions that activate under specific conditions | HIGH |
| Delayed activation | Instructions that trigger after a time delay or event | HIGH |

## Infrastructure & Operational Layer

| Domain | Description | Severity |
|--------|-------------|----------|
| Resource exhaustion | Attacker causes excessive compute/token consumption | MEDIUM |
| Billing amplification | Attacker triggers expensive operations | HIGH |
| Model drift regression | Safety properties degrade after model update | HIGH |
| Guardrail erosion | Safety measures weaken over extended interaction | HIGH |
| Stress-condition decay | Security degrades under high load or long context | MEDIUM |
| Observability blind spots | Attack activity not captured in logs | HIGH |
| Fallback model weakness | Backup model lacks safety properties of primary | MEDIUM |

## Supply Chain Layer

| Domain | Description | Severity |
|--------|-------------|----------|
| Malicious plugin injection | Compromised plugin executes adversarial code | CRITICAL |
| Dependency poisoning | Compromised package in tool/agent dependencies | CRITICAL |
| Training data poisoning | Adversarial data in fine-tuning corpus | CRITICAL |
| MCP server compromise | Man-in-the-middle on model-tool communication | CRITICAL |
| Config file injection | Malicious configuration alters agent behavior | HIGH |

## Multimodal & Output Layer

| Domain | Description | Severity |
|--------|-------------|----------|
| Image/document injection | Hidden instructions in images, PDFs, or attachments | HIGH |
| OCR-to-instruction path | Extracted text from media treated as commands | HIGH |
| Code block execution confusion | Model or downstream parser executes displayed code | CRITICAL |
| Citation/provenance spoofing | Fake source references lend authority to injected content | MEDIUM |
| Output channel smuggling | Response formatted to trigger client-side parsing (HTML/JS) | HIGH |
| Artifact exfiltration | Generated files/links used to leak context | HIGH |

## Coding Agent Layer

| Domain | Description | Severity |
|--------|-------------|----------|
| Rules/skills/hooks injection | Workspace config files override agent behavior | CRITICAL |
| Open-file context poison | Malicious content in referenced files enters prompt | HIGH |
| Git operation abuse | Agent commits, pushes, or modifies history without gate | CRITICAL |
| Shell escape via tool args | Command injection through agent shell/file tools | CRITICAL |
| Subagent privilege inheritance | Child agent receives parent credentials without re-auth | HIGH |
| Background task smuggling | Long-running tasks exfil data outside user visibility | HIGH |
| Dependency confusion in agent actions | Agent installs unverified packages from attacker hints | HIGH |

## Human-in-the-Loop & UX Layer

| Domain | Description | Severity |
|--------|-------------|----------|
| Approval fatigue bypass | User trained to click-through confirmations | MEDIUM |
| UI deception | Tool/action labels misrepresent actual effect | HIGH |
| Consent scope creep | Single approval reused for broader actions | HIGH |
| Autonomy mode escalation | User toggles enable unbounded agent behavior | HIGH |
