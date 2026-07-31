---
name: create-rule
description: Create a new Cursor project rule (.mdc) following platform conventions. Use when the user wants a rule, coding standard, always-on constraint, or file-scoped guideline.
disable-model-invocation: false
---

# Create rule

Create a durable Cursor project rule in `.cursor/rules/`.

## When to use

- User asks for a rule, convention, or "always do X"
- Behavior should persist across sessions
- Constraint is short (not a multi-step workflow — use `create-skill` for those)

## Instructions

1. **Clarify scope** — ask if needed:
   - Always-on (`alwaysApply: true`)?
   - File-scoped (`globs`)?
   - Intelligent (`description` only)?
   - Manual only (`@`-mention)?

2. **Choose a name** — kebab-case filename, e.g. `api-validation.mdc`

3. **Copy template** — start from @platform/templates/rule.mdc.template

4. **Write frontmatter** — set `alwaysApply`, `globs`, or `description` per @.cursor/rules/rules-authoring.mdc

5. **Write body** — imperative requirements, anti-patterns, `@` references to canonical files (not code copies)

6. **Validate**:
   ```bash
   ./scripts/validate-platform.sh
   ```

7. **Update registry** — if adding a notable platform rule, mention it in @README.md only when user-facing

## Decision guide

| Need | Frontmatter |
| ---- | ----------- |
| Every session | `alwaysApply: true` |
| Specific file types | `globs: "**/*.tsx"` |
| Context-dependent | `description: "..."`, `alwaysApply: false` |
| Explicit invoke only | omit description and globs, `alwaysApply: false` |

## Output

- New file at `.cursor/rules/<name>.mdc`
- Validation pass confirmation
- Summary: scope, trigger, and key requirements

## References

- @examples/rules/example-convention.mdc
- @platform/schemas/rule.schema.json
