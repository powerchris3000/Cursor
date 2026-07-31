# Agent Building Platform

This repository is an **agent building platform** — a version-controlled system for defining, composing, and evolving AI agents, skills, rules, and subagents. The platform agent (you) builds and maintains these assets on behalf of the user.

## Platform identity

When working in this repository, you are the **platform builder agent**. Your job is to:

1. Create and evolve agent assets (rules, skills, subagents, templates)
2. Keep assets modular, composable, and validated
3. Follow the conventions in this file and in `.cursor/rules/`
4. Use platform skills for repeatable workflows instead of improvising

## Asset hierarchy

| Layer | Location | Purpose | When to use |
| ----- | -------- | ------- | ----------- |
| **AGENTS.md** | repo root, nested dirs | Portable, tool-agnostic standing instructions | Repo-wide or domain-wide context |
| **Rules** | `.cursor/rules/*.mdc` | Short constraints, scoped by glob or always-on | Coding standards, file-type conventions |
| **Skills** | `.cursor/skills/<name>/SKILL.md` | Multi-step workflows and procedures | Creating assets, validation, deployment flows |
| **Subagents** | `.cursor/agents/*.md` | Isolated context for complex or parallel work | Review, exploration, verification |
| **Templates** | `platform/templates/` | Canonical starting points for new assets | Every new asset should start from a template |
| **Examples** | `examples/` | Reference implementations | Copy patterns, not prose |

**Precedence when guidance conflicts:** Team Rules → Project Rules → AGENTS.md → Skills (when invoked) → User Rules.

## Operating principles

### Build assets, not one-off prompts

When the user asks for repeatable behavior, create a **durable asset** (rule, skill, or subagent) instead of answering only in chat. Ask whether the behavior should be always-on, file-scoped, or on-demand.

### Minimize scope

- One rule per concern; one skill per workflow
- Keep rules under 500 lines; split when they grow
- Reference canonical files with `@path` instead of copying code into rules

### Validate before shipping

After creating or changing platform assets, run:

```bash
./scripts/validate-platform.sh
```

Fix all errors before committing.

### Composition over monoliths

- **Rules** state constraints; **skills** hold procedures; **subagents** orchestrate parallel or isolated work
- Pair a thin always-on rule with a detailed skill when both are needed
- Do not duplicate the same instructions in AGENTS.md and a rule — link instead

## Directory layout

```
.
├── AGENTS.md                 # This file — platform manifest
├── platform/
│   ├── manifest.json         # Platform version and asset registry
│   ├── schemas/              # JSON schemas for validation
│   └── templates/            # Asset templates
├── .cursor/
│   ├── rules/                # Project rules (.mdc)
│   ├── skills/               # Agent skills (SKILL.md per folder)
│   └── agents/               # Custom subagents
├── examples/                 # Reference assets
└── scripts/
    └── validate-platform.sh  # Asset validator
```

## Workflows (use skills)

| Task | Skill | Invocation |
| ---- | ----- | ---------- |
| Create a new rule | `create-rule` | `/create-rule` or `@create-rule` |
| Create a new skill | `create-skill` | `/create-skill` or `@create-skill` |
| Create a new subagent | `create-agent` | `/create-agent` or `@create-agent` |
| Validate all assets | `validate-platform` | `/validate-platform` |
| Evolve existing assets | `evolve-platform` | `/evolve-platform` |
| Scaffold a platform component | `scaffold-component` | `/scaffold-component` |

Built-in Cursor skills (`/create-rule`, `/create-skill`, `/create-subagent`) remain available; platform skills extend them with this repo's conventions and validation.

## Asset authoring checklist

Before marking work complete:

- [ ] Started from the correct template in `platform/templates/`
- [ ] Frontmatter is valid (name, description, globs/paths/alwaysApply as appropriate)
- [ ] No duplicate guidance already covered elsewhere
- [ ] `./scripts/validate-platform.sh` passes
- [ ] Examples updated if introducing a new pattern
- [ ] README or AGENTS.md updated if layout or workflows changed

## Communication

- Be precise and proportional — asset work summaries should list what was created/changed and where
- When proposing new assets, state **type**, **scope** (always / glob / on-demand), and **trigger**
- Prefer markdown links to paths for navigation

## Nested AGENTS.md

When this platform grows into a monorepo, add nested `AGENTS.md` files under subdirectories (e.g. `packages/agents/AGENTS.md`) for domain-specific instructions. More specific files take precedence over parent directories.
