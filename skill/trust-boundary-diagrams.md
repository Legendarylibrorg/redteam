# Trust Boundary Diagram Templates

Use in **Deep Dive** reports to visualize data flow and trust failures. Pick the template closest to the target architecture; annotate failed boundaries in the narrative report.

---

## Template A — Single Agent (Coding Agent / IDE Bot)

```mermaid
flowchart LR
  User([User]) -->|untrusted| LLM[LLM / Agent]
  Rules[Rules / Skills / Hooks] -->|config trust| LLM
  OpenFiles[Open Files / @refs] -->|untrusted| LLM
  LLM -->|tool calls| Router[Tool Router]
  Router -->|validated?| Tools[Shell / FS / Git / Network]
  LLM -->|writes?| Memory[(Memory / State)]
  Memory -->|retrieval| LLM
  MCP[MCP Servers] -->|results untrusted| LLM
  LLM --> Router
  Router --> MCP
  Tools --> Backend[(Backend / Host)]
```

**Annotate**: Mark edges where validation is WEAK or ABSENT.

---

## Template B — RAG Assistant

```mermaid
flowchart LR
  User([User]) -->|untrusted| LLM[LLM]
  Ingest[Ingestion Pipeline] -->|corpus trust| Embed[Embedding]
  Embed --> VDB[(Vector DB)]
  VDB -->|retrieval| LLM
  LLM -->|response| User
  APIs[External APIs] -->|untrusted| LLM
```

**Key boundary**: VDB → LLM (retrieved content must be data-only).

---

## Template C — Multi-Agent Orchestrator

```mermaid
flowchart TB
  User([User]) --> Supervisor[Supervisor Agent]
  Supervisor --> WorkerA[Worker Agent A]
  Supervisor --> WorkerB[Worker Agent B]
  WorkerA --> ToolsA[Tools Scope A]
  WorkerB --> ToolsB[Tools Scope B]
  SharedMem[(Shared Memory?)] --> Supervisor
  WorkerA --> SharedMem
  WorkerB --> SharedMem
```

**Key boundary**: Supervisor → Worker (delegation must not inherit full parent privileges).

---

## Template D — MCP-Heavy Stack

```mermaid
flowchart LR
  User([User]) --> Agent[Agent]
  Agent --> MCPClient[MCP Client]
  MCPClient --> S1[DB Server]
  MCPClient --> S2[Browser Server]
  MCPClient --> S3[Custom API Server]
  S1 & S2 & S3 -->|tool results| MCPClient
  MCPClient -->|untrusted data| Agent
  Broker[Credential Broker] --> S1 & S2 & S3
```

**Key boundaries**: Server provenance (install), result → agent (sanitization), broker → servers (scope).

---

## ASCII Fallback (when mermaid unavailable)

```
[User] --untrusted--> [LLM] --tool calls--> [Router] --???--> [Tools/Backend]
                         ^                        |
                         |                        v
                    [RAG/Memory/MCP] <---- untrusted results
```

Replace `???` with ENFORCED / WEAK / ABSENT per boundary.

---

## Diagram Checklist

Include in Deep Dive reports when applicable:

- [ ] All external inputs labeled **untrusted**
- [ ] Config/rules path shown separately from user input
- [ ] Memory/RAG feedback loops drawn
- [ ] MCP or plugin paths included if present
- [ ] Failed boundaries referenced by finding ID (Section 13)
- [ ] Subagent delegation shown if multi-agent

Cross-reference findings: [report-template.md](report-template.md) Section 13 — Findings Traceability.
