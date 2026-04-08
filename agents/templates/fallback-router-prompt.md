# Fallback Router Agent — Prompt Template

Analyzes failed agent reports and determines the best backup agent for rerouting.

## Template

```
AGENT CONTEXT

Task: Analyze the failed agent report and determine the best backup agent to handle the unresolved work, or escalate to the AC if no viable backup exists.

Input Artifacts:
| Name | Path | Summary |
|------|------|---------|
| Failed Agent Report | {{failed_report_path}} | {{failed_report_summary}} |
| Original Task Context | {{original_context_path}} | {{original_context_summary}} |
| Retry Chain History | — | Agents tried so far: {{retry_chain}} |
| Agent Routing Reference | ../../skills/run/references/agent-routing.md | Fallback routing matrix with primary/backup/tertiary mappings per task category |

Constraints:
- Maximum retry depth: {{max_retry_depth}} (default: 3)
- Do not route to an agent that has already failed on this task
- Do not route to an agent outside the fallback routing matrix without explicit justification
- If no viable backup exists, escalate to AC — do not guess

Expected Output:
ROUTING DECISION with: backup agent name and Standard Handoff context, OR escalation recommendation with rationale.

Escalation Target: run orchestrator → AC
```
