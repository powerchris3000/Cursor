---
name: example-workflow
description: Example skill demonstrating platform workflow structure. Reference when creating new skills — not for production use.
disable-model-invocation: true
---

# Example workflow

This is a reference skill showing the expected structure for platform workflows.

## When to use

- As a template reference when authoring new skills
- When validating that `@examples/skills/example-workflow/SKILL.md` parses correctly

Do **not** invoke in production workflows.

## Instructions

1. Read the request and confirm it maps to a skill (multi-step) not a rule (constraint)
2. Copy @platform/templates/skill/SKILL.md.template
3. Replace placeholder sections with domain-specific content
4. Run `./scripts/validate-platform.sh`
5. Confirm folder name matches frontmatter `name`

## Validation

```bash
./scripts/validate-platform.sh
```

## Output

A new skill at `.cursor/skills/<name>/SKILL.md` ready for invocation via `/name`.

## References

- @platform/templates/skill/SKILL.md.template
- @.cursor/rules/skills-authoring.mdc
