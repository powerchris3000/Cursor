---
name: sam-esg-mandate-check
description: Check ESG mandate compliance for SAM MVP portfolios, including the seeded META CCC breach on AI & Digital Innovation.
disable-model-invocation: false
---

# SAM ESG mandate check

## When to use

- ESG mandate, grade breach, META downgrade, stewardship issues
- Risk golden prompt R3

## Instructions

1. Resolve portfolio (default SAM AI & Digital Innovation for META scenario).
2. Read mandate + issues from @use-cases/sam-mvp/fixtures/breaches.json and @use-cases/sam-mvp/fixtures/holdings.json.
3. Cross-read @use-cases/SAM/data/reference_data/scenarios.yaml mandate_compliance block and @use-cases/SAM/content_library/global/philosophy_docs/esg_philosophy.md.
4. Optionally skim @use-cases/SAM/content_library/issuer/ngo_reports/governance_severity_low_01.md and engagement notes for qualitative context — do not invent controversies beyond those files.
5. Report severity HIGH/MEDIUM/LOW, deadline, suggested replacements from fixtures only.
6. /sam-cite-corpus + disclaimer.

## Output

ESG issue table + remediation + Sources.

## References

- @use-cases/SAM/data/skills/esg-mandate-compliance/SKILL.md
