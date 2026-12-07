---
name: pm-scope
description: >
  Use when the user needs project scoping, effort estimation, work breakdown, or
  change request impact analysis. Also use when the user says "how long will this
  take", "estimate this project", or "what's the impact of this change".
  Triggers on /acit:pm-scope <project-or-change-request>.
argument-hint: "<project-or-change-request>"
license: MIT
compatibility: Claude Code, Codex CLI, Antigravity CLI. Optional tools are used when installed.
metadata:
  acit-domain: pm
  acit-tier: balanced
  acit-side-effects: none
effort: medium
---

# pm-scope — Project Scoping & Estimation

## Overview

Produces scoped project definitions with work breakdown structures, three-point effort estimates, and risk-adjusted timelines. Also evaluates change requests against existing scope to quantify cost/time impact. Estimates are always ranges, never single numbers.

## When NOT to Use

- **Feature specification** → use `/acit:pm-spec` (scope is approved, need detailed spec)
- **Problem framing** → use `/acit:pm-discovery` (too early for estimation)
- **Quick T-shirt sizing** → use `/acit:triage` (XS/S tasks don't need formal scoping)
- **Sprint planning** → use `/acit:pm-manage` (scope exists, need sprint organization)
- **Architecture decisions** → use `/acit:de-architecture` (technical design, not scope)

## Workflow

| Phase | Name | Mode | Description |
|-------|------|------|-------------|
| 1 | **Load Context** | Autonomous | Read outcome, initiative brief, architecture docs |
| 2 | **Scope Definition** | Interactive | Define deliverables, boundaries, assumptions, exclusions |
| 3 | **Estimation** | Autonomous | Agent: `estimation-analyst` decomposes into WBS with three-point estimates |
| 4 | **Risk Assessment** | Autonomous | Identify estimation risks, confidence gaps, padding recommendations |
| 5 | **Change Request Eval** | Interactive | If scope change: evaluate impact on timeline, cost, dependencies |
| 6 | **Scope Document** | Interactive | AC reviews and approves scope with estimates |

## Phase Details

### Phase 1 — Load Context

1. Read outcome definition from `.acit/outcomes/<slug>/outcome.md`
2. Read initiative brief from `pm-discovery` if available
3. Read architecture docs and ADRs if available
4. Read existing scope documents if this is a change request
5. Identify knowledge gaps that need AC input before scoping

### Phase 2 — Scope Definition

Present to AC for interactive definition:

1. **Deliverables** — what will be produced (list each concrete output)
2. **Boundaries** — what is in scope vs explicitly out of scope
3. **Assumptions** — what we assume to be true (each must be validated)
4. **Exclusions** — what is deliberately excluded and why
5. **Dependencies** — what must exist before this work can begin
6. **Constraints** — fixed deadlines, budget limits, resource limitations

Lock scope definition with AC approval before proceeding to estimation.

### Phase 3 — Estimation

**Agent:** [estimation-analyst](../../agents/estimation-analyst.md)

Prepare context document per [../shared-references/context-protocol.md](../shared-references/context-protocol.md) including:
- Approved scope definition from Phase 2
- Architecture context (tech stack, existing codebase)
- Historical velocity data if available

The agent produces: WBS, three-point estimates (optimistic/expected/pessimistic), confidence levels, risk flags.

### Phase 4 — Risk Assessment

Review estimation output and assess:

1. Items with LOW confidence — what would increase confidence?
2. Items with pessimistic/optimistic ratio > 3x — flag as high uncertainty
3. Critical path identification — which items block everything?
4. Dependency risks — external dependencies, API integrations, third-party approvals
5. Padding recommendation — suggest contingency buffer (typically 15-30% of expected estimate)

### Phase 5 — Change Request Evaluation (Conditional)

Only if this is a scope change against an existing scope document:

1. Load existing approved scope and estimates
2. Identify what changed: new deliverables, modified requirements, removed items
3. Calculate delta: additional effort, timeline shift, resource impact
4. Assess ripple effects: what downstream work is affected
5. Present options: absorb into existing timeline, extend timeline, reduce other scope

### Phase 6 — Scope Document

Present complete scope document to AC for review:

- Deliverables with WBS and estimates
- Assumptions log (each must be validated)
- Risk register with mitigations
- Total range: optimistic / expected / pessimistic
- Critical path with total duration
- Change impact summary (if applicable)

Keep the scope document as long as the reader needs to act on it and no longer: leave out filler sections and don't repeat summaries across sections.

## Workflow Protocol

- Announce each completed phase before starting the next one
- Never silently skip a phase; present skip impact and get AC confirmation
- Phase 5 is conditional — only runs if the input is a change request
- End with scope document and recommended next command(s)
- Reference [../shared-references/workflow-protocol.md](../shared-references/workflow-protocol.md)

## Constraints

1. **Estimates are always ranges** — never produce single-point estimates; always optimistic/expected/pessimistic
2. **AC-gated scope** — scope definition must be approved before estimation begins
3. **Assumptions are explicit** — every assumption that influences an estimate must be stated and flagged for validation
4. **Evidence over intuition** — prefer historical data and analogous estimation over gut feel
5. **No silent padding** — if adding contingency, state the percentage and rationale explicitly

## Rationalization Resistance

### Core rules

1. Give estimates as ranges, even if the AC asks for "just a rough number", because a range communicates uncertainty and protects everyone.
2. Define scope even for "obvious" projects, because undocumented scope is undocumented risk.

### Rationalization Table

| Excuse the Model Generates | Reality |
|---|---|
| "This is a small project, we don't need formal scoping" | Small projects still have scope creep. Use /acit:triage for XS/S tasks. |
| "The AC already knows the scope" | Implicit scope leads to different expectations. Write it down. |
| "We can estimate without architecture context" | Estimates without technical context are guesses, not estimates. |

### Red Flags

- "If you find yourself producing a single-number estimate, stop." → Always provide three-point range.
- "If you find yourself skipping the assumptions log, stop." → Hidden assumptions are hidden risks.

## Integration

| Direction | Skills |
|-----------|--------|
| **Called By** | `run`, `triage`, `pm-manage` |
| **Calls** | — |
| **Consumes** | `pm-discovery` initiative brief, `de-architecture` ADRs, `.acit/outcomes/<slug>/outcome.md` |
| **Produces** | Scope document with WBS, estimates, risk register |

## Session Artifacts

| Artifact | Location | Created By | Consumed By |
|----------|----------|------------|-------------|
| Scope document | `.acit/outcomes/<slug>/scope.md` | Phase 6 | `pm-spec`, `pm-manage`, `pipeline` |
| WBS with estimates | Embedded in scope document | Phase 3 | `pm-manage`, `fn-billing` |
| Risk register | Embedded in scope document | Phase 4 | `pipeline`, `checkpoint` |
| Assumptions log | Embedded in scope document | Phase 2 | AC (for validation) |

## References

- **[Estimation Analyst Agent](../../agents/estimation-analyst.md)** — WBS decomposition and three-point estimation
- **[Workflow Protocol](../shared-references/workflow-protocol.md)** — Phase transition contracts and completion format
- **[Context Protocol](../shared-references/context-protocol.md)** — Agent context document structure
- **[Escalation Protocol](../shared-references/escalation-protocol.md)** — When to escalate to AC
