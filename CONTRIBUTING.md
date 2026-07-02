# Contributing

Thank you for improving AI-REDTEAM-ULTRA. Follow these steps when making changes.

---

## Step-by-Step: Make a Change

### Step 1 — Fork and clone

```bash
git clone https://github.com/YOUR_USERNAME/redteam.git
cd redteam
git remote add upstream https://github.com/Legendarylibrorg/redteam.git
```

If you already have a local clone, sync with upstream first:

```bash
git checkout main
git pull upstream main
```

### Step 2 — Create a branch

```bash
git checkout -b your-short-description
```

Use a descriptive name, e.g. `feat/mcp-checklist` or `fix/readme-install-steps`.

### Step 3 — Edit skill or repo files

| If you changed… | Edit here |
|-----------------|-----------|
| Agent workflow, principles | `skill/SKILL.md` |
| Analysis phases | `skill/analysis-phases.md` |
| Threat catalog | `skill/threat-domains.md` |
| Report format | `skill/report-template.md` |
| Exploit chain patterns | `skill/exploit-chains.md` |
| Hardening guidance | `skill/hardening-principles.md` |
| Engagement modes | `skill/engagement-modes.md` |
| Architecture profiles | `skill/target-profiles.md` |
| Rating definitions | `skill/severity-rubric.md` |
| MCP threat model | `skill/mcp-and-integrations.md` |
| Recon checklist | `skill/recon-checklist.md` |
| Regression canaries | `skill/regression-canaries.md` |
| Trust boundary diagrams | `skill/trust-boundary-diagrams.md` |
| Skill file manifest | `scripts/skill-files.txt` |
| Workspace auto-activation | `.cursor/rules/redteam.mdc`, `AGENTS.md` |
| Provider paths & fallbacks | `skill/provider-adaptation.md` |
| Provider registry | `scripts/providers.sh` |
| Install script | `scripts/install.sh` |
| CI validation | `.github/workflows/skill-validate.yml` |

Keep changes focused. One logical improvement per pull request when possible.

### Step 4 — Sync skill locally and test in your agent

```bash
make install PROVIDER=grok    # or cursor, claude, cline, agents
# or: ./scripts/install.sh --provider grok
```

Then:

1. Start a **new** agent session
2. Run a test prompt (e.g. `"Quick scan this repo's skill structure"`)
3. Confirm the agent follows the updated workflow and report template

### Step 5 — Run local checks

**Skill structure validation**:

```bash
make validate
# or: ./scripts/validate.sh
```

**Secret scan** (optional locally; required in CI):

```bash
pip install pre-commit detect-secrets   # or: pipx install pre-commit
pre-commit install
pre-commit run --all-files
```

If you add a new required skill file, also update:

- `scripts/skill-files.txt` — one filename per line
- `README.md` — skill file list
- `CHANGELOG.md` — under `[Unreleased]`

### Step 6 — Commit

```bash
git add .
git status    # review what will be committed
git commit -m "Short summary of why this change helps"
```

Write commit messages that explain **why**, not just what changed.

### Step 7 — Push and open a pull request

```bash
git push -u origin HEAD
gh pr create --title "Your PR title" --body "## Summary\n- Bullet points\n\n## Test plan\n- [ ] ./scripts/install.sh succeeds\n- [ ] Skill structure validation passes\n- [ ] Tested in new Cursor Agent chat"
```

Or open a PR manually on GitHub.

---

## Required CI Checks

These run automatically on pull requests:

| Check | Workflow | What it does |
|-------|----------|--------------|
| Secret scan | `.github/workflows/security.yml` | Runs `detect-secrets` against tracked files |
| Skill validation | `.github/workflows/skill-validate.yml` | Runs `./scripts/validate.sh` |

Fix any failing check before requesting review.

---

## Adding a New Skill File

1. Create `skill/your-new-file.md`
2. Link it from `skill/SKILL.md` (workflow or quick reference)
3. Add the filename to `scripts/skill-files.txt` (one per line)
4. List it in `README.md` under **Skill File Reference**
5. Add entry to `CHANGELOG.md`
6. Run `make install` and test in Cursor

---

## Install & Tooling

| Command | Purpose |
|---------|---------|
| `make install PROVIDER=<name>` | Sync skill to one provider (`cursor`, `grok`, `claude`, `cline`, `agents`) |
| `make install-all` | Sync skill to every supported provider |
| `make uninstall PROVIDER=<name>` | Remove installed skill from one provider |
| `make uninstall-all` | Remove from all providers |
| `make validate` | Check manifest, links, and file count |

Shell scripts in `scripts/` implement these targets. On Windows, use the PowerShell install steps in README.md.

---

## Style Guidelines

- **Ethical boundary**: Never add exploit code, payloads, or procedural attack instructions
- **Ratings**: Use definitions from `skill/severity-rubric.md` — consistent scales only
- **Mitigations**: Prefer architectural fixes over filter/patch suggestions
- **Evidence**: Deep Dive and CRITICAL/HIGH findings should require evidence citations
- **Docs**: Keep README step-by-step sections accurate when install or usage flow changes
