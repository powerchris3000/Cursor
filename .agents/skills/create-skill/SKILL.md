---
name: create-skill
description: Create a new Agent Skill (SKILL.md) with folder structure following platform conventions. Use when the user wants a workflow, procedure, or repeatable multi-step process.
disable-model-invocation: false
---

# Create skill

Create a durable Agent Skill under `.cursor/skills/<name>/`.

## When to use

- User wants a workflow, procedure, or slash-command-style behavior
- Task has multiple ordered steps
- Behavior should be invokable via `/skill-name` or `@skill-name`

## Instructions

1. **Clarify triggers** — when should this skill auto-apply vs explicit-only?
   - Auto: leave `disable-model-invocation: false`, write strong `description`
   - Explicit only: set `disable-model-invocation: true`

2. **Choose name** — lowercase kebab-case; folder name must match frontmatter `name`

3. **Create directory**:
   ```bash
   mkdir -p .cursor/skills/<skill-name>
   ```

4. **Copy template** — from @platform/templates/skill/SKILL.md.template to `.cursor/skills/<skill-name>/SKILL.md`

5. **Fill frontmatter**:
   - `name` — matches folder
   - `description` — ≥20 chars, states what + when
   - `paths` — optional glob scope

6. **Write sections**: When to use → Prerequisites → Instructions (numbered) → Validation → Output

7. **Add optional dirs** if needed:
   - `scripts/` — executable helpers referenced from SKILL.md
   - `references/` — long docs loaded on demand
   - `assets/` — templates or static files

8. **Validate**:
   ```bash
   ./scripts/validate-platform.sh
   ```

9. **Register** — add to `platformSkills` in @platform/manifest.json if it's a core platform skill

## Output

- `.cursor/skills/<skill-name>/SKILL.md` (+ optional subdirs)
- Validation pass confirmation
- Invocation hint: `/skill-name`

## References

- @examples/skills/example-workflow/SKILL.md
- @.cursor/rules/skills-authoring.mdc
- @platform/schemas/skill.schema.json
