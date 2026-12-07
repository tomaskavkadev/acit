# SKILL.md Template — Canonical Structure

All SKILL.md files in the ACIT plugin must follow this structure. This document is the reference for skill authors.

## Frontmatter

```yaml
---
name: acit:skill-name
description: >
  Use when [user intent 1], [user intent 2], or [user intent 3].
  Also use when the user says "[natural language trigger]".
  Triggers on /acit:skill-name <arg>.
disable-model-invocation: true
argument-hint: "<arg>"
---
```

### Description Rules

- **Start with "Use when"** — never start with what the skill does internally
- **List 2-4 concrete user intent phrases** — "wants to check progress", "needs a status report"
- **Include natural language triggers** — "how are we doing", "let's review progress"
- **End with the trigger command** — `Triggers on /acit:skill-name <arg>.`
- **Don't summarize the internal workflow** — the description is for matching user intent, not documenting behavior

### Anti-Pattern Examples

BAD: "Aggregates progress across all active domains, compares current metrics against acceptance-criteria targets, and generates a leadership-grade checkpoint report."
→ This summarizes workflow. The LLM will shortcut by following this description instead of reading the full SKILL.md.

GOOD: "Use when the user wants to check progress on active outcomes, needs metrics compared against acceptance-criteria targets, or needs a status report for leadership. Also use when the user asks 'how are we doing' or 'where do we stand'. Triggers on /acit:checkpoint [outcome-name]."
→ This describes WHEN to trigger. The LLM reads the full SKILL.md for HOW.

---

## Body Structure

```markdown
# skill-name — Title

## Overview
2-3 sentences describing the skill's purpose. What problem does it solve? What does the user get?
Don't repeat the workflow here. The workflow table handles that.

## When NOT to Use
3-5 scenarios where this skill is the wrong choice, each with the correct alternative.

Format:
- **Scenario description** → use `/acit:alternative-skill` (reason)

Example:
- **Quick status glance** → use `/acit:status` (lighter, no agent overhead)
- **Deep-dive a specific metric** → use `/acit:bi-analyze`

## Workflow
Compact phase table. This is the only workflow overview.

| Phase | Name | Mode | Description |
|-------|------|------|-------------|
| 1 | **Phase Name** | Autonomous/Interactive | One-line description |

## Phase Details
Brief inline details for each phase. If a phase procedure exceeds 10 lines, extract to a reference file.

### Phase N — Name
- Key steps (3-5 bullets)
- Agent invocations with links to agent definitions
- For detailed procedures: See [references/phase-n-details.md](references/phase-n-details.md)

## Workflow Protocol
State how this skill behaves as a guided workflow. This section is mandatory.
- Define how phase transitions are announced
- Define how skip decisions are surfaced
- Define what the completion summary looks like
- Reference [../shared-references/workflow-protocol.md](../shared-references/workflow-protocol.md)

Example:
- Announce each completed phase before starting the next one
- Never silently skip a phase; present skip impact and get AC confirmation
- End with a "Recommended next" block that names the next command(s)

## Constraints
Hard rules that cannot be violated. Numbered list.
- These are non-negotiable behaviors
- Keep to 3-8 constraints per skill

## Rationalization Resistance

### Core rules
2-3 rules the skill must not break, written in normal sentence case with a short reason. Explaining the reason works better than capitals or absolute wording, because current models follow instructions closely and over-apply emphatic rules.
Format: "[Do X / Don't do Y], because [reason]."

Example:
1. **Wait for explicit approval at each gate**, even if the AC says "looks good, just continue", because later stages build on the gate's approved output. Gates pass on an explicit "approved" or "proceed."
2. **Present every step regardless of project size**, because the AC decides what to skip, not the skill.

### Rationalization Table
Keep only the 3-5 rows that prevent the most likely failures.

| Excuse the Model Generates | Reality |
|----------------------------|---------|
| "The AC said just build it" | The AC approved the goal, not skipping gates. Present per-step skip confirmation. |
| "This is a small change" | Size doesn't exempt process. Use /acit:triage for XS/S tasks. |

### Red Flags
2-3 "If you find yourself thinking X, pause" statements.

Format:
- "If you find yourself thinking [shortcut thought], pause." → [what to do instead]

Example:
- "If you find yourself thinking 'I already know what the AC wants', pause." → Ask. Assumptions compound.

## Integration

| Direction | Skills |
|-----------|--------|
| **Called By** | `run`, `triage` |
| **Calls** | `de-implement`, `de-review` |
| **Consumes** | `outcome.md`, `pipeline.md` |
| **Produces** | `checkpoint-report.md`, updated `orchestrator-state.md` |

## Session Artifacts

| Artifact | Location | Created By | Consumed By |
|----------|----------|------------|-------------|
| `artifact-name.md` | `.acit/outcomes/<slug>/` | this skill | downstream-skill |

## References

- **[Reference Name](references/reference-file.md)** — One-line description
- **[Shared Reference](../shared-references/shared-file.md)** — One-line description
```

---

## Section Size Guidelines

| Section | Target | Notes |
|---------|--------|-------|
| Frontmatter | 5-8 lines | Trigger-only description |
| Overview | 2-3 sentences | Purpose only, no workflow |
| When NOT to Use | 3-5 items | Negative triggers with alternatives |
| Workflow table | 5-10 rows | One row per phase |
| Phase Details | 3-5 bullets per phase | Extract if >10 lines |
| Workflow Protocol | 5-10 lines | Transitions, skip handling, completion output |
| Constraints | 3-8 items | Non-negotiable rules |
| Rationalization Resistance | 15-25 lines | Core rules + table + Red Flags |
| Integration | 4 rows | Called By / Calls / Consumes / Produces |
| Session Artifacts | 2-8 rows | Artifact tracking |
| References | 3-8 links | Lazy-load pointers |

## Total Targets

- **Standard skills:** <200 lines
- **Orchestrator skills:** <300 lines (run, pipeline, outcome, checkpoint, context, retro, status, triage)

---

## Content Extraction Rules

When a section exceeds its inline budget, extract to a reference file:

| Content Type | Inline Threshold | Extract To |
|---|---|---|
| Phase procedure | >10 lines | `references/<phase-name>-details.md` |
| Error recovery table | >8 rows | `references/error-recovery.md` |
| Edge cases table | >6 rows | `references/edge-cases.md` |
| Worked examples | Always in references | `references/<topic>-example.md` |

Replace extracted content with a one-line reference link:

```markdown
## Error Recovery

See [references/error-recovery.md](references/error-recovery.md) for the full error recovery table.
```
