---
name: sam-competitor-intel
description: Lightweight competitor or market context for SAM MVP using allowlisted press or broker research files only — no M&A simulator.
disable-model-invocation: false
---

# SAM competitor intel

## When to use

- Competitor intelligence, strategic context from research corpus
- Executive demos when user asks what the market/research says

## Instructions

1. Read only allowlisted broker research / strategy docs from CORPUS.md.
2. Summarize what those documents actually say — no synthetic deal models or EPS accretion math.
3. If user requests full M&A simulation → explain MVP excludes Snowflake `ma_simulation`; offer qualitative strategic notes from corpus only.
4. /sam-cite-corpus + disclaimer.

## Output

Intel bullets with citations + Sources.

## References

- @use-cases/SAM/data/skills/competitor-ma-analysis/SKILL.md
