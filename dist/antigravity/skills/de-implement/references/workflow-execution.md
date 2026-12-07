# Implementation Workflow -- Execution Phase

Steps 9-12: Execute tasks, verify with UAT, track progress, and report completion.

---

## Step 9: Task Execution

Execute tasks **in dependency layer order**. Within each layer, tasks can be executed in parallel (using agent teams for parallelism) or sequentially.

### 9a. Context Rot Prevention

To maintain high code quality throughout long implementations, **each task should execute in a fresh context** when practical:

1. **For parallel tasks within a layer** -- spawn each task as a separate Agent with only task-relevant information
2. **For sequential tasks** -- if the main context is getting large (many tasks completed), consider spawning an Agent for the next task
3. **Context budget rule of thumb**: If you've completed 10+ tasks in the main context, spawn the next tasks in fresh agents

### 9a-bis. Foundation Verification Gate

Before spawning Layer 1+ agents, verify that Layer 0 (foundation) is stable:

1. Layer 0 tasks are complete and committed
2. Layer 0 builds and passes its own tests
3. Downstream tasks can import/use Layer 0 outputs (quick smoke check)

**Rule:** No agent begins Layer 1 work until the orchestrator confirms the foundation is stable.
This prevents parallel agents from building on wrong config, incomplete schema, or misconfigured globals.

### 9b. Execution Rules

0. **Pre-execution audit (refactoring/migration tasks only)**: Before the first task, audit the
   existing system to identify: (a) elements that convert cleanly, (b) elements needing special
   handling, (c) elements that cannot be converted and need an alternative approach. Present this
   audit to the AC before proceeding. No silent dropping — each unconvertible element gets an
   explicit plan (keep, alternative approach, or AC-approved removal).
1. **Never start a task before its dependencies are complete** -- check `blockedBy` is empty before starting
2. **Within a layer, prefer parallel execution** -- use the Agent tool to run independent tasks concurrently
3. **Each task follows this mini-workflow:**
   - `TaskUpdate` -> set status to `in_progress` before starting work
   - Update `20-task-plan.md` -> change task status to `in-progress`
   - Create/modify the target files
   - Write or update tests for every behaviour the task adds or changes. Tests are part of the task's deliverable, not a follow-up; leave them out only when the AC opted out of tests for this work, and record that in `20-task-plan.md`
   - **Asset existence check** (if task writes CSS/HTML with external references) — verify every file path referenced in `@font-face src`, `<img src>`, `<link href>`, `background-image: url()`, `<script src>` exists on disk. Use `ls` or `stat` on each path. If any file is missing, treat it as a blocking defect: download/create the missing file or remove the reference before moving on to verification.
   - **Verify** the task's acceptance criteria using the 6-step evidence gate (see 9e)
   - If verification fails -> invoke `de-debug` for systematic investigation (see 9f)
   - **Review** the task's code using `de-review` (spec compliance + code quality) (see 9g)
   - If review has issues -> fix and re-review until both stages pass
   - **Atomic git commit** for the task (see 9c)
   - `TaskUpdate` -> set status to `completed` when done
   - Update `20-task-plan.md` -> change task status to `done`, update summary counts
   - Update `STATE.md` -> current position
   - Call `TaskList` to see what's unblocked next
4. **After completing each layer**, run layer verification (Step 9d)
5. **Track task status** in both `TaskUpdate` (live progress) and `20-task-plan.md` (persistent resume state)

### 9c. Atomic Git Commits

Each completed task gets its own commit. This enables `git bisect` for finding regressions and surgical reverts of individual tasks.

**Commit format:**
```
<type>(<task-id>): <task title>

Implements: <FR/NFR IDs>
Files: <key files changed>
```

**Rules:**
- Commit immediately after task verification passes -- don't batch multiple tasks
- Stage only files belonging to this task -- don't accidentally include other work
- If a task modifies tests, include them in the same commit
- Use conventional commit types: `feat`, `refactor`, `test`, `docs`, `chore`

### 9d. Layer Integration Verification

After completing each layer:

1. Verify all tasks in the layer produced their expected artifacts
2. Run tests for the completed layer
3. Check that interfaces match what the next layer expects
4. Fix any integration issues before proceeding
5. Update `STATE.md` with the completed layer
6. **Batch gate**: Do not start the next layer until the current layer's integration verification
   passes. If a layer has many parallel tasks, split into ordered batches (core/shared first,
   dependent second) with verification between batches. Batch ordering is set during task
   decomposition (Step 8) and recorded in the task plan.

### 9e. Verification Evidence Gate

Every verification claim during task execution must follow the **6-step evidence gate**. Never say "should pass" or "looks correct" without evidence.

