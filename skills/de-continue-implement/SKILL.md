---
name: de-continue-implement
description: >
  Use when the user wants to resume an interrupted implementation session, needs to
  pick up where they left off on a feature, or when a de-implement session was
  interrupted. Also use when the user says "continue coding", "where was I",
  "resume implementation", or "pick up where I left off".
  Triggers on /acit:de-continue-implement [name].
disable-model-invocation: true
argument-hint: "[name]"
license: MIT
compatibility: Claude Code, Codex CLI, Antigravity CLI. Optional tools are used when installed.
metadata:
  acit-domain: de
  acit-tier: balanced
  acit-side-effects: none
effort: medium
---

# de-continue-implement — Resume Implementation

## Overview

Resumes an implementation that was interrupted during a `de-implement` session.

```
/acit:de-continue-implement [name]
```

If `[name]` is omitted and only one session has `status: "implementing"`, it resumes automatically. If multiple sessions are in-progress, it asks the user to choose.

## When NOT to Use

- **Starting a new implementation** → use `/acit:de-implement` (continue is for resuming, not starting)
- **Starting a new project** → use `/acit:run` (continue-implement is feature-level, not project-level)
- **No interrupted session exists** → nothing to resume; use `/acit:de-implement` to start fresh
- **Bug fix** → use `/acit:de-debug` (continue-implement is for feature implementation)

## Workflow Summary

| Step | Action | Details |
|------|--------|---------|
| 1 | **Find session** | Locate the in-progress session (by name or most recent) |
| 2 | **Load state** | Read metadata.json, requirements.md, supporting files |
| 3 | **Verify code** | Scan codebase to confirm what's actually implemented vs. claimed |
| 4 | **Determine remaining** | Compare requirements with actual state, identify gaps and issues |
| 5 | **Present status** | Show completed/in-progress/not-started breakdown to user |
| 6 | **Confirm & resume** | Get user approval, then resume with original skill or manual plan |
| 7 | **Track & complete** | Update progress, report completion or save state if interrupted again |

## Session Discovery

Same logic as `de-implement` — matches `<name>` against slug, full session ID, or topic in `metadata.json`. Additionally filters for `status: "implementing"`.

Without a name, scans all sessions and auto-selects if only one is in-progress.

## State Reconstruction

The skill reads `STATE.md` (primary resume file), `20-task-plan.md` (task-level source of truth), `metadata.json`, and supporting session files to reconstruct the full picture. It does **not trust metadata alone** — it verifies claimed progress against actual code. For detailed state loading sources and conflict detection, read [references/workflow.md](references/workflow.md) Step 2.

## Status Presentation

Before resuming, shows the user a clear breakdown:

```
Continuing: <topic> (<session_id>)
Skill: <skill-name> (or "manual implementation")

Completed:
- FR-1: <title> — verified in code
- FR-2: <title> — verified in code

In Progress:
- FR-3: <title> — partially implemented

Not Started:
- NFR-1: <title>

Issues:
- <any problems found>

Next step: <what will be done first>
```

## Resumption Strategy

- If the original implementation used a skill → resumes with that same skill
- If no skill was used → resumes with manual implementation plan
- User can request switching approaches (skill ↔ manual) at the confirmation step

## Constraints

- Tracks all progress in session `metadata.json`
- Verifies actual code state before resuming — doesn't blindly trust saved progress
- No limit on how many times implementation can be resumed
- On completion, sets `metadata.json` status to `"done"`
## Rationalization Resistance

### Iron Laws

1. **NEVER trust claimed progress without verifying actual code state.** Code is truth; metadata can be stale.
2. **NEVER resume without presenting the status summary to the AC.** The AC confirms the resume point.

### Rationalization Table

| Excuse the Model Generates | Reality |
|---|---|
| "metadata.json says task 5 is done" | Verify task 5's code actually exists and passes tests. |
| "I remember where we left off" | Read STATE.md and metadata.json. Session memory is unreliable. |
| "Let's just start over, it's faster" | Present the resume option. The AC decides. |

### Red Flags

- "If you find yourself resuming from metadata without checking actual code state, STOP." → Verify code matches claimed progress.
- "If you find yourself skipping the status presentation, STOP." → Always show the AC where things stand.

## Integration

| Direction | Skills |
|-----------|--------|
| **Called By** | User directly |
| **Calls** | `de-implement` (resume) |
| **Consumes** | `.acit/requirements/<session-id>/metadata.json`, `STATE.md` |
| **Produces** | Resumed implementation (same outputs as de-implement) |

## Error Recovery

| Situation | Detection | Response | Escalation |
|-----------|-----------|----------|------------|
| STATE.md missing or corrupted | File not found or unreadable | Reconstruct from metadata.json + codebase scan | If reconstruction impossible, ask user to confirm current position |
| Claimed progress doesn't match code | Verification shows task marked "done" but code missing | Mark task as "needs re-implementation"; adjust remaining plan | Present discrepancy to user before proceeding |
| Code changed externally since last session | git log shows commits not from this session | Present changes; ask user if they should be incorporated or reverted | If changes conflict with plan, pause for user decision |
| Original skill no longer exists | metadata.json references deleted skill | Fall back to manual implementation pipeline | Inform user of the switch |
| Multiple sessions in-progress | More than one session with status "implementing" | List all; ask user to choose | N/A |
## Edge Cases

| Scenario | Handling |
|----------|----------|
| Session was interrupted at discussion phase | Resume discussion; no code verification needed |
| All tasks show "done" but status is still "implementing" | Run final verification pass; if all pass, mark as "done" |
| User wants to switch from skill to manual (or vice versa) | Allowed at confirmation step; note the approach change in STATE.md |
| Session is very old (weeks/months since last activity) | Warn user: "Last activity was [date]. Codebase may have changed significantly." Run thorough code verification |
## Session Artifacts

| Artifact | Location | Created By | Consumed By |
|----------|----------|------------|-------------|
| Updated `STATE.md` | `.acit/requirements/<session>/` | This skill | Future resume sessions |
| Updated `metadata.json` | `.acit/requirements/<session>/` | This skill | de-implement, status |
| Updated `20-task-plan.md` | `.acit/requirements/<session>/` | This skill | de-review |

## References

- **[Workflow](references/workflow.md)** — Detailed step-by-step execution guide
- See also: **[de-implement](../de-implement/SKILL.md)** — the initial implementation skill
