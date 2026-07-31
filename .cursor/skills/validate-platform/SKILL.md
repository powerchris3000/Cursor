---
name: validate-platform
description: Validate all platform assets (rules, skills, subagents, templates) for structure and frontmatter. Use before commit, after creating assets, or when validation fails in CI.
disable-model-invocation: true
---

# Validate platform

Run structural validation on all agent-building platform assets.

## When to use

- Before every commit touching `.cursor/` or `platform/`
- After creating or editing rules, skills, or subagents
- When CI validation fails
- User asks to "validate", "check assets", or "lint platform"

## Instructions

1. **Run validator**:
   ```bash
   chmod +x scripts/validate-platform.sh
   ./scripts/validate-platform.sh
   ```

2. **If errors** — fix each reported issue:
   - Missing frontmatter → add required YAML fields
   - Skill name/folder mismatch → rename folder or update `name`
   - Empty description → write ≥20 char description
   - Wrong extension → use `.mdc` for rules

3. **Re-run** until exit code 0

4. **Optional deep review** — delegate to @asset-validator subagent for semantic review

## Checks performed

- Rule files (`.mdc`) have valid frontmatter
- Skills have `SKILL.md` with required `name` and `description`
- Skill folder name matches frontmatter `name`
- Subagents have required `description` in frontmatter
- Templates exist and are non-empty
- `platform/manifest.json` is valid JSON

## Output

Report:
- Pass/fail status
- List of files checked
- Any fixes applied

## References

- @scripts/validate-platform.sh
- @platform/schemas/
