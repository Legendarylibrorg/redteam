# Changelog

All notable changes to AI-REDTEAM-ULTRA are documented here.

## [Unreleased]

### Added
- Multi-provider install support (Cursor, Grok, Claude Code, Cline, Agent Skills generic)
- `scripts/providers.sh` — provider registry and path resolution
- `skill/provider-adaptation.md` — tool fallbacks, install paths, workspace-config surfaces
- `AGENTS.md` — workspace auto-activation for Grok and other agents
- `make install-all`, `make uninstall-all`, `PROVIDER=` and `SCOPE=` Makefile variables

### Changed
- Install layout now follows Agent Skills directory standard (`<skills-root>/ai-redteam-ultra/SKILL.md`)
- `skill/SKILL.md` — provider-agnostic tooling; no hard dependency on vendor-specific tools
- `target-profiles.md`, `recon-checklist.md`, `hardening-principles.md`, `exploit-chains.md` — cross-platform workspace paths
- README rewritten for multi-provider quick start and troubleshooting
- Default `make install` still targets Cursor; use `PROVIDER=grok` (etc.) for other hosts

## [2026-05-24] — Initial expansion

### Added
- `Makefile` — `make install`, `make uninstall`, `make validate`
- `scripts/validate.sh` — shared validation for Make and CI
- `scripts/uninstall.sh` — remove skill from `~/.cursor/skills/`
- `skill/recon-checklist.md`, `regression-canaries.md`, `trust-boundary-diagrams.md`
- `scripts/skill-files.txt` — skill file manifest
- Windows PowerShell install instructions in README
- Step-by-step README and CONTRIBUTING workflows

### Changed
- Branding: **elite ethical adversarial red team agent**
- CI skill validation delegates to `./scripts/validate.sh`
- README install: Make, script, one-liner, and PowerShell options
- Expanded SKILL.md triggers, report template, hardening principles

### Added
- Engagement modes, target profiles, severity rubric, MCP threat model
- 4 new exploit chain archetypes
- `scripts/install.sh` and skill validation CI
- GitHub Actions v6 / Python 3.13

## [2026-03-20] — Initial release

### Added
- Core skill bundle and workspace rule
- Secret scanning CI and pre-commit hooks
