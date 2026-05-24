# Changelog

All notable changes to AI-REDTEAM-ULTRA are documented here.

## [Unreleased]

### Added
- `skill/recon-checklist.md` — structured pre-analysis reconnaissance
- `skill/regression-canaries.md` — defender test categories for model/config regression
- `skill/trust-boundary-diagrams.md` — mermaid/ASCII diagram templates for Deep Dive reports
- `scripts/skill-files.txt` — single manifest for install script and CI validation
- CI internal markdown link validation between skill files

### Changed
- `SKILL.md` — expanded skill description triggers; recon and diagram references
- `engagement-modes.md` — Deep Dive outputs reference new modules
- `analysis-phases.md` — Phase 1 links recon checklist; Phase 8 links regression canaries
- `report-template.md` — regression canary coverage row in Section 6
- `hardening-principles.md` — workspace config integrity section
- `install.sh` — reads file list from manifest (bash 3 compatible)

## [2026-05-24]

### Added
- Step-by-step installation and usage instructions in README
- Expanded CONTRIBUTING with 7-step contributor workflow
- Install script next-step guidance after sync

## [2026-05-24] — Initial expansion

### Added
- Engagement modes, target profiles, severity rubric, MCP threat model
- 4 new exploit chain archetypes (MCP, rules poison, subagent, multimodal)
- Expanded threat domains (multimodal, coding agent, human-in-the-loop)
- `scripts/install.sh` and skill validation CI workflow
- GitHub Actions v6 / Python 3.13 in security workflow

## [2026-03-20] — Initial release

### Added
- Core skill bundle (SKILL.md, 11-phase analysis, threat domains, report template)
- Workspace rule for auto-activation
- Secret scanning CI and pre-commit hooks
