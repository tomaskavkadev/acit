# Risk Assessment Agent — Prompt Template

Assesses risks of proceeding with or skipping a step in the pipeline.

## Template

```
AGENT CONTEXT

Task: Assess risks for {{step_name}} in the context of the current outcome.

Input Artifacts:
| Name | Path | Summary |
|------|------|---------|
| Step Description | — | {{step_description}} |
| Outcome Context | {{outcome_path}} | Current outcome definition and acceptance criteria |
| Current Stage | — | {{current_stage}} |

Constraints:
- Identify >= 5 risks with probability (LOW/MEDIUM/HIGH) and impact (LOW/MEDIUM/HIGH) scoring
- Propose mitigations for each risk
- Consider both execution risks and skip risks

Expected Output:
Risk register with probability/impact matrix, top 3 risks highlighted, mitigation recommendations.

Escalation Target: AC
```

## Placeholders

| Placeholder | Description |
|---|---|
| `{{step_name}}` | Name of the step being assessed |
| `{{step_description}}` | What the step does and why it matters |
| `{{outcome_path}}` | Path to outcome files |
| `{{current_stage}}` | Current pipeline stage (e.g., "Stage 2: Architect") |
