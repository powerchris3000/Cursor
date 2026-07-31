---
name: create-agent
description: Create a custom Cursor subagent in .cursor/agents/ for delegated, isolated, or parallel work. Use when the user wants a specialist agent, reviewer, or verifier.
disable-model-invocation: false
---

# Create agent (subagent)

Create a custom subagent definition in `.cursor/agents/`.

## When to use

- Task benefits from **isolated context** (long exploration, verbose output)
- **Parallel** workstreams (review while building)
- **Specialist** role (security, architecture, validation)
- Independent **verification** of completed work

Prefer a **skill** instead when the task is single-purpose and completes in one shot.

## Instructions

1. **Clarify delegation triggers** — when should the parent agent spawn this subagent?

2. **Choose configuration**:
   | Field | Typical values |
   | ----- | -------------- |
   | `model` | `inherit` or specific model ID |
   | `readonly` | `true` for reviewers/auditors |
   | `is_background` | `true` for long parallel tasks |

3. **Create file** — copy @platform/templates/agent/AGENT.md.template to `.cursor/agents/<name>.md`

4. **Write frontmatter** — `name`, `description` (≥20 chars), model/readonly/background flags

5. **Write prompt body**:
   - Role statement
   - Numbered invocation steps
   - Structured output format for parent
   - Scope constraints

6. **Validate**:
   ```bash
   ./scripts/validate-platform.sh
   ```

7. **Register** — add to `platformAgents` in @platform/manifest.json if core platform agent

## Output

- `.cursor/agents/<name>.md`
- Validation pass confirmation
- Delegation trigger summary

## References

- @.cursor/agents/platform-reviewer — example platform subagent
- @.cursor/rules/agents-authoring.mdc
- https://cursor.com/docs/subagents
