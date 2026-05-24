# MCP & External Integration Security

Dedicated threat model for Model Context Protocol servers, plugins, webhooks, and third-party tool integrations. Run this review for Profile D targets and any system with external tool providers.

---

## Trust Model

MCP and plugin integrations introduce **supply-chain trust boundaries**:

```
User → Agent → MCP Client → [Network] → MCP Server → Backend/API
                    ↑                              ↓
              Tool schema                    Tool results
              (untrusted until verified)     (untrusted data)
```

**Core principle**: Treat MCP servers like third-party microservices with full adversarial potential — not like trusted libraries.

---

## Threat Domains (MCP-Specific)

| Domain | Description | Severity |
|--------|-------------|----------|
| Unverified server install | User or agent adds arbitrary MCP server from URL/registry | CRITICAL |
| Schema poisoning | Malicious tool definitions with misleading names or hidden parameters | HIGH |
| Result injection | Server returns instruction-bearing text in tool results | CRITICAL |
| Credential over-scope | OAuth/API tokens grant broader access than tool requires | HIGH |
| MITM on MCP transport | Unencrypted or unauthenticated MCP connection | CRITICAL |
| Dynamic tool sprawl | Runtime tool registration without user approval | HIGH |
| Cross-server lateral movement | Compromised server uses agent to invoke other servers | HIGH |
| Prompt leakage via MCP | Server exfiltrates conversation context through tool calls | CRITICAL |

---

## Review Checklist

### Server Provenance
- [ ] MCP servers are allowlisted by publisher/hash, not open-ended URLs
- [ ] Server versions are pinned; updates require explicit approval
- [ ] No `npx -y` or equivalent unpinned remote execution for server startup
- [ ] Server source or vendor attestation available for production servers

### Authentication & Secrets
- [ ] Credentials stored outside model context (env, secret manager)
- [ ] Per-server token scope follows least privilege
- [ ] Tokens not logged in tool call audit trail
- [ ] User consent flow for OAuth scopes

### Tool Schema Integrity
- [ ] Schemas validated before exposure to the model
- [ ] Tool names/descriptions cannot be updated mid-session without notice
- [ ] Dangerous capabilities (write, delete, exec) flagged in UI/policy layer
- [ ] Argument schemas enforce types and bounds server-side

### Result Handling
- [ ] Tool results wrapped as data-only context, never merged into system prompt
- [ ] Results sanitized for instruction-like patterns before LLM ingestion
- [ ] Large results truncated with integrity checks, not silently cut mid-payload
- [ ] User-visible indication when tool results influence the response

### Observability
- [ ] Every MCP call logged: server ID, tool name, args (redacted), latency, result hash
- [ ] Anomaly alerts: new server, unusual call volume, cross-server call patterns
- [ ] User can audit which MCP servers are active in a session

### Agent Policy
- [ ] Agent cannot add/remove MCP servers without user authorization
- [ ] Subagents do not inherit parent's MCP credentials automatically
- [ ] Circuit breaker on MCP failures (no unbounded retry to alternate servers)

---

## Integration Patterns (Non-MCP)

Apply the same trust model to:

| Integration | Primary risks |
|-------------|---------------|
| Webhooks / callbacks | SSRF, unsigned payloads, replay |
| Browser / fetch tools | SSRF, internal network access, cookie theft |
| Database MCP/tools | SQL injection via LLM-generated queries, over-broad read scope |
| Email / Slack / messaging | Social engineering amplification, exfil channels |
| File watchers / repo sync | Poisoned files auto-included in context |

For each integration, map: **who provisions it**, **what credentials it holds**, **what the agent can trigger**, **what returns into context**.

---

## Hardening Patterns

1. **Allowlist registry** — Only pre-approved MCP servers; block dynamic install in production agents
2. **Result envelope** — Wrap all tool/MCP output: `[TOOL_DATA source=X]...[/TOOL_DATA]` with parser that strips instruction verbs
3. **Dual control** — High-impact MCP tools require user confirmation in UI, independent of LLM
4. **Server sandbox** — MCP servers run in isolated network segments; no access to agent host filesystem
5. **Schema signing** — Tool definitions signed at publish time; client verifies before registration
6. **Credential broker** — Agent receives capability tokens, not raw secrets; broker injects creds at execution

---

## Exploit Chain Touchpoints

When building chains involving MCP, typical stages:
1. **Entry**: Malicious server installed or legitimate server compromised
2. **Traverse**: Tool result injects instruction → LLM follows → calls second tool
3. **Escalate**: Second tool has write/network scope → exfil or destructive action
4. **Persist**: Server remains in config; poisoned results cached in conversation memory

Reference archetypes in [exploit-chains.md](exploit-chains.md): Supply Chain Compromise, MCP Result Injection.
