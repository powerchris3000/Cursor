# MVP corpus allowlist

Agents and skills in the SAM MVP may read **only** these paths (plus `use-cases/sam-mvp/fixtures/**` and `use-cases/sam-mvp/golden_prompts/**`).

All paths below were verified to exist under `use-cases/SAM/` when this allowlist was written. If a path is missing at runtime, stop and report it — do not invent a substitute.

## Policies & philosophy

- `use-cases/SAM/content_library/global/policy_docs/concentration_risk_policy.md`
- `use-cases/SAM/content_library/global/policy_docs/sustainable_investment_policy.md`
- `use-cases/SAM/content_library/global/philosophy_docs/esg_philosophy.md`

## Portfolio & IPS

- `use-cases/SAM/content_library/portfolio/ips/moderate_variant_01.md`
- `use-cases/SAM/content_library/portfolio/portfolio_review/mixed_performance_variant_01.md`

## Research & issuer

- `use-cases/SAM/content_library/security/broker_research/technology/variant_01.md`
- `use-cases/SAM/content_library/security/broker_research/technology/variant_02.md`
- `use-cases/SAM/content_library/security/broker_research/technology/variant_03.md`
- `use-cases/SAM/content_library/issuer/ngo_reports/governance_severity_low_01.md`
- `use-cases/SAM/content_library/issuer/engagement_notes/compliance_discussion_variant_01.md`

## Strategy, reports, regulatory, market

- `use-cases/SAM/content_library/global/strategy_documents/board_meeting_summary.md`
- `use-cases/SAM/content_library/global/strategy_documents/strategic_planning_presentation.md`
- `use-cases/SAM/content_library/global/report_templates/risk_committee_compliance_report.md`
- `use-cases/SAM/content_library/global/report_templates/mandate_compliance_standard.md`
- `use-cases/SAM/content_library/regulatory/form_adv/adv_part_2a_canonical.md`
- `use-cases/SAM/content_library/global/market_data/regime_risk_off.md`

## Seed scenario reference

- `use-cases/SAM/data/reference_data/scenarios.yaml`

## Demo scenario docs (golden prompt provenance)

- `use-cases/SAM/docs/demo_scenarios_portfolio_management.md`
- `use-cases/SAM/docs/demo_scenarios_risk_compliance.md`
- `use-cases/SAM/docs/demo_scenarios_executive_leadership.md`

## SAM skill sources (read-only adaptation reference)

- `use-cases/SAM/data/skills/concentration-risk-assessment/SKILL.md`
- `use-cases/SAM/data/skills/audience-adaptive-narrative/SKILL.md`
- `use-cases/SAM/data/skills/portfolio-name-resolution/SKILL.md`
- `use-cases/SAM/data/skills/esg-mandate-compliance/SKILL.md`
- `use-cases/SAM/data/skills/regulatory-lookup/SKILL.md`
- `use-cases/SAM/data/skills/executive-briefing/SKILL.md`
- `use-cases/SAM/data/skills/competitor-ma-analysis/SKILL.md`
- `use-cases/SAM/data/skills/stress-scenario-analysis/SKILL.md`
- `use-cases/SAM/data/skills/attribution-report-generator/SKILL.md`

## Agent persona sources

- `use-cases/SAM/python/ai/agents/pm_cockpit.py`
- `use-cases/SAM/python/ai/agents/risk_compliance.py`
- `use-cases/SAM/python/ai/agents/executive_copilot.py`
- `use-cases/SAM/python/ai/agents/_common.py`
