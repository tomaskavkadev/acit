# Continue Implementation Workflow

## Table of Contents

1. [Step 1: Determine Which Session to Continue](#step-1-determine-which-session-to-continue)
2. [Step 2: Load State](#step-2-load-state)
3. [Step 3: Analyze Current Codebase State](#step-3-analyze-current-codebase-state)
4. [Step 4: Determine Remaining Work](#step-4-determine-remaining-work)
5. [Step 5: Present Status](#step-5-present-status)
6. [Step 6: Confirm and Resume](#step-6-confirm-and-resume)
7. [Step 7: Track and Complete](#step-7-track-and-complete)

---

## Step 1: Determine Which Session to Continue

### With name: `/continue-implement <name>`

Use the same session discovery logic as `de-implement`:

1. Scan `.acit/requirements/` for session directories
2. Match `<name>` against:
   - The slug portion of the session ID (e.g., `auth-system` matches `20260303-141500-auth-system`)
   - The full session ID
   - The `topic` field in `metadata.json`
3. Verify the matched session has `status: "implementing"` in `metadata.json`
4. If status is not `"implementing"`:
   - If `"completed"` → suggest: "This session hasn't been started yet. Run `/acit:de-implement <name>` instead."
   - If `"done"` → inform: "This implementation is already complete."
   - If `"in_progress"` or `"abandoned"` → inform: "This brainstorm session isn't finished. Run `/brainstorm` to complete it first."

### Without name: `/continue-implement`

1. Scan all session directories under `.acit/requirements/`
2. Read `metadata.json` from each, filtering for `status: "implementing"`
3. If **one session found** → use it automatically
4. If **multiple sessions found**:
   - Sort by `implementation_started_at` (most recent first)
   - Present the list and ask the user to choose:
     ```
     Multiple implementations in progress:

     1. auth-system (started 2026-03-01) — "User authentication"
     2. api-cache (started 2026-02-28) — "API response caching"

     Which one should I continue?
     ```
5. If **no sessions found**:
   - Inform: "No implementations in progress. Run `/acit:de-implement <name>` to start one."
   - List available sessions with `status: "completed"` (ready to implement)

---

## Step 2: Load State

Read all session files to reconstruct where implementation left off:

### From `STATE.md` (fastest context recovery)

If `STATE.md` exists, read it **first** — it provides the quickest orientation:

- **Position**: Which phase (Discussion / Research / Decomposition / Execution / Verification) and current task
- **Decisions Locked**: Implementation decisions already made — do not re-ask
- **Blockers**: Any known issues to address
- **Notes**: Context and observations from previous sessions

### From `20-task-plan.md` (complete task overview)

If the task plan file exists, this is the **primary source** for task-level progress:

- Read the complete task overview with per-task statuses (`pending`, `in-progress`, `done`, `skipped`)
- Identify the current layer and which tasks are complete/remaining
- Use the dependency graph to understand what's unblocked
- Check the summary counts (Done: X/Y)

### From `metadata.json`

Extract implementation state:

```json
{
  "status": "implementing",
  "implementation_started_at": "...",
  "implementing_with_skill": "<skill-name or null>",
  "implementation_plan": {
    "total_tasks": 33,
    "layers": 9,
    "task_plan_file": "20-task-plan.md"
  },
  "implementation_progress": {
    "tasks_completed": ["T1", "T2", "T3"],
    "tasks_in_progress": ["T4"],
    "tasks_remaining": ["T5", "T6", "T7"],
    "current_layer": 2,
    "notes": ["Paused mid-implementation during Layer 2"]
  }
}
```

### From `07-requirements.md`

- Re-read the full spec to refresh context
- Extract the **Implementation Strategy** section — note which skill was recommended
- Check all requirement IDs (FR-N, NFR-N) for cross-reference with progress
- Review Implementation Checklist and Acceptance Criteria for completion status

### From supporting files

- `04-analysis.md` — re-familiarize with codebase architecture and relevant symbols
- `06-expert-answers.md` — recall design decisions

---

## Step 3: Analyze Current Codebase State

Use available tools to examine what has actually been implemented (READ-ONLY scan):

### Verify completed work

For each requirement marked as completed in `metadata.json`:
- Use Serena's `find_symbol` or `search_for_pattern` to verify the code exists
- Use `get_symbols_overview` on modified files to confirm structure
- Check for incomplete or placeholder code (TODO comments, stub functions)

### Identify the stopping point

- Look for partial implementations: files that were being worked on
- Check for TODO/FIXME/HACK comments that indicate incomplete work
- Review git status for uncommitted changes or staged files
- Compare actual code state with what `metadata.json` claims is complete

### Detect drift or issues

- Check if other code changes have happened since the implementation paused
- Look for merge conflicts or incompatible changes
- Verify that already-implemented requirements still work (no regressions)

---

## Step 4: Determine Remaining Work

Compare requirements with actual implementation:

1. **Confirmed complete** — requirements where code exists and works
2. **Partially done** — requirements where implementation started but isn't finished
3. **Not started** — requirements with no corresponding code yet
4. **Issues found** — problems in existing implementation that need fixing first

Also check:
- Are there any new **Open Questions** that emerged during the first implementation pass?
- Did the previous notes mention any blockers or concerns?
- Has the codebase changed in ways that affect the remaining requirements?

---

## Step 5: Present Status

Show the user a clear summary. If a task plan (`20-task-plan.md`) exists, present **task-level** progress:

```
Continuing: <topic> (<session_id>)
Skill: <skill-name> (or "manual implementation")
Progress: 8/33 tasks done (Layer 2 of 9)

Layer 0: Foundation — COMPLETE (2/2)
  T1: Set up monorepo scaffold — done
  T2: Port Zod schemas & types — done

Layer 1: Core Interfaces — COMPLETE (6/6)
  T3: Implement typed EventEmitter — done
  T4: Implement StepExecutorRegistry — done
  T5: Implement YAML parser — done
  T6: Implement variable substitution — done
  T7: Implement condition evaluation — done
  T8: Storage adapter + InMemory — done

Layer 2: Engine Logic — IN PROGRESS (0/6)
  T9:  Implement scheduler — pending (unblocked)
  T10: Implement retry manager — pending (unblocked)
  T11: Implement recovery policy — pending (unblocked)
  T12: Implement checkpoint manager — pending (unblocked)
  T13: FileStorageAdapter — pending (unblocked)
  T14: SupabaseStorageAdapter — pending (unblocked)

Layers 3-8: 19 tasks remaining (blocked by Layer 2)

Issues:
- <any problems found>

Next: Start Layer 2 (6 tasks, all parallelizable)
```

If no task plan exists (older session or skill-based), fall back to requirement-level presentation:

```
Completed:
- FR-1: <title> — verified in code

In Progress:
- FR-3: <title> — partially implemented

Not Started:
- NFR-1: <title>
```

---

## Step 6: Confirm and Resume

Ask: "Should I continue with [next step], or would you like to adjust the plan?"

### Skill-based Resumption

If `implementing_with_skill` is set in `metadata.json` and the skill exists:

1. Announce: "Resuming with `<skill-name>` skill (as used in the initial implementation)"
2. Use the Skill tool with the recommended skill name
3. Pass context: full `07-requirements.md` + progress state + what remains
4. The skill continues from where it left off
5. Skip to Step 7

### Manual Resumption

If no skill was used or the skill is unavailable:

1. **If `20-task-plan.md` exists** (task-based implementation):
   - Read the task plan to identify remaining tasks
   - Recreate `TaskCreate` entries for all **non-done** tasks (pending, in-progress)
   - Set up `addBlockedBy` dependencies between recreated tasks
   - Resume executing tasks in layer order, following the same rules as `de-implement` Step 6b
2. **If no task plan exists** (older session):
   - Create an updated implementation plan covering only remaining work
   - Optionally create a task decomposition now (following `de-implement` Step 6a)
3. Prioritize:
   - Fix any issues found in existing implementation first
   - Complete partially-done tasks/requirements next
   - Then tackle pending tasks in layer order (or requirements in priority order: Must → Should → Could)
4. Follow the same systematic approach as `de-implement` Step 6

### Switching Approaches

If the user wants to switch from manual to skill-based (or vice versa):

1. Inform the user of the change
2. Update `metadata.json` with the new `implementing_with_skill` value
3. Proceed with the chosen approach
4. Note the switch in progress notes

---

## Step 7: Track and Complete

### During implementation

- Update `metadata.json` `implementation_progress` as requirements are completed
- Note which skill was used (if applicable)

### On completion

1. Summarize what was completed in this continuation session (not the full implementation)
2. Show acceptance criteria status
3. Update `metadata.json`:
   ```json
   {
     "status": "done",
     "implementation_completed_at": "<ISO 8601 timestamp>"
   }
   ```
### On interruption (again)

If interrupted a second time:
- Save state as before (same as `de-implement` interruption handling)
- Update progress in `metadata.json`
- The user can run `/continue-implement` again to resume
- There is no limit on how many times implementation can be resumed

## Best Practices

- **Use the same skill that was used originally** — maintain consistency unless the user explicitly asks to switch
- Always verify current state before continuing — don't trust metadata alone, check actual code
- Don't assume previous implementation was complete or correct
- Check for code quality issues in existing implementation — fix before adding more
- Maintain consistency with existing code patterns
- Update `metadata.json` progress notes with any new insights
- If previous implementation has issues, fix them before continuing new work
- If the codebase has drifted significantly, inform the user and re-plan if needed
