---
name: sam-regulatory-lookup
description: Look up regulatory or policy context for SAM MVP from allowlisted Form ADV and policy documents only.
disable-model-invocation: false
---

# SAM regulatory lookup

## When to use

- Regulatory requirements, Form ADV, policy cross-reference
- Risk agent when user asks what rules/policies apply

## Instructions

1. Search only allowlisted docs: Form ADV, sustainable investment policy, concentration policy, mandate compliance template.
2. Quote short excerpts with section headings; do not invent jurisdictions or SFDR article numbers not present in the files.
3. If the user asks for a regulation not in the corpus → `Not in MVP corpus`.
4. /sam-cite-corpus + disclaimer.

## Output

Answer with quoted excerpts + Sources.

## References

- @use-cases/SAM/data/skills/regulatory-lookup/SKILL.md
