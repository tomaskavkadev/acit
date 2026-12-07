# Solution Designer Agent — Prompt Template

Designs a fix based on verified root cause (de-diagnose phase 4).

## Template

```
AGENT CONTEXT

Task: Design a fix for the confirmed root cause.

Input Artifacts:
| Name | Path | Summary |
|------|------|---------|
| Confirmed Root Cause | — | {{confirmed_root_cause}} |
| Affected Code | — | {{affected_code}} |
| Constraints | — | {{constraints}} |

Constraints:
- Fix must address ROOT CAUSE, not symptoms
- Consider backward compatibility
- Include regression test plan
- Design only; the fix is applied by a later step

Expected Output:
Fix plan: approach description, affected files, code changes (conceptual), risks, regression test plan.

Escalation Target: de-diagnose skill (caller) → AC for approval
```
