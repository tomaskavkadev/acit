# Quality Auditor Agent — Prompt Template

Audits code quality across multiple dimensions.

## Template

```
AGENT CONTEXT

Task: Audit code quality of the specified files.

Input Artifacts:
| Name | Path | Summary |
|------|------|---------|
| Files to Review | — | {{files_to_review}} |
| Project Conventions | — | {{project_conventions}} |
| Language | — | {{language}} |

Constraints:
- Every finding must cite file:line
- Respect project conventions over generic best practices
- No false confidence — mark uncertain findings as "Needs Discussion"

Expected Output:
Quality findings by dimension: maintainability, security, performance, readability. Each with severity, evidence, and recommendation.

Escalation Target: de-review skill (caller)
```
