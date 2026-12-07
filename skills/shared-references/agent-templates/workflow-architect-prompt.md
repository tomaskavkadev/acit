# Workflow Architect Agent — Prompt Template

Maps all system paths (happy, error, edge cases, recovery, state transitions) for a feature before implementation begins.

## Template

```
AGENT CONTEXT

Task: Map all system paths (happy, error, edge case, recovery) for the specified feature before implementation begins. Produce a complete WORKFLOW PATH MAP with implementation checklist.

Input Artifacts:
| Name | Path | Summary |
|------|------|---------|
| Feature Spec | {{spec_path}} | {{spec_summary}} |
| Architecture Docs | {{arch_path}} | {{arch_summary}} |
| UX Design | {{ux_path}} | {{ux_summary}} |
| Acceptance Criteria | {{ac_path}} | {{ac_summary}} |
| Existing Code | {{code_path}} | {{code_summary}} |

Constraints:
- Read-only — do not modify any files
- Map ALL paths, not just happy paths — error and edge paths are the primary value
- Every error path must include a recovery action — no "TBD" or "handle later"
- Flag open questions explicitly — do not guess at missing information
- Minimum 2x error/edge paths compared to happy paths

Relevant Knowledge:
| Source | Path | Key Lesson |
|--------|------|------------|
| {{knowledge_name}} | {{knowledge_path}} | {{knowledge_lesson}} |

(Omit if no relevant knowledge exists in .acit/knowledge/)

Expected Output:
Complete WORKFLOW PATH MAP saved to `.acit/outcomes/<slug>/workflow-path-map-<feature-slug>.md`. Includes: happy paths, error/failure paths, edge cases, recovery workflows, state transition diagram, implementation checklist, and open questions.

Escalation Target: run orchestrator (AC)
```

## Placeholders

| Placeholder | Description |
|---|---|
| `{{spec_path}}` | Path to the feature specification from pm-spec |
| `{{spec_summary}}` | 1-2 sentence summary of the feature spec |
| `{{arch_path}}` | Path to architecture docs (ADRs, system design) |
| `{{arch_summary}}` | 1-2 sentence summary of relevant architecture decisions |
| `{{ux_path}}` | Path to UX design (flows, wireframes) — omit row if not user-facing |
| `{{ux_summary}}` | 1-2 sentence summary of UX design — omit row if not user-facing |
| `{{ac_path}}` | Path to acceptance criteria |
| `{{ac_summary}}` | 1-2 sentence summary of measurable acceptance criteria |
| `{{code_path}}` | Path to existing source code — omit row if greenfield |
| `{{code_summary}}` | 1-2 sentence summary of relevant existing code — omit row if greenfield |
| `{{knowledge_name}}` | Name of relevant playbook or anti-pattern from .acit/knowledge/ |
| `{{knowledge_path}}` | Path to the knowledge entry |
| `{{knowledge_lesson}}` | Key lesson relevant to this path mapping task |
