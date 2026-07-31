# Agent Building Platform

A version-controlled foundation for building, composing, and evolving AI agents in Cursor. This repo gives you (and your agent) a structured place for rules, skills, subagents, templates, and validation — so agent behavior improves over time instead of living only in chat history.

## Quick start

1. **Pull latest `main`** and open this repo as the **workspace root** (not a parent folder)
2. **Read** [`AGENTS.md`](./AGENTS.md) — loaded automatically by Cursor Agent (local + cloud)
3. **Reload Cursor** after pulling: `Cmd/Ctrl+Shift+P` → "Developer: Reload Window"
4. **Check Customize → Rules** — you should see project rules under `.cursor/rules/`
5. **Check Customize → Skills** — you should see skills from `.cursor/skills/` and `.agents/skills/`
6. **Use skills** in Cursor Agent chat:
   - `/create-rule` — add a scoped or always-on rule
   - `/create-skill` — add a multi-step workflow skill
   - `/create-agent` — add a custom subagent
   - `/validate-platform` — check all assets
3. **Validate** locally:

```bash
chmod +x scripts/validate-platform.sh
./scripts/validate-platform.sh
```

## SAM MVP demo (Desktop or Mobile)

Run the lightweight asset-management agents **without Snowflake**:

1. Open this repo in Cursor Desktop or Mobile
2. Follow [`use-cases/sam-mvp/DEMO.md`](./use-cases/sam-mvp/DEMO.md)
3. `@sam-portfolio-copilot`, `@sam-risk-compliance`, or `@sam-executive-command`

Shared fixtures, crossover skills, and golden prompts live under [`use-cases/sam-mvp/`](./use-cases/sam-mvp/). Full upstream reference (not required for the demo): [`use-cases/SAM/`](./use-cases/SAM/).

## What's included

| Path | Purpose |
| ---- | ------- |
| [`AGENTS.md`](./AGENTS.md) | Repo-wide agent instructions (always loaded) |
| [`.cursorrules`](./.cursorrules) | Legacy fallback rules at repo root |
| [`.cursor/rules/`](./.cursor/rules/) | Cursor project rules (`.mdc`) |
| [`.cursor/skills/`](./.cursor/skills/) | Platform + SAM MVP workflow skills |
| [`.agents/skills/`](./.agents/skills/) | Skill mirror (Agent Skills standard) |
| [`.cursor/agents/`](./.cursor/agents/) | Custom subagents (platform + SAM MVP) |
| [`use-cases/sam-mvp/`](./use-cases/sam-mvp/) | Snowflake-agnostic SAM demo corpus |
| [`use-cases/SAM/`](./use-cases/SAM/) | Vendored upstream SAM reference |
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

## Troubleshooting: rules/skills not showing

If Customize → Rules or Skills looks empty:

1. **Open the repo root** — `Cursor` must be the opened folder, not a parent directory
2. **Pull latest main** — `git pull origin main`
3. **Reload window** — `Cmd/Ctrl+Shift+P` → "Developer: Reload Window"
4. **Verify files exist** locally:
   ```bash
   ls .cursor/rules/*.mdc .cursor/skills/*/SKILL.md .agents/skills/*/SKILL.md AGENTS.md .cursorrules
   ```
5. **AGENTS.md always loads** even if the UI is empty — it includes mandatory bootstrap instructions
6. **`.cursorrules`** at repo root is a legacy fallback Cursor still reads
7. **Invoke skills manually** — type `/create-rule` or `@create-rule` in Agent chat

If rules still don't appear in the UI but exist on disk, the agent should still follow `AGENTS.md` and read `.cursor/rules/` from the repo when instructed.

## Learn more

- [Cursor Rules](https://cursor.com/docs/rules)
- [Cursor Skills](https://cursor.com/docs/skills)
- [Cursor Subagents](https://cursor.com/docs/subagents)
- [Agent Skills open standard](https://agentskills.io)
