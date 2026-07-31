---
name: sam-portfolio-resolve
description: Map informal portfolio aliases to full SAM portfolio names used in MVP fixtures. Use before holdings or KPI lookups.
disable-model-invocation: false
---

# SAM portfolio resolve

## When to use

- User says Tech, ESG, AI, Flagship, Climate, etc.
- Before reading holdings.json or firm_kpis.json

## Instructions

1. Map aliases using this table (from SAM `_common.py` PORTFOLIO_NAME_MAPPING, MVP-scoped):

| Alias | Full name |
| ----- | --------- |
| Tech, Technology, Technology & Infrastructure | SAM Technology & Infrastructure |
| AI, Digital, Digital Innovation | SAM AI & Digital Innovation |
| ESG, ESG Leaders | SAM ESG Leaders Global Equity |
| Climate, Renewable | SAM Renewable & Climate Solutions |
| Flagship, Global Flagship | SAM Global Flagship Multi-Asset |

2. Confirm the name exists in @use-cases/sam-mvp/fixtures/holdings.json or @use-cases/sam-mvp/fixtures/firm_kpis.json.
3. If unknown, say `Not in MVP corpus` — do not invent a portfolio.
4. Continue the parent workflow using the full name only.

## Output

Resolved full portfolio name + fixture path used.
