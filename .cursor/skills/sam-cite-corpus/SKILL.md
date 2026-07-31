---
name: sam-cite-corpus
description: Enforce Snowflake-agnostic SAM MVP answers that only cite allowlisted corpus files and fixtures. Use for any SAM demo question on Desktop or Mobile.
disable-model-invocation: false
---

# SAM cite corpus

Keep every SAM MVP answer grounded in the curated corpus.

## When to use

- Any Portfolio, Risk, or Executive SAM MVP question
- Before inventing numbers, holdings, KPIs, or policy thresholds
- When the user asks to re-check sources

## Prerequisites

- Read @use-cases/sam-mvp/allowlist/CORPUS.md
- Fixtures under @use-cases/sam-mvp/fixtures/

## Instructions

1. **Open the allowlist** — treat @use-cases/sam-mvp/allowlist/CORPUS.md as the only permitted SAM reference set (plus `use-cases/sam-mvp/fixtures/**` and `golden_prompts/**`).
2. **Prefer fixtures for numbers** — holdings, KPIs, breaches come from JSON fixtures, not live markets.
3. **Cite paths** — every material claim should name the file used (e.g. `use-cases/sam-mvp/fixtures/holdings.json`).
4. **Missing data protocol** — if the answer needs a fact not in the allowlist/fixtures, say exactly: `Not in MVP corpus` and stop inventing.
5. **No Snowflake** — never call Cortex Analyst/Search, warehouses, semantic views, or `AM_*` agents.
6. **Disclaimer** — end with the demo disclaimer from the domain rule.

## Validation

- Every numeric claim maps to a fixture or allowlisted doc
- Response contains at least one concrete `@`/`use-cases/...` citation
- No Snowflake tool names presented as executable steps

## Output

Structured answer with **Sources** bullet list of files read.