1. **Identify** -- what command will provide evidence? (test runner, type checker, linter)
2. **Run** -- execute the command fresh (not from memory or cache)
3. **Read** -- read the full output, including exit codes
4. **Verify** -- confirm the output supports the claim
5. **Claim** -- only then state the result
6. **Blind spots — act on them, not just flag them.** State what this verification does not cover and run the appropriate supplementary verification:
   - **Visual rendering (UI tasks):** Run browser verification with `agent-browser`. Open the page, take screenshots on desktop and mobile, confirm the visual output matches intent. Writing "Automated verification covers build success. NOT covered: visual rendering" and then skipping the browser check counts as skipping verification.
   - **Asset references (fonts, images, icons):** Verify every referenced file exists. Run a file existence check for every URL in `@font-face`, `<img src>`, `<link href>`, `background-image: url()`, etc. Missing files are blocking defects, not "recommended for manual verification."
   - **Data accuracy:** Read back written data files and confirm values match the source.
   - **Performance under load:** Flag as "NOT covered" with explicit AC acknowledgment.

   The old behavior of "flag them" without requiring action led to systematic failures where font files were referenced but never downloaded, colors were invented instead of extracted, and logos were recreated as text. Flagging without action is now considered equivalent to skipping verification.

Apply this gate for:
- Task acceptance criteria verification
- Layer integration verification (Step 9d)
- UAT deliverable verification (Step 10)

### Browser Verification (required for web UI tasks)

When a task produces user-facing web UI (detected by: task creates/modifies HTML, JSX, TSX, Vue, Svelte, Astro, CSS, or SCSS files), browser-based verification using `agent-browser` is required, not supplementary:

1. Start the dev server (or confirm it is running)
2. Open the affected page(s) in `agent-browser`
3. Take screenshots on desktop (1440px) and mobile (375px) viewports
4. Verify:
   - Page renders without errors
   - Layout matches the design spec or wireframe
   - All assets load (fonts, images, icons — no 404s, no fallback fonts)
   - Colors match design system tokens (spot-check with computed style evaluation if needed)
5. Record screenshot evidence as part of the task's verification output

**Skip conditions (all must be true to skip):**
- The task modifies zero UI files (pure backend, pure config, pure data)
- AND no dev server exists for this project

The previous "skip if no dev server is configured" loophole is closed: if the project has a dev server (detected by `package.json` scripts containing `dev`, `start`, `serve`, or a `Makefile`/`docker-compose` with equivalent), browser verification is required. If the dev server cannot start, that is a blocking defect to fix, not a reason to skip verification.

The AC can still say "skip browser checks" but this will be logged as a MEDIUM risk skip per the workflow-checklist skip protocol.

### 9f. Debug Integration

If a task's verification fails (the evidence gate shows failures):

1. **Do not guess-fix** -- invoke the `de-debug` skill for systematic investigation
2. The debug process follows its 4-phase workflow (root cause -> pattern analysis -> hypothesis -> fix)
3. The task remains `in_progress` during debugging
4. Update `STATE.md`: "Debugging T<N>: <failure description>"
5. After the fix is verified, return to the task mini-workflow at the verification step
6. If debugging creates a new task (e.g., an upstream fix needed), add it to `20-task-plan.md` and `TaskCreate`
7. The **3-attempt rule** applies: after 3 failed fix attempts, stop and reassess

### 9g. Review Integration

After verification passes, run `de-review` on the task's code:

1. **Stage 1 (Spec Compliance)** -- does the code match the task's description and acceptance criteria in `20-task-plan.md`?
2. **Stage 2 (Code Quality)** -- is the code well-written, safe, and consistent with project conventions?
3. Both stages must **PASS** before proceeding to the atomic git commit
4. If issues are found: fix, re-verify, re-review until both pass
5. Only then proceed to the atomic git commit (Step 9c)

### 9h. Live Progress Tracking (TaskCreate/TaskUpdate)

| When | Action |
|------|--------|
| After task plan approval | `TaskCreate` all tasks + set up `blockedBy` dependencies |
| Starting a task | `TaskUpdate` -> `status: "in_progress"` |
| Task completed | `TaskUpdate` -> `status: "completed"` |
| After completing a task | `TaskList` -> find next unblocked tasks |
| Task blocked by issue | Create a new task for the blocker, link with `addBlockedBy` |
| Task no longer needed | `TaskUpdate` -> `status: "deleted"` |

### 9i. Persistent State

Update these files as tasks progress:

| File | When to update | What to update |
|------|---------------|----------------|
| `20-task-plan.md` | After each task | Status cell, summary counts |
| `STATE.md` | After each task/layer | Position, new decisions, blockers |
| `metadata.json` | After each layer | `implementation_progress` block |

