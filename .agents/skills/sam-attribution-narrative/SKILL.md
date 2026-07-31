---
name: sam-attribution-narrative
description: Qualitative performance narrative for SAM MVP using portfolio review notes and firm KPI fixtures without Snowflake attribution engines.
disable-model-invocation: false
---

# SAM attribution narrative

## When to use

- "why did we outperform", performance drivers, strategy ranking context
- Portfolio or Executive agents when quantitative Brinson engines are unavailable

## Instructions

1. Read @use-cases/SAM/content_library/portfolio/portfolio_review/mixed_performance_variant_01.md for qualitative drivers.
2. Read strategy returns from @use-cases/sam-mvp/fixtures/firm_kpis.json when firm/strategy context is needed.
3. Produce a narrative attribution: what helped / hurt / what to monitor — clearly labeled as qualitative MVP narrative, not Brinson output.
4. Do not fabricate factor percentages.
5. /sam-cite-corpus + disclaimer.

## Output

Performance narrative with explicit "qualitative MVP" label + Sources.

## References

- @use-cases/SAM/data/skills/attribution-report-generator/SKILL.md
