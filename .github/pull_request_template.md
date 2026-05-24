## Summary
- What changed?
- Why was this needed?

## Skill Changes (if applicable)
- [ ] New or updated files listed in `scripts/skill-files.txt`
- [ ] `./scripts/install.sh` run locally; tested in new Cursor Agent chat
- [ ] Internal `[*.md]` links in `skill/` resolve correctly
- [ ] No exploit code, payloads, or procedural attack instructions added

## Security Checklist
- [ ] No secrets or credentials added
- [ ] CI/security checks pass (`Security Checks`, `Skill Validation`)
- [ ] Risky behavior changes documented in CHANGELOG.md

## Test Plan
- [ ] `./scripts/install.sh` succeeds
- [ ] Skill structure validation passes
- [ ] (Optional) Sample red team prompt produces expected report structure
