# Use cases

Reference implementations and domain materials for building Cursor agents.

## SAM — Agentic AI for Asset Management

| Field | Value |
| ----- | ----- |
| **Local path** | `use-cases/SAM/` |
| **Upstream** | [Snowflake-Labs/sfguide-agentic-ai-for-asset-management](https://github.com/Snowflake-Labs/sfguide-agentic-ai-for-asset-management) |
| **License** | Apache-2.0 (see `SAM/LICENSE`) |

This folder vendors the Snowflake **Agentic AI for Asset Management (SAM)** quickstart under a short name for platform work. It is reference material — not a fork with ongoing sync. To refresh from upstream, re-vendor or add a git subtree/submodule later.

### MVP agents to mimic (from upstream)

| Agent | Upstream docs | Key skills (examples) |
| ----- | ------------- | --------------------- |
| Portfolio Copilot | `SAM/docs/demo_scenarios_portfolio_manager.md` | attribution, backtest, Monte Carlo |
| Risk & Compliance | `SAM/docs/demo_scenarios_risk_compliance.md` | concentration risk, ESG mandate, breach reports |
| Executive Command Center | `SAM/docs/demo_scenarios_executive.md` | executive briefing, competitive intelligence, strategy ranking |

### Where to look first

- Agent definitions: `SAM/python/ai/agents/`
- Skill definitions: `SAM/data/skills/`
- Demo conversations: `SAM/docs/demo_scenarios_*.md`
- Document corpus: `SAM/content_library/`
