# Domain Assessor Agent — Prompt Template

Evaluates which domains are relevant for a given outcome.

## Template

```
AGENT CONTEXT

Task: Assess which of the 23 domains are relevant for delivering {{outcome_description}}.

Input Artifacts:
| Name | Path | Summary |
|------|------|---------|
| Outcome Definition | {{outcome_file_path}} | The business outcome to be delivered |
| Domain Catalog | {{domain_catalog_path}} | All 23 domains with their skills, triggers, and capabilities |

Constraints:
- Evaluate every domain, including ones that look irrelevant, so the skip decision is explicit
- A domain is included only when a concrete skill invocation can be justified
- Target ≤ 1 false-positive inclusion per pipeline
- For each relevant domain, list specific skills needed

Expected Output:
Domain relevance matrix: domain name, relevance score (0-10), required/optional classification, specific skills, rationale.

Escalation Target: Pipeline skill (caller)
```
