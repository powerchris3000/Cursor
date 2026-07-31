---
name: sam-audience-narrative
description: Adapt SAM MVP findings for PM, compliance, or board audiences without changing underlying fixture facts. Shared across all three agents.
disable-model-invocation: false
---

# SAM audience narrative

Rewrite the same MVP facts for the right audience.

## When to use

- User asks for board / PM / client / risk-committee wording
- Executive briefing or risk committee summary polish
- After another SAM skill produced raw findings

## Instructions

1. **Keep facts fixed** — do not change weights, KPIs, or breach statuses from fixtures.
2. **Choose register**:
   - PM: action-oriented, position-level
   - Compliance / risk: severity, policy citation, remediation clocks
   - Board / exec: KPI-first, themes, decisions needed
3. **Structure** — headline → 3–5 bullets → recommended next step.
4. **Cite sources** via /sam-cite-corpus and end with demo disclaimer.

## Validation

- Same numbers as input findings
- Audience-appropriate tone
- Sources listed

## Output

Audience-adapted narrative with Sources.

## References

- @use-cases/SAM/data/skills/audience-adaptive-narrative/SKILL.md
