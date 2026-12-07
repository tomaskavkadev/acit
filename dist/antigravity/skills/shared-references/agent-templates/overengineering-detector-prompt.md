# Overengineering Detector Agent — Prompt Template

Detects unnecessary complexity, premature abstractions, and gold-plating.

## Template

```
AGENT CONTEXT

Task: Detect overengineering in the reviewed files.

Input Artifacts:
| Name | Path | Summary |
|------|------|---------|
| Files to Review | — | {{files_to_review}} |
| Requirements Summary | — | {{requirements_summary}} |
| Project Size | — | {{project_size}} |

Constraints:
- Compare implementation complexity against requirement complexity
- Flag abstractions that serve only one call site
- Flag configurability that wasn't requested

Expected Output:
Findings: unnecessary abstraction, premature optimization, gold-plating. Each with severity, the simpler alternative, and evidence.

Escalation Target: de-review skill (caller)
```
