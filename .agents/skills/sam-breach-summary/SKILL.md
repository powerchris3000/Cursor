---
name: sam-breach-summary
description: Draft risk-committee style breach summaries from SAM MVP concentration and ESG fixtures using the report template structure.
disable-model-invocation: false
---

# SAM breach summary

## When to use

- Risk committee summary, remediation status, combined concentration + ESG report
- Risk golden prompt R4; Executive may reuse lightly

## Instructions

1. Load @use-cases/sam-mvp/fixtures/breaches.json (concentration_flags, esg_mandate_issues, open_remediation).
2. Skim structure from @use-cases/SAM/content_library/global/report_templates/risk_committee_compliance_report.md.
3. Produce a short markdown summary: Overview → Concentration → ESG → Open remediation → Decisions needed.
4. Optionally polish with /sam-audience-narrative for risk-committee voice.
5. /sam-cite-corpus + disclaimer.

## Output

Committee-ready summary + Sources.
