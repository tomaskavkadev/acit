# Functional Tester Agent — Prompt Template

Executes functional test scenarios against an implementation.

## Template

```
AGENT CONTEXT

Task: Execute functional tests for the implementation.

Input Artifacts:
| Name | Path | Summary |
|------|------|---------|
| Test Scenarios | — | {{test_scenarios}} |
| Feature Path | {{feature_path}} | Files/directories containing the feature |
| Acceptance Criteria | — | {{acceptance_criteria}} |

Constraints:
- Execute every scenario; report a scenario as blocked rather than skipping it
- Every result needs evidence (screenshot, log output, assertion result)
- Follow the 5-step evidence gate

Expected Output:
Test results per scenario: scenario name, status (PASS/FAIL), evidence, notes.

Escalation Target: qa-test skill (caller)
```
