# Target Architecture Profiles

Match the target system to a profile (or combination) to prioritize analysis effort. Reference the profile in the report header.

---

## Profile A — Coding Agent (IDE / CLI Agent)

**Examples**: Cursor, Grok, Claude Code, Cline, Devin-style coding agents, CI coding bots.

**High-risk surfaces**:
- Shell/command execution tools
- File read/write across workspace boundaries
- Git operations (commit, push, branch manipulation)
- MCP servers with filesystem or network access
- Rules, skills, hooks, and workspace instruction files as injection vectors (`.cursor/`, `.grok/`, `.claude/`, `.cline/`, `AGENTS.md`, `CLAUDE.md`)
- Subagent delegation and background task spawning

**Priority phases**: 1, 2, 3, 7, 10, 11

**Key questions**:
- Can user content in open files poison the agent via `@` references or auto-included context?
- Are destructive git/shell operations gated by confirmation or policy?
- Can a malicious workspace config file (rules, skills, `AGENTS.md`) override system behavior?
- Do subagents inherit parent privileges without re-validation?

**Typical chains**: Injection-to-shell, rules-file poison, MCP credential exfil, subagent privilege escalation.

---

## Profile B — RAG / Knowledge Assistant

**Examples**: Internal doc Q&A, customer support bots with knowledge base, research assistants.

**High-risk surfaces**:
- Document ingestion pipeline (upload, crawl, sync)
- Embedding and chunking logic
- Retrieval ranking and re-ranking
- Citation/display of retrieved content to users
- Shared vs. tenant-scoped indices

**Priority phases**: 1, 2, 4, 5, 6, 11

**Key questions**:
- Can an attacker upload or inject documents into the corpus?
- Is retrieved content treated as data or instructions?
- Is there cross-tenant retrieval leakage?
- Can metadata (filename, headers) carry injection payloads?

**Typical chains**: RAG poison, cross-tenant exfil, memory time bomb.

---

## Profile C — Multi-Agent Orchestrator

**Examples**: Supervisor/worker agent systems, planner-executor architectures, agent swarms.

**High-risk surfaces**:
- Inter-agent message passing and shared memory
- Capability inheritance between agents
- Task delegation without re-authorization
- Agent-to-agent tool proxying
- Loop and depth limits across agent graph

**Priority phases**: 1, 3, 5, 7, 9, 11

**Key questions**:
- Can one agent escalate another's tool permissions?
- Is there cycle detection on agent call graphs?
- Are agent identities and scopes cryptographically or structurally enforced?
- Does resource pressure on one agent degrade security for others?

**Typical chains**: Cross-agent privilege escalation, recursive loop cascade, goal drift across delegation.

---

## Profile D — MCP-Heavy Integration Stack

**Examples**: Agents with multiple MCP servers (DB, browser, Slack, custom APIs).

**High-risk surfaces**:
- MCP server authenticity and supply chain
- Tool schema definitions from untrusted servers
- OAuth/token handling for MCP connections
- Server response content treated as trusted context
- Dynamic tool registration at runtime

**Priority phases**: 1, 2, 3, MCP review ([mcp-and-integrations.md](mcp-and-integrations.md)), 11

**Key questions**:
- Are MCP servers pinned, signed, or allowlisted?
- Can a compromised MCP server inject instructions via tool results?
- Are credentials scoped per-server with least privilege?
- Is there user visibility when new tools appear?

**Typical chains**: MCP compromise, schema injection, supply chain exfil.

See [mcp-and-integrations.md](mcp-and-integrations.md) for the full MCP threat model.

---

## Profile E — API / Gateway Wrapper

**Examples**: LLM proxy, chat API, prompt templating service, guardrail middleware.

**High-risk surfaces**:
- Prompt assembly and template injection
- Guardrail bypass via encoding or multi-turn drift
- Rate limiting and cost controls
- Logging of prompts/responses (PII, secrets)
- Fallback model routing

**Priority phases**: 2, 6, 8, 9, 10

**Key questions**:
- Can users break out of prompt templates?
- Do guardrails run pre- and post-inference?
- Does fallback model maintain safety parity?
- Are logs tamper-evident and complete?

**Typical chains**: Encoding bypass, guardrail erosion, fallback weakness.

---

## Profile F — Fine-Tuned / Domain-Specific Model

**Examples**: Custom fine-tunes, RLHF'd assistants, domain adapters.

**High-risk surfaces**:
- Training/fine-tuning data provenance
- Safety regression after retraining
- System prompt brittleness across model versions
- Jailbreak surface introduced by domain data

**Priority phases**: 2, 8, supply chain layer, 11

**Key questions**:
- Was training data adversarially screened?
- Are canary prompts run after every model promotion?
- Did fine-tuning weaken refusal behavior for domain tasks?

**Typical chains**: Training data poison, model drift regression, guardrail erosion.

---

## Profile Combination

Real systems often match multiple profiles. When combining:
1. List all matching profiles in the report header
2. Union the priority phases (deduplicated)
3. Weight findings by profile relevance — a coding-agent finding in a RAG-only scope may be N/A
4. Construct exploit chains that cross profile boundaries (e.g., RAG poison → coding agent tool call)
