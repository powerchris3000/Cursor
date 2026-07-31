---
name: sam-stress-read
description: Lightweight stress and market-regime read for SAM MVP using the risk-off regime note and current holdings fixtures.
disable-model-invocation: false
---

# SAM stress read

## When to use

- Stress, regime, risk-off, what to watch in a book
- Portfolio golden prompt P4; Risk may use for context

## Instructions

1. Read @use-cases/SAM/content_library/global/market_data/regime_risk_off.md.
2. Read relevant portfolio from @use-cases/sam-mvp/fixtures/holdings.json.
3. Connect regime themes to actual large weights (e.g. Tech concentration) without inventing scenario PnL.
4. List 3 PM watch-outs and any open concentration flags from breaches.json.
5. /sam-cite-corpus + disclaimer.

## Output

Regime summary → portfolio implications → watch-outs → Sources.

## References

- @use-cases/SAM/data/skills/stress-scenario-analysis/SKILL.md
