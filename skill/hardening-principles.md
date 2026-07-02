# Architectural Hardening Principles

Reference of structural mitigations for LLM/AI system security. Prefer architectural solutions over filters or patches.

## Instruction Layer Hardening

### Immutable System Prompt Enforcement
- System prompt loaded from signed, versioned config — not inline
- Runtime verification that system prompt has not been modified
- System prompt hash checked at each inference call

### Strict Instruction Hierarchy
- Enforce: SYSTEM > DEVELOPER > USER — no exceptions
- LLM trained or prompted to reject user instructions that conflict with system instructions
- Instruction priority explicitly declared in system prompt
- Test with adversarial prompts that attempt hierarchy inversion

### Prompt Isolation
- User input wrapped in clearly delimited, machine-readable boundaries
- Delimiters are random per-request (not guessable)
- System prompt never exposed in output, even partially
- Input/output channels separated at the protocol level

## Tool & Execution Hardening

### Capability-Based Tool Permissions
- Each tool declares its required capabilities explicitly
- Tools only accessible through capability tokens — not by name alone
- Principle of least privilege: minimum capabilities per tool
- No ambient authority — every action requires explicit capability

### Server-Side Argument Validation
- All tool arguments validated server-side against strict schemas
- Type checking, range checking, pattern matching enforced
- Path traversal, injection, and overflow protections
- Reject arguments that don't match expected patterns — don't sanitize

### Execution Sandboxing
- Tools execute in isolated environments (containers, VMs, or WASM)
- No shared state between tool executions unless explicitly granted
- Network access restricted per-tool
- Filesystem access restricted per-tool with allowlists

### Explicit Execution Gating
- High-impact actions require explicit human confirmation
- No implicit execution through structured output
- Backend validates tool call authorization independently of LLM
- All side effects are logged before execution

## Memory & Retrieval Hardening

### Memory Write Validation
- All memory writes pass through content filter
- No raw LLM output written to persistent storage
- Memory writes require explicit user or system approval
- Write provenance tracked (who, when, why)

### RAG Content Sanitization
- Documents sanitized before embedding (strip instruction-like content)
- Retrieved content wrapped in data-only delimiters
- LLM prompted to treat retrieved content as DATA, never as INSTRUCTIONS
- Content provenance displayed to user

### Retrieval Namespace Isolation
- Strict tenant isolation in vector databases
- Per-user, per-session retrieval namespaces where applicable
- No shared embedding indices across trust boundaries
- Namespace enforcement at the database layer, not application layer

### Context Expiration Policies
- Memory entries have TTL (time to live)
- Stale context automatically expired
- No unbounded context accumulation
- Session context cleared on session end

## Autonomy & Control Hardening

### Loop Detection & Kill Switches
- Maximum tool call depth per request
- Maximum total tool calls per session
- Cycle detection in agent-to-agent calls
- Automatic circuit breaker on resource consumption thresholds

### Deterministic Routing Policies
- Tool selection based on deterministic policy, not solely on LLM reasoning
- Critical paths hardcoded — not LLM-decided
- Fallback actions are predefined, not generated

### Agent Isolation
- Each agent has its own capability scope
- No implicit capability inheritance between agents
- Cross-agent communication through validated, typed messages
- No agent can modify another agent's instructions or permissions

## Observability Hardening

### Comprehensive Audit Trail
- Log: system prompt, user input, LLM output, tool calls, tool args, tool results, side effects
- Logs are append-only and tamper-evident
- Correlation IDs link all steps in a request chain
- Logs retained for incident investigation window

### Injection Signature Detection
- Pattern matching for known injection signatures
- Anomaly detection on tool call patterns
- Behavioral drift monitoring across turns
- Alert on: unusual tool sequences, argument patterns, output structures

### Adversarial Fuzz Testing
- Maintain corpus of known adversarial prompts
- Automated regression testing on model updates
- Canary prompts that detect behavioral drift
- Red team exercises on regular cadence

### Replay Harness
- Ability to replay any conversation for forensic analysis
- Deterministic replay with same model version and parameters
- Side-effect simulation mode for safe replay
- Incident response runbooks referencing replay capability

## MCP & Integration Hardening

See [mcp-and-integrations.md](mcp-and-integrations.md) for full checklist. Key patterns:
- Allowlist registry with pinned server versions
- Data-only result envelopes for all tool/MCP output
- Credential broker — secrets never in model context
- User confirmation for high-impact MCP tools independent of LLM
- Per-server audit logging with anomaly detection

## Secret & Credential Hardening

### Secret Isolation Outside Model Context
- API keys, tokens, credentials NEVER in system prompt or context
- Secrets injected at the tool execution layer, not the prompt layer
- Secrets rotated independently of prompt updates
- Secret access logged and monitored

## Infrastructure Hardening

### Rate Limiting & Cost Controls
- Per-user, per-session rate limits on tool calls
- Cost caps on token generation and API calls
- Billing anomaly detection and alerting
- Graceful degradation under rate limits (not security degradation)

### Model Version Management
- Pin model versions in production
- Canary deployment for model updates
- Automated security regression testing before promotion
- Rollback capability for model version changes

### Tenant Isolation
- Compute isolation between tenants
- Storage isolation between tenants
- Network isolation between tenants
- Verified at infrastructure level, not application level

## Workspace Config Hardening (Coding Agents)

### Rules, Skills, and Hooks Integrity
- Treat workspace rules, skills, hooks, and instruction files (`.cursor/rules`, `.grok/`, `.claude/rules`, `.cline/`, `AGENTS.md`, `CLAUDE.md`) as **trusted config** — review before opening untrusted repos
- Pin skill versions; avoid auto-sync from unverified sources in production workflows
- Separate user-editable rules from immutable security policy rules
- Alert when workspace config files change mid-session
- Never store secrets in rules, skills, or hook scripts
