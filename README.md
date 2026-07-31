# Agent Building Platform

A version-controlled foundation for building, composing, and evolving AI agents in Cursor. This repo gives you (and your agent) a structured place for rules, skills, subagents, templates, and validation — so agent behavior improves over time instead of living only in chat history.

## Quick start

1. **Read** [`AGENTS.md`](./AGENTS.md) — the platform manifest your agent loads automatically
2. **Use skills** in Cursor Agent chat:
   - `/create-rule` — add a scoped or always-on rule
   - `/create-skill` — add a multi-step workflow skill
   - `/create-agent` — add a custom subagent
   - `/validate-platform` — check all assets
3. **Validate** locally:

```bash
chmod +x scripts/validate-platform.sh
./scripts/validate-platform.sh
```

## What's included

| Path | Purpose |
| ---- | ------- |
| [`AGENTS.md`](./AGENTS.md) | Repo-wide agent instructions (tool-agnostic) |
| [`.cursor/rules/`](./.cursor/rules/) | Cursor project rules (`.mdc`) |
| [`.cursor/skills/`](./.cursor/skills/) | Platform workflow skills |
| [`.cursor/agents/`](./.cursor/agents/) | Custom subagents for review and validation |
| [`platform/templates/`](./platform/templates/) | Starting templates for new assets |
| [`platform/schemas/`](./platform/schemas/) | JSON schemas for asset validation |
| [`examples/`](./examples/) | Reference rule and skill implementations |
| [`scripts/validate-platform.sh`](./scripts/validate-platform.sh) | Validates structure and frontmatter |

## Design philosophy

- **Rules** = short constraints (what must always or conditionally be true)
- **Skills** = procedures (how to do multi-step work)
- **Subagents** = isolated workers (explore, review, verify in parallel)
- **Templates** = consistency (every new asset starts the same way)
- **Validation** = safety (catch broken frontmatter before merge)

## Adding your first custom asset

### Rule (always-on or file-scoped)

```bash
# In Agent chat:
/create-rule
```

Or copy [`platform/templates/rule.mdc.template`](./platform/templates/rule.mdc.template) to `.cursor/rules/my-rule.mdc`.

### Skill (on-demand workflow)

Copy [`platform/templates/skill/SKILL.md.template`](./platform/templates/skill/SKILL.md.template) to `.cursor/skills/my-workflow/SKILL.md`, then run validation.

### Subagent

Copy [`platform/templates/agent/AGENT.md.template`](./platform/templates/agent/AGENT.md.template) to `.cursor/agents/my-agent.md`.

## CI

GitHub Actions runs `validate-platform.sh` on push and pull request to `main`.

## Learn more

- [Cursor Rules](https://cursor.com/docs/rules)
- [Cursor Skills](https://cursor.com/docs/skills)
- [Cursor Subagents](https://cursor.com/docs/subagents)
- [Agent Skills open standard](https://agentskills.io)
