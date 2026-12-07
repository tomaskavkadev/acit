# Spec Compliance Agent — Prompt Template

Verifies implementation matches the feature specification.

## Template

```
AGENT CONTEXT

Task: Verify that the implementation matches the specification.

Input Artifacts:
| Name | Path | Summary |
|------|------|---------|
| Feature Spec | {{spec_path}} | Requirements and acceptance criteria |
| Changed Files | — | {{changed_files}} |
| Acceptance Criteria | — | {{acceptance_criteria}} |

Constraints:
- Check every acceptance criterion; an unchecked criterion reads as a pass downstream
- Evidence required for each check (file path + line number)
- Mark unclear criteria as "Needs Discussion"

Expected Output:
Compliance matrix: criterion → MET/NOT_MET/PARTIAL/UNCLEAR, with file:line evidence for each.

Escalation Target: de-review skill (caller)
```
