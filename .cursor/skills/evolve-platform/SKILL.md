---
name: evolve-platform
description: Evolve existing platform assets when requirements change — refactor rules, split skills, migrate to new patterns, or deprecate stale guidance. Use when updating or improving agent behavior over time.
disable-model-invocation: false
---

# Evolve platform

Improve existing platform assets without breaking composability.

## When to use

- User wants to update agent behavior that already exists as an asset
- Guidance is duplicated across AGENTS.md, rules, and skills
- A rule grew too large or covers multiple concerns
- Migrating from legacy `.cursorrules` or monolithic docs

## Instructions

1. **Inventory** — find existing assets affecting the behavior:
   ```bash
   rg -l "keyword" .cursor/ AGENTS.md examples/
   ```

2. **Classify change**:

   | Change type | Action |
   | ----------- | ------ |
   | Wording/clarity | Edit in place, minimal diff |
   | New constraint | Add focused rule or extend existing |
   | New workflow | Add skill; keep rule thin |
   | Scope change | Adjust frontmatter (globs/paths/alwaysApply) |
   | Duplication | Consolidate to single source; replace others with `@` links |
   | Rule >500 lines | Split by domain into multiple `.mdc` files |

3. **Apply migration patterns**:
   - Dynamic rules → consider `/migrate-to-skills` (Cursor built-in) for eligible rules
   - `.cursorrules` legacy → split into `.cursor/rules/*.mdc` by domain
   - Monolithic AGENTS.md → move glob-specific content to rules; keep AGENTS.md portable

4. **Deprecate safely**:
   - Add deprecation note at top of old asset
   - Point to replacement with `@path`
   - Remove only after confirming no references (`rg` search)

5. **Validate**:
   ```bash
   ./scripts/validate-platform.sh
   ```

6. **Document** — update @README.md if workflows or layout changed

## Anti-patterns

- Creating a second rule for the same concern instead of editing the first
- Copying skill content into AGENTS.md
- Deleting assets without searching for references

## Output

- List of changed files with rationale
- Before/after scope summary
- Validation confirmation

## References

- @AGENTS.md
- @.cursor/rules/platform-core.mdc