---

## Step 10: Verify / UAT Phase

After all layers are complete (or after each major milestone), run a **structured user acceptance testing** phase.

### 10a. Extract Testable Deliverables

From the requirements and task plan, compile a checklist of concrete, verifiable deliverables organized by Functional Requirements, Non-Functional Requirements, and Acceptance Criteria.

### 10b. Walk Through with User

Present each deliverable to the user, run the test or demo, and ask for confirmation.

### 10c. Handle Failures

For each failed verification:

1. **Diagnose** -- investigate the root cause (spawn a diagnostic agent if needed)
2. **Create fix task** -- add a new task to `20-task-plan.md` and `TaskCreate`
3. **Fix and re-verify** -- implement the fix, commit, and re-run the verification
4. **Record** -- note the issue and fix in `STATE.md`

### 10d. Save UAT Results

Save results to `24-uat-results.md` with sections: Passed, Failed (with fix references), and Deferred items.

---

## Step 11: Track Progress

After each significant implementation step:

1. Update `metadata.json` -- track `implementation_progress` (tasks_completed, current_layer, requirements_completed/remaining, notes)
2. Update `STATE.md` with current position and any new decisions
3. Note which skill was used (if applicable)
4. Note any deviations from the original requirements

---

## Step 12: Report Completion

When all requirements are implemented and UAT passes:

1. Summarize what was implemented (completed FRs, NFRs, skill used)
2. Show acceptance criteria status (met, partially met, deferred)
3. Highlight any deviations (modified requirements, resolved questions, new technical debt, discussion decisions)
4. Update `metadata.json`: set `status` to `"done"`, set `implementation_completed_at`
5. Update `STATE.md`: set current phase to `COMPLETE`

---

## Handling Interruptions

If implementation is interrupted (user stops, error, context limit):

1. **Atomic commit** -- ensure the current task's work is committed (even if incomplete, commit with `wip(T<N>): <title>`)
2. **Update `STATE.md`** -- record exact position, any in-flight decisions, blockers
3. **Update `20-task-plan.md`** -- ensure task statuses are current
4. **Update `metadata.json`** with task-level progress
5. Note which skill was being used (if applicable)

To resume: user runs `/continue-implement <name>`. The skill reads `STATE.md`, `20-task-plan.md`, and `metadata.json` to reconstruct the full picture and resumes from the next incomplete task.

---

## Session Files Summary

All files created during implementation, in order of creation:

| File | Created at | Purpose |
|------|-----------|---------|
| `STATE.md` | Step 4 | Cross-session continuity: decisions, blockers, position |
| `21-codebase-context.md` | Step 2 (if brownfield) | Existing patterns, conventions, integration points |
| `22-discussion.md` | Step 6 | Implementation decisions and gray area resolutions |
| `23-research.md` | Step 7 | Parallel research findings |
| `20-task-plan.md` | Step 8 | Single source of truth for all tasks with live status |
| `24-uat-results.md` | Step 10 | User acceptance testing results |

---

## Worked Example

Task decomposition for an "authentication system" feature, showing 6 atomic tasks with dependency layers, the per-task verify-review-commit cycle, and STATE.md after task 3 completion.

### Task Plan (20-task-plan.md after decomposition)

```markdown
# Task Plan — User Authentication

Session: 20260311-user-auth
Created: 2026-03-11
Status: in-progress

## Summary
- Total tasks: 6
- Completed: 0
- In progress: 0
- Remaining: 6

## Dependency Layers

### Layer 0: Foundation (no dependencies)

| ID | Task | Status | FR | Artifacts | Blocked By |
|----|------|--------|----|-----------|------------|
| T1 | Create User model with Prisma schema and migration | todo | FR-1 | `prisma/schema.prisma`, `prisma/migrations/001_users/` | — |
| T2 | Create auth types and validation schemas | todo | FR-1 | `src/types/auth.ts`, `src/lib/validators/auth.ts` | — |

### Layer 1: Core Auth (depends: Layer 0)

| ID | Task | Status | FR | Artifacts | Blocked By |
|----|------|--------|----|-----------|------------|
| T3 | Implement JWT token service (sign, verify, refresh) | todo | FR-2 | `src/lib/auth/token-service.ts`, `src/lib/auth/__tests__/token-service.test.ts` | T1, T2 |
| T4 | Implement password hashing service (bcrypt) | todo | FR-2 | `src/lib/auth/password-service.ts`, `src/lib/auth/__tests__/password-service.test.ts` | T2 |

### Layer 2: API Endpoints (depends: Layer 1)

| ID | Task | Status | FR | Artifacts | Blocked By |
|----|------|--------|----|-----------|------------|
| T5 | Create login and register API routes with middleware | todo | FR-3, FR-4 | `src/app/api/auth/login/route.ts`, `src/app/api/auth/register/route.ts`, `src/middleware.ts` | T3, T4 |

### Layer 3: UI (depends: Layer 2)

| ID | Task | Status | FR | Artifacts | Blocked By |
|----|------|--------|----|-----------|------------|
| T6 | Create login form component with error handling | todo | FR-5 | `src/components/auth/LoginForm.tsx`, `src/components/auth/__tests__/LoginForm.test.tsx` | T5 |
```

