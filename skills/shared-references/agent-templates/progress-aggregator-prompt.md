# Progress Aggregator Agent — Prompt Template

Collects progress data across all domains for checkpoint reporting.

## Template

```
AGENT CONTEXT

Task: Aggregate progress across all active domains for {{outcome_path}}.

Input Artifacts:
| Name | Path | Summary |
|------|------|---------|
| Outcome Workspace | {{outcome_path}} | All files in the outcome directory |
| Domains to Check | — | {{domains_to_check}} |
| Last Checkpoint | — | {{last_checkpoint_date}} |

Constraints:
- Read-only — do not modify any files
- Check every listed domain
- Report UNKNOWN for domains where state cannot be determined (max 3 attempts)
- Include artifacts produced since last checkpoint

Expected Output:
Per-domain status table: domain, current status, artifacts produced, blockers (with age), decisions since last checkpoint.

Escalation Target: Checkpoint skill (caller)
```
