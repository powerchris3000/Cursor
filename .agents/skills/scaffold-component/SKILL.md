---
name: scaffold-component
description: Scaffold a new platform component bundle (rule + skill + optional subagent + example) for a domain or feature area. Use when bootstrapping a new agent capability area.
disable-model-invocation: false
---

# Scaffold component

Bootstrap a cohesive set of platform assets for a new domain or feature area.

## When to use

- User wants a full agent capability for a domain (e.g. "testing agent", "API agent")
- Starting a new area that needs rules, workflow, and optional reviewer
- Bootstrapping monorepo subdirectory with nested assets

## Instructions

1. **Define component** — agree on:
   - Component name (kebab-case)
   - Scope (which files/directories)
   - Always-on vs on-demand behavior
   - Whether a reviewer subagent is needed

2. **Create rule** (if constraints exist):
   - Path: `.cursor/rules/<component>.mdc`
   - Use `/create-rule` workflow or @platform/templates/rule.mdc.template
   - Set `globs` to component file patterns

3. **Create skill** (if workflow exists):
   - Path: `.cursor/skills/<component-workflow>/SKILL.md`
   - Use `/create-skill` workflow or @platform/templates/skill/SKILL.md.template

4. **Create subagent** (optional — for review/verification):
   - Path: `.cursor/agents/<component>-reviewer.md`
   - Set `readonly: true`
   - Use @platform/templates/agent/AGENT.md.template

5. **Add example**:
   - `examples/rules/<component>-example.mdc` or
   - `examples/skills/<component>-example/SKILL.md`

6. **Nested AGENTS.md** (optional — for monorepo subdirs):
   - `<component-dir>/AGENTS.md` with domain-specific instructions

7. **Validate**:
   ```bash
   ./scripts/validate-platform.sh
   ```

8. **Update manifest** — register new assets in @platform/manifest.json if platform-level

## Output structure

```
.cursor/rules/<component>.mdc
.cursor/skills/<component-workflow>/SKILL.md
.cursor/agents/<component>-reviewer.md    # optional
examples/...                               # reference implementation
```

## Output

- File tree of created assets
- Scope and invocation summary for each
- Validation confirmation

## References

- @create-rule skill
- @create-skill skill
- @create-agent skill
