---
name: pm-manage
description: >
  Use when the user needs sprint planning, status reporting, RAID management, or
  milestone tracking. Also use when the user says "plan the sprint", "what's the
  RAID log", or "show milestone progress".
  Triggers on /acit:pm-manage <outcome-or-sprint>.
disable-model-invocation: true
argument-hint: "<outcome-or-sprint>"
license: MIT
compatibility: Claude Code, Codex CLI, Antigravity CLI. Optional tools are used when installed.
metadata:
  acit-domain: pm
  acit-tier: balanced
  acit-side-effects: none
effort: medium
---

# pm-manage — Sprint & Project Management

## Overview

Handles project-level management: sprint planning, RAID log maintenance, status reporting, and milestone tracking. Distinct from `status` (quick dashboard) and `checkpoint` (leadership reports) — this skill does the hands-on project management work.

## When NOT to Use

- **Quick status overview** → use `/acit:status` (lighter, no planning overhead)
- **Leadership progress report** → use `/acit:checkpoint` (aggregated metrics, not sprint-level)
- **Project scoping / estimation** → use `/acit:pm-scope` (scope before manage)
- **Feature specification** → use `/acit:pm-spec` (requirements, not sprint planning)
- **Pipeline design** → use `/acit:pipeline` (cross-domain orchestration, not sprint-level)

## Workflow

| Phase | Name | Mode | Description |
|-------|------|------|-------------|
| 1 | **Load State** | Autonomous | Read tasks.md, orchestrator-state.md, scope document |
| 2 | **Sprint Planning** | Interactive | Select tasks for sprint, set sprint goal, capacity check |
| 3 | **RAID Management** | Autonomous | Update Risks, Actions, Issues, Decisions log |
| 4 | **Status Report** | Autonomous | Generate milestone tracking, burndown, blockers |
| 5 | **Sprint Review** | Interactive | AC reviews sprint outcome, adjusts backlog |

## Phase Details

### Phase 1 — Load State

1. Read `tasks.md` from `.acit/outcomes/<slug>/`
2. Read `orchestrator-state.md` for current stage and progress
3. Read scope document from `pm-scope` if available
4. Read previous sprint reports if they exist
5. Identify completed, in-progress, and blocked tasks

### Phase 2 — Sprint Planning

Present to AC for interactive planning:

1. **Sprint goal** — one sentence describing what this sprint achieves
2. **Task selection** — propose tasks from backlog based on:
   - Priority (critical path items first)
   - Dependencies (unblocked tasks only)
   - Capacity (don't overcommit)
3. **Capacity check** — compare selected task estimates against available capacity
4. **Commitment** — AC approves the sprint backlog

### Phase 3 — RAID Management

Update the RAID log:

| Category | Action |
|----------|--------|
| **Risks** | Identify new risks, update probability/impact, review mitigations |
| **Actions** | Track open action items, assign owners, set due dates |
| **Issues** | Log active issues, track resolution progress |
| **Decisions** | Record decisions made, rationale, who decided, date |

Flag any RAID items that are overdue or escalating.

### Phase 4 — Status Report

Generate project status:

1. **Milestone tracker** — % complete per milestone, on-track / at-risk / behind
2. **Sprint progress** — tasks completed / in-progress / blocked this sprint
3. **Burndown** — work remaining vs plan
4. **Blockers** — active blockers with owner and proposed resolution
5. **Upcoming** — what's planned for next sprint

### Phase 5 — Sprint Review

Present to AC:

1. Sprint goal: achieved / partially achieved / missed
2. Completed work summary
3. Carried-over items with reason
4. Backlog adjustments needed
5. Recommendations for next sprint

## Workflow Protocol

- Announce each completed phase before starting the next one
- Sprint Planning (Phase 2) always requires AC interaction
- If no scope document exists, recommend running `/acit:pm-scope` first
- End with status report and recommended next command(s)
- Reference [../shared-references/workflow-protocol.md](../shared-references/workflow-protocol.md)

## Constraints

1. **AC-gated sprint commitment** — never auto-commit tasks to a sprint without AC approval
2. **Evidence-based status** — progress percentages come from task completion data, not estimates
3. **RAID log is persistent** — append, don't overwrite; every entry gets a date
4. **Capacity honest** — flag overcommitment explicitly; never silently accept impossible sprints
5. **Decisions logged** — every significant decision gets recorded with rationale and date

## Rationalization Resistance

### Iron Laws

1. **NEVER skip sprint planning** even if "we know what needs to be done." Planning surfaces conflicts.
2. **NEVER report status without reading actual task data.** Optimistic status reports hide real problems.

### Rationalization Table

| Excuse the Model Generates | Reality |
|---|---|
| "The team knows the priorities" | Implicit priorities lead to misaligned effort. Make them explicit. |
| "RAID log is overhead" | Undocumented risks and decisions repeat. RAID prevents amnesia. |
| "We don't need sprints for a solo project" | Solo work still benefits from time-boxed commitments and reviews. |

### Red Flags

- "If you find yourself reporting 'on track' without checking task data, STOP." → Read the actual state.
- "If you find yourself skipping RAID updates, STOP." → Risks don't disappear because you don't log them.

## Integration

| Direction | Skills |
|-----------|--------|
| **Called By** | `run`, `checkpoint` |
| **Calls** | `pm-scope` (for re-estimation on scope changes) |
| **Consumes** | `pm-scope` scope document, `tasks.md`, `orchestrator-state.md` |
| **Produces** | Sprint plan, status report, RAID log, milestone tracker |

## Session Artifacts

| Artifact | Location | Created By | Consumed By |
|----------|----------|------------|-------------|
| Sprint plan | `.acit/outcomes/<slug>/sprint-plan.md` | Phase 2 | `run`, `checkpoint` |
| RAID log | `.acit/outcomes/<slug>/raid-log.md` | Phase 3 | `checkpoint`, `retro` |
| Status report | Presented in conversation | Phase 4 | AC, `checkpoint` |
| Sprint review | Presented in conversation | Phase 5 | AC, `retro` |

## References

- **[Workflow Protocol](../shared-references/workflow-protocol.md)** — Phase transition contracts and completion format
- **[Escalation Protocol](../shared-references/escalation-protocol.md)** — When to escalate to AC
