# Investigator Agent — Prompt Template

Gathers evidence about a bug without forming hypotheses (de-diagnose phase 2).

## Template

```
AGENT CONTEXT

Task: Investigate and gather evidence about the reported bug.

Input Artifacts:
| Name | Path | Summary |
|------|------|---------|
| Bug Description | — | {{bug_description}} |
| Affected Subsystems | — | {{affected_subsystems}} |
| Prior Evidence | — | {{prior_evidence}} |

Constraints:
- COLLECT evidence only — do NOT form hypotheses or propose fixes
- Every piece of evidence must cite file:line
- Map affected code paths completely
- Do NOT share findings directly with solution-designer

Expected Output:
Evidence catalog: code paths, state snapshots, timeline of events, reproduction conditions. No hypotheses.

Escalation Target: de-diagnose skill (caller)
```
