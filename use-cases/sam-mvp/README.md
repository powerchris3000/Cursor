# SAM MVP — Cursor demo pack

Lightweight, **Snowflake-agnostic** demo of three asset-management agents for Cursor Desktop and Cursor Mobile.

| Agent | Subagent file | Role |
| ----- | ------------- | ---- |
| Portfolio Copilot | `.cursor/agents/sam-portfolio-copilot.md` | Holdings, concentration, research context |
| Risk & Compliance | `.cursor/agents/sam-risk-compliance.md` | Limits, ESG mandate, regulatory lookup |
| Executive Command Center | `.cursor/agents/sam-executive-command.md` | Firm KPIs, strategy narrative, board briefing |

## How to demo (Desktop or Mobile)

1. Open this GitHub repo in Cursor (Desktop app or Mobile).
2. Start a new Agent chat on branch `main` (or this PR branch).
3. Open [DEMO.md](./DEMO.md) and paste a golden prompt — or `@` a subagent:
   - `@sam-portfolio-copilot`
   - `@sam-risk-compliance`
   - `@sam-executive-command`
4. Agents may only use files listed in [allowlist/CORPUS.md](./allowlist/CORPUS.md) plus [fixtures/](./fixtures/).

## Layout

```
use-cases/sam-mvp/
├── README.md                 ← this file
├── DEMO.md                   ← mobile-friendly copy/paste prompts
├── allowlist/CORPUS.md       ← verified SAM reference paths only
├── fixtures/                 ← small shared JSON (holdings, KPIs, breaches)
└── golden_prompts/           ← 4 prompts per agent
```

## Design rules

- **No Snowflake** — no Cortex Analyst/Search, warehouses, or `AM_*` SQL agents.
- **Shared corpus** — all three agents read the same fixtures + allowlisted docs.
- **Shared skills** — concentration, audience narrative, portfolio name resolve, cite-corpus.
- **Synthetic demo data only** — end every answer with the demo disclaimer.

## Upstream reference

Full Snowflake quickstart remains at `use-cases/SAM/` (Apache-2.0). This MVP adapts personas and workflows; it does not run the Snowflake stack.
