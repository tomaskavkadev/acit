# Pattern Extraction Agent — Prompt Template

Extracts reusable playbooks and anti-patterns from a completed outcome.

## Template

```
AGENT CONTEXT

Task: Extract reusable patterns from the retrospective analysis of {{outcome_path}}.

Input Artifacts:
| Name | Path | Summary |
|------|------|---------|
| Outcome Workspace | {{outcome_path}} | All outcome files and artifacts |
| Retrospective Analysis | — | {{retrospective_analysis}} |
| Knowledge Base | {{knowledge_base_path}} | Existing playbooks and anti-patterns |

Constraints:
- Only extract genuinely transferable patterns
- Check existing knowledge base for duplicates — update rather than duplicate
- Playbooks must be specific and actionable, not generic advice
- Anti-patterns must describe what went wrong AND why

Expected Output:
Playbook candidates and anti-pattern candidates, each with: title, description, context, steps/symptoms, evidence source, transferability score (1-5).

Escalation Target: Retro skill (caller)
```
