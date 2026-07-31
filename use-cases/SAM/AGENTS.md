# SAM reference (vendored)

This directory is the full Snowflake Agentic AI for Asset Management quickstart, vendored for reference.

**For Cursor Desktop/Mobile demos, use `use-cases/sam-mvp/` instead** — that pack is Snowflake-agnostic.

## Do not

- Treat this entire tree as unbounded runtime context for MVP agents
- Invent missing files if a path is absent — stop and ask
- Run Snowflake setup scripts as part of the Cursor MVP demo

## Verified entry points

- Personas: `python/ai/agents/pm_cockpit.py`, `risk_compliance.py`, `executive_copilot.py`
- Demo docs: `docs/demo_scenarios_portfolio_management.md`, `demo_scenarios_risk_compliance.md`, `demo_scenarios_executive_leadership.md`
- Provenance: `PROVENANCE.md`
