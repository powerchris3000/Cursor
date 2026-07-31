---
name: sam-executive-briefing
description: Build a firm-wide executive briefing from SAM MVP KPI fixtures plus shared risk themes for Cursor Desktop or Mobile demos.
disable-model-invocation: false
---

# SAM executive briefing

## When to use

- Board briefing, firm overview, KPI highlights, management committee prep
- Executive golden prompts E1 and E4

## Instructions

1. Read @use-cases/sam-mvp/fixtures/firm_kpis.json — lead with FIRM_AUM, net flows, client count.
2. Table top 5 and bottom 5 strategies by QTD return.
3. Pull shared risk themes from @use-cases/sam-mvp/fixtures/breaches.json (tech concentration, META ESG).
4. Optional strategy context from allowlisted board/strategy docs.
5. Format: Headline KPIs → Performance table → Themes → Decisions needed.
6. Polish with /sam-audience-narrative for board voice.
7. /sam-cite-corpus + disclaimer.

## Output

Executive briefing markdown + Sources.

## References

- @use-cases/SAM/data/skills/executive-briefing/SKILL.md
