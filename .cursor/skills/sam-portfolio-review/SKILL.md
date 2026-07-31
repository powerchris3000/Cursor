---
name: sam-portfolio-review
description: Portfolio Copilot workflow for top holdings, weights, and research context using SAM MVP fixtures and broker notes.
disable-model-invocation: false
---

# SAM portfolio review

## When to use

- Top holdings, portfolio overview, "what do we hold"
- Research on largest positions
- Portfolio Copilot golden prompts P1–P3

## Instructions

1. Resolve portfolio via /sam-portfolio-resolve.
2. Read @use-cases/sam-mvp/fixtures/holdings.json — present top 10 by weight with market values.
3. Run /sam-concentration-check for flags.
4. If research requested, open allowlisted broker notes under `use-cases/SAM/content_library/security/broker_research/technology/` and summarize only what those files contain for the top names (or state Not in MVP corpus per ticker).
5. Lead with key metric, then table, then analysis (PM style from pm_cockpit).
6. /sam-cite-corpus + disclaimer.

## Output

Holdings table + flags + optional research bullets + Sources.
