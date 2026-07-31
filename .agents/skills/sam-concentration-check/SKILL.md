---
name: sam-concentration-check
description: Run issuer concentration checks against SAM policy thresholds using MVP holdings fixtures. Shared by Portfolio, Risk, and Executive demos.
disable-model-invocation: false
---

# SAM concentration check

Policy-driven concentration scan for the Cursor SAM MVP.

## When to use

- "concentration", "position limits", "warning threshold", "breach", "daily concentration check"
- Portfolio or Risk agents reviewing SAM Technology & Infrastructure

## Prerequisites

- @use-cases/sam-mvp/fixtures/holdings.json
- @use-cases/sam-mvp/fixtures/breaches.json
- @use-cases/SAM/content_library/global/policy_docs/concentration_risk_policy.md

## Instructions

1. **Resolve portfolio name** — use /sam-portfolio-resolve if the user gave an alias (Tech → SAM Technology & Infrastructure).
2. **Load thresholds from policy** — read the concentration policy; confirm issuer warning **6.5%** and breach **7.0%** (cite the policy file).
3. **Load positions** — read holdings.json for the portfolio; list weights descending.
4. **Classify** — `<6.5%` compliant; `6.5–7.0%` WARNING; `>7.0%` BREACH. Cross-check breaches.json.
5. **Report** — table of flagged tickers with weight, status, severity, and remediation hint.
6. **Cite + disclaimer** — follow /sam-cite-corpus.

## Validation

- Thresholds match the policy doc
- AAPL 7.2% BREACH and MSFT/NVDA WARNINGs appear for Tech when using fixtures
- No invented positions

## Output

Flagged-positions table + Sources + demo disclaimer.

## References

- @use-cases/SAM/data/skills/concentration-risk-assessment/SKILL.md
