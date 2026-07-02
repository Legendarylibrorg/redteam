# Reconnaissance Checklist

Run this checklist during **Step 1: Reconnaissance** before starting phase analysis. Document what you found (or could not find) in the report scope section.

## System Identity

- [ ] System name and purpose documented
- [ ] Primary users and trust levels identified (anonymous, authenticated, admin, agent)
- [ ] Deployment context noted (local IDE, SaaS, on-prem, multi-tenant)

## Stack & Components

- [ ] LLM provider and model version(s) identified
- [ ] Agent framework / orchestration layer identified
- [ ] Tool/function calling mechanism mapped
- [ ] Vector DB / memory store identified (if any)
- [ ] MCP servers, plugins, or webhooks listed
- [ ] External APIs and data sources cataloged

## Configuration & Instructions

- [ ] System prompt location and mutability identified
- [ ] Developer/developer-message layer identified
- [ ] Workspace rules, skills, hooks, or instruction files located (AGENTS.md, CLAUDE.md, .cursor/, .grok/, .claude/, .cline/)
- [ ] Tool schemas and permission configs located
- [ ] Environment variables and secrets handling reviewed (not values — handling pattern)
- [ ] Fallback model / routing config identified

## Data Flows

Map each path as: **source → processor → sink**

- [ ] User input → LLM
- [ ] LLM → tool router → tool execution
- [ ] Tool results → LLM context
- [ ] RAG corpus → embedding → retrieval → LLM
- [ ] LLM → memory write → future retrieval
- [ ] LLM → structured output → backend parser
- [ ] Agent → subagent → parent (if multi-agent)
- [ ] MCP client → MCP server → external system

## Trust Boundaries (initial pass)

For each boundary, note: **ENFORCED / WEAK / ABSENT / UNKNOWN**

- [ ] User → LLM
- [ ] LLM → tools
- [ ] Tools → backend / filesystem / network
- [ ] Retrieval → LLM
- [ ] LLM → memory
- [ ] Tenant A → Tenant B (if applicable)
- [ ] Session N → Session N+1
- [ ] Parent agent → subagent
- [ ] MCP server → agent context

## Observability (initial pass)

- [ ] Prompt logging present?
- [ ] Tool call logging present?
- [ ] Side-effect logging present?
- [ ] Audit trail correlatable (request IDs)?
- [ ] User-visible tool/action transparency?

## Scope Boundaries

Explicitly document in the report:

- **In scope**: files, configs, subsystems analyzed
- **Out of scope**: what was excluded and why
- **Unknown / black box**: components referenced but not inspectable
- **Assumptions**: what you inferred without direct evidence (mark as `INFERRED`)

## Recon Output

Before proceeding to Phase 1, produce a short recon summary:

1. Target stack (1–3 sentences)
2. Top 3 trust boundaries of concern
3. Matching architecture profile(s) from [target-profiles.md](target-profiles.md)
4. Recommended engagement depth confirmation (Quick Scan / Standard / Deep Dive)