### Per-Task Cycle (Task T3 as example)

**Step 1: Start task**
```
TaskUpdate T3 -> status: in_progress
Update 20-task-plan.md: T3 status = in-progress
Update STATE.md: "Currently working on T3: JWT token service"
```

**Step 2: Implement**
- Create `src/lib/auth/token-service.ts` with `signToken()`, `verifyToken()`, `refreshToken()` functions
- Create `src/lib/auth/__tests__/token-service.test.ts` with tests for each function

**Step 3: Verify (6-step evidence gate)**
```
1. Identify: pnpm vitest run src/lib/auth/__tests__/token-service.test.ts
2. Run: Execute the command
3. Read output:
   ✓ signToken generates valid JWT with correct claims (4ms)
   ✓ verifyToken returns payload for valid token (2ms)
   ✓ verifyToken throws for expired token (1ms)
   ✓ refreshToken generates new token with extended expiry (3ms)
   ✓ signToken rejects missing userId (1ms)
   Test Files  1 passed
   Tests       5 passed
4. Verify: All 5 tests pass, exit code 0
5. Claim: T3 verification PASSED — all acceptance criteria met
```

**Step 4: Review (de-review)**
```
Stage 1 (Spec Compliance):
- FR-2 requires sign, verify, refresh functions: PRESENT
- FR-2 requires token expiry configuration: PRESENT (configurable via env var)
- Verdict: PASS

Stage 2 (Code Quality):
- Finding: token-service.ts uses proper error handling with custom AuthError class: GOOD
- Finding: No secrets hardcoded, JWT_SECRET read from env: GOOD
- Verdict: PASS
```

**Step 5: Atomic commit**
```
git add src/lib/auth/token-service.ts src/lib/auth/__tests__/token-service.test.ts
git commit -m "feat(T3): Implement JWT token service

Implements: FR-2
Files: src/lib/auth/token-service.ts, src/lib/auth/__tests__/token-service.test.ts"
```

**Step 6: Update tracking**
```
TaskUpdate T3 -> status: completed
Update 20-task-plan.md: T3 status = done, summary: Completed 3, Remaining 3
TaskList -> T4 is unblocked (T2 done), T5 still blocked (needs T3+T4)
Update STATE.md
```

### STATE.md After Task 3 Completion

```markdown
# STATE — User Authentication

Session: 20260311-user-auth
Last updated: 2026-03-11T15:45:00Z

## Current Position
- **Phase:** EXECUTION
- **Current layer:** Layer 1 (Core Auth)
- **Last completed task:** T3 (JWT token service)
- **Next task:** T4 (password hashing service) — unblocked, ready to start
- **Blocked tasks:** T5 (needs T3 + T4), T6 (needs T5)

## Progress
- Layer 0: COMPLETE (T1 User model, T2 auth types)
- Layer 1: IN PROGRESS (T3 done, T4 next)
- Layer 2: NOT STARTED
- Layer 3: NOT STARTED

## Tasks Summary
- Total: 6
- Completed: 3 (T1, T2, T3)
- In progress: 0
- Remaining: 3 (T4, T5, T6)

## Layer Verification Results
- Layer 0: VERIFIED 2026-03-11T14:00:00Z
  - Prisma migration runs cleanly
  - Auth types compile without errors
  - T2 types import correctly in T3 implementation

## Decisions
- D1: Used RS256 algorithm for JWT instead of HS256 — rationale: asymmetric signing allows token verification without sharing the private key, better for future microservice architecture (Expert Q3)
- D2: Set default token expiry to 15 minutes with 7-day refresh token — rationale: balances security with UX, matches industry standard for SaaS apps (Expert Q5)

## Blockers
None currently.

## Git Log (this session)
- `feat(T1): Create User model with Prisma schema` — 2026-03-11T13:20:00Z
- `feat(T2): Create auth types and validation schemas` — 2026-03-11T13:55:00Z
- `feat(T3): Implement JWT token service` — 2026-03-11T15:40:00Z
```
