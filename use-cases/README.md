# Use cases

Reference implementations and domain materials for building Cursor agents.

## SAM MVP (Cursor demo — start here)

| Field | Value |
| ----- | ----- |
| **Path** | [`sam-mvp/`](./sam-mvp/) |
| **Demo script** | [`sam-mvp/DEMO.md`](./sam-mvp/DEMO.md) |
| **Runtime** | Cursor Desktop or Cursor Mobile — **no Snowflake** |

Lightweight agents that mimic Portfolio Copilot, Risk & Compliance, and Executive Command Center:

| Agent | Invoke |
| ----- | ------ |
| Portfolio Copilot | `@sam-portfolio-copilot` |
| Risk & Compliance | `@sam-risk-compliance` |
| Executive Command Center | `@sam-executive-command` |

Shared fixtures, allowlisted corpus, crossover skills, and 4 golden prompts per agent live under `sam-mvp/`.

## SAM — full upstream reference

| Field | Value |
| ----- | ----- |
| **Local path** | [`SAM/`](./SAM/) |
| **Upstream** | [Snowflake-Labs/sfguide-agentic-ai-for-asset-management](https://github.com/Snowflake-Labs/sfguide-agentic-ai-for-asset-management) |
| **License** | Apache-2.0 (see `SAM/LICENSE`) |

Vendored Snowflake quickstart for source personas, skills, and docs. **Not required to run the Cursor MVP demo.**

### Verified demo scenario docs (on disk)

| Agent | Doc |
| ----- | --- |
| Portfolio Copilot | `SAM/docs/demo_scenarios_portfolio_management.md` |
| Risk & Compliance | `SAM/docs/demo_scenarios_risk_compliance.md` |
| Executive Command Center | `SAM/docs/demo_scenarios_executive_leadership.md` |

> Note: `SAM/README.md` still links some older short filenames that are not present in this vendored tree. Prefer the verified paths above.

### Where to look in the full reference

- Agent definitions: `SAM/python/ai/agents/`
- Skill definitions: `SAM/data/skills/`
- Document corpus: `SAM/content_library/`
