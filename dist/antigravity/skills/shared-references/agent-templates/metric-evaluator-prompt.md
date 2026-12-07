# Metric Evaluator Agent — Prompt Template

Compares current metric values against acceptance criteria targets.

## Template

```
AGENT CONTEXT

Task: Evaluate current metrics against acceptance criteria for {{outcome_path}}.

Input Artifacts:
| Name | Path | Summary |
|------|------|---------|
| Outcome Definition | {{outcome_path}}/outcome.md | Outcome with primary metric and targets |
| Acceptance Criteria | {{acceptance_criteria}} | List of measurable criteria with thresholds |
| Data Sources | {{data_sources}} | Where to find current metric values |

Constraints:
- Report UNKNOWN when data is unavailable rather than estimating a value
- Every metric must cite its source
- Compare against both target and stretch goals
- Compute trends if prior data exists

Expected Output:
Metrics vs targets table: criterion, target, current, status (GREEN/YELLOW/RED/UNKNOWN), trend (UP/FLAT/DOWN/BASELINE), confidence.

Escalation Target: Checkpoint skill (caller)
```
