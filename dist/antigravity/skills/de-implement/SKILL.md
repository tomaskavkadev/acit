---
name: de-implement
description: >
  Use when the user wants to implement a feature from brainstormed requirements,
  has a requirement session ready in .acit/requirements/, or needs structured
  implementation with task decomposition and atomic commits. Also use when the user
  says "build this feature", "implement the spec", or "start coding".
  Triggers on /acit:de-implement <name>.
argument-hint: "<name>"
license: MIT
compatibility: Claude Code, Codex CLI, Antigravity CLI. Optional tools are used when installed.
metadata:
  acit-domain: de
  acit-tier: balanced
  acit-side-effects: none
effort: medium
---

# de-implement — Requirement Implementation

## Overview

Implements a feature based on requirements produced by the `de-brainstorm` skill.

```
/acit:de-implement <name>
```

Where `<name>` matches a session slug (e.g., `auth-system`), full session ID (e.g., `20260303-141500-auth-system`), or topic keyword.

## When NOT to Use

- **No requirements exist** → use `/acit:de-brainstorm` first (this skill needs a spec to implement)
- **Quick XS/S fix** → use `/acit:triage` (faster path for small changes)
- **Resuming interrupted work** → use `/acit:de-continue-implement` (dedicated resume workflow)
- **Bug fix, not feature** → use `/acit:de-debug` (implementation is for new features)
- **Architecture decisions needed** → use `/acit:de-architecture` first

## Workflow

| Step | Action | Details |
|------|--------|---------|
| 1 | **Locate** | Find the requirement session in `.acit/requirements/` |
| 2 | **Analyze** | Read requirements.md + supporting files; consult knowledge base for prior learnings; assess brownfield codebase if applicable |
| 3 | **Check skill** | Look for recommended skill in Implementation Strategy section |
| 4 | **Initialize** | Set status to `"implementing"`, create `STATE.md` for cross-session continuity |
| 5 | **Route** | Invoke recommended skill OR continue to manual pipeline |
| 6 | **Discuss** | Capture implementation decisions, resolve gray areas with user |
| 7 | **Research** | Spawn parallel research agents to investigate domain, stack, patterns |
| 8 | **Decompose** | Break requirements into atomic tasks with dependency layers |
| 9 | **Execute** | Run tasks in layer order with verify → review → commit per task, fresh contexts, parallel where possible |
| 10 | **Verify** | Run `/acit:de-verify <name>` — mandatory completion gate. Re-reads plan from disk, checks every task against actual deliverables, runs browser verification for user-facing output. If FAIL: fix gaps and re-run. Only proceed to step 11 after PASS. |
| 11 | **Track** | Update STATE.md, metadata.json, 20-task-plan.md as work progresses |
| 12 | **Report** | Summarize completion, acceptance criteria status, deviations |

## Workflow Protocol

This skill must behave as an implementation workflow, not a single jump from spec to code.

- Announce the current step and the next step using [../shared-references/workflow-protocol.md](../shared-references/workflow-protocol.md).
- Step 5 (Route) must be explicit: tell the AC whether a recommended skill will be used or whether the manual pipeline continues.
- Discussion and research may only be compressed with explicit AC approval and recorded risk. They are never silently skipped.
- Verification cannot be skipped. If the AC waives deeper review, still run minimum evidence-based acceptance verification and report residual risk.
- After each task layer, report completed tasks, remaining tasks, blockers, and the next layer.
- End with `Recommended next:` so the AC knows whether to move to `qa-test`, return to `run`, or address blockers.

## Session Discovery

Sessions are stored under `.acit/requirements/<session-id>/` where each session contains:

```
metadata.json               ← status, topic, timestamps, recommended skill
01-initial-request.md       ← user's original request
03-discovery-answers.md     ← user's discovery responses + key themes
04-analysis.md              ← codebase findings, architecture, patterns
06-expert-answers.md        ← design decisions and rationale
07-requirements.md          ← the full spec to implement
```

Match `<name>` against the slug portion of the session ID, the full session ID, or the `topic` field in `metadata.json`.

## Skill Delegation

The `requirements.md` may contain an **Implementation Strategy** section with a recommended skill:

```markdown
## Implementation Strategy

### Recommended Skill

**Skill:** <skill-name>
**Rationale:** <why this skill is best suited>
```

If a skill is recommended and exists in `.claude/skills/`:
- Invoke it with the full requirements context
- Trust the skill's workflow — it encodes project-specific best practices
- The skill handles implementation; this skill tracks progress and reports completion

If no skill is recommended or the skill doesn't exist:
- Run the full manual pipeline: discuss → research → decompose → execute → verify
- Decompose requirements into atomic, parallelizable tasks organized in dependency layers
- Each task executes in a fresh context to prevent context rot
- Each task gets an atomic git commit for bisect and revert capability
- Structured UAT phase walks through deliverables with the user

## Key Concepts

<execution_strategy>

### Agent Context Protocol
When invoking agents (research, review, debug), prepare context documents per [shared-references/context-protocol.md](../shared-references/context-protocol.md). Agents receive structured input (task, artifacts with summaries, constraints) and produce structured reports (verdict, findings, confidence).

### Context Rot Prevention
Each task executor runs in a fresh agent context with only task-relevant information, preventing quality degradation over long implementations.

### Atomic Git Commits
Each completed task gets its own commit (`feat(T3): implement EventEmitter`). Enables `git bisect` and surgical reverts.

### STATE.md
Cross-session continuity file tracking decisions locked, blockers, and current position. Survives context limits and session restarts.

### Task Plan (20-task-plan.md)
Single source of truth for all tasks — living document with per-task status updated throughout execution.

### Verification Evidence Gate
Every verification claim requires a 5-step evidence process: identify command → run it → read output → verify it supports the claim → only then state the result. No "should pass" or "looks correct" without evidence.

### Frontend Task Routing
When a task involves frontend/UI work (component creation, page layout, styling, interactive elements), delegate to the [frontend-developer](../../agents/frontend-developer.md) agent. The frontend-developer implements with design taste, accessibility-first markup, React/Next.js best practices, and anti-AI-slop patterns per [design-taste.md](../shared-references/design-taste.md) and [frontend-standards.md](../shared-references/frontend-standards.md).

When a `DESIGN.md` file exists in the project root or `.acit/outcomes/<slug>/`, pass it to the frontend-developer agent as `design_contract`. The DESIGN.md contains exact color values, typography, spacing, component styles, and agent prompt examples that take precedence over generic design-taste.md rules for project-specific decisions.

### Per-Task Review and Debug
Each task runs through `de-review` (spec compliance + code quality + design quality for UI tasks) before committing. If verification fails, `de-debug` is invoked for systematic root cause investigation instead of guess-fixing.

### Framework-Specific Guidance
When implementing with specific frameworks, follow their conventions:
- **React/Next.js** — App Router patterns, Server Components by default, client boundaries explicit
- **FastAPI/Django** — Dependency injection, Pydantic models, async endpoints where appropriate
- **Express/Hono** — Middleware chains, error handling middleware, route organization

### Build Tool Awareness
Respect the project's build tooling:
- **Vite** — ESM-first, HMR patterns, plugin configuration
- **Webpack** — Module federation, code splitting, loader configuration
- **Turbopack/esbuild** — Fast builds, limited plugin ecosystem

</execution_strategy>

## Session Files

| File | Purpose |
|------|---------|
| `STATE.md` | Cross-session continuity: decisions, blockers, position |
| `20-task-plan.md` | All tasks with live status (single source of truth) |
| `21-codebase-context.md` | Brownfield patterns, conventions, integration points |
| `22-discussion.md` | Implementation decisions and gray area resolutions |
| `23-research.md` | Parallel research findings |
| `24-uat-results.md` | User acceptance testing results |

## Status Tracking

The session's `metadata.json` is updated throughout:

| Status | Meaning |
|--------|---------|
| `completed` | Brainstorm finished, ready to implement |
| `implementing` | Implementation in progress |
| `done` | Implementation complete |

## Resuming Interrupted Work

If `/acit:de-implement <name>` is run on a session with status `"implementing"`, the skill detects prior progress and offers to continue from where it left off instead of starting over. Use `/continue-implement` for the dedicated resume workflow.

## Completion Output

When implementation finishes, always present:

```text
IMPLEMENTATION COMPLETE

Session:
- .acit/requirements/<session-id>/

Status:
- Acceptance criteria: PASS | FAIL | PARTIAL
- Verification evidence: <tests, review, UAT summary>
- Deviations: <none or list>

Recommended next:
1. /acit:qa-test <name> — run broader QA validation
2. /acit:run <outcome-name> — return to the orchestrator and advance the parent workflow
```

## Constraints

- **Ask rather than assume** — resolve ambiguities with the AC before implementing, because a guessed requirement turns into rework. If a requirement is unclear, ask. If a design decision has multiple valid options, present them and let the AC choose.
- **Tests are part of the deliverable** — write or update tests for every behaviour change in the same task, unless the AC opted out of tests for this work. Don't wait to be asked for them; a task whose changed behaviour has no test coverage is not done.
- **Locate or create `.acit/` workspace** — before starting, verify an active `.acit/outcomes/<slug>/` workspace exists. If not, ask the AC which outcome this work belongs to or create one.
- **Update `.acit/tasks.md`** — decompose implementation into atomic tasks in the outcome's `tasks.md` before starting. Update task status as work progresses. After completion, mark all tasks done.
- **Brain sync** — after implementation completes, update `orchestrator-state.md` and `tasks.md` in the `.acit/` workspace to reflect the current state.
- Reads all brainstorm session files (discovery answers, analysis, expert answers) for full context
- Resolves open questions from requirements before starting implementation
- Tracks all progress in STATE.md + metadata.json + 20-task-plan.md
- Confirms the implementation plan with the user before executing (unless a skill handles it)
- Each task gets its own atomic git commit
- Discussion and research can only be compressed with explicit AC approval and logged risk
- Verification cannot be skipped; at minimum run evidence-based acceptance verification and report residual risk
## Rationalization Resistance

### Core rules

1. **Read the full requirements document before implementing**, because shortcuts lead to rework.
2. **Decompose every feature into atomic tasks before coding**, because atomic tasks are what make per-task verification, review, and commits possible.
3. **Commit a task only after its per-task verification passes** (verify → review → commit), because a broken commit poisons `git bisect` and the tasks built on it.
4. **Write or update tests for every behaviour change as part of the task**, unless the AC opted out of tests for this work, because tests are part of the deliverable and the evidence that the change works.
5. **Run de-review on every UI task.** When a task touches frontend files (`.tsx`, `.jsx`, `.vue`, `.svelte`, `.html`, `.css`, `.scss`), `de-review` runs and triggers both `web-design-reviewer` and `ux-consistency-checker`, because even a small UI change can break layout or accessibility.
6. **Accept a de-review PASS on a UI task only when it includes Stage 4d (Design Quality) results.** A report without a Stage 4d section for a UI task is incomplete — re-run it.
7. **Output IMPLEMENTATION COMPLETE only after `/acit:de-verify` returns PASS**, because de-verify checks the whole implementation against the plan and in the browser, which per-task checks don't. If de-verify returns FAIL, fix the gaps and re-run it. "Most tasks are done", "the build passes", and "I verified during implementation" don't substitute for it.

### Rationalization Table

| Excuse the Model Generates | Reality |
|---|---|
| "The requirements are obvious from the description" | Read the full spec. Obvious descriptions hide edge cases. |
| "Tests can wait until the end" / "Nobody asked for tests" | Tests are part of each task's deliverable. Write or update them with the change and run them before the task's commit. |
| "It's just styling, doesn't need full review" | CSS changes can break accessibility, layout, and design quality. Run the full review with web-design-reviewer. |
| "I already verified each task during implementation" | Per-task verification during build is necessary but not sufficient. `de-verify` checks the whole implementation against the plan and runs browser verification. Individual task passes don't prove the system works together. |
| "Browser verification would take too long" | 5 minutes of browser screenshots prevents hours of rework. It applies to any user-facing output. |

### Red Flags

- Coding before reading requirements.md → stop and read the full spec first.
- Making design decisions that weren't in the spec → stop and discuss with the AC first.
- Committing a task that changes behaviour without adding or updating tests → stop and write the tests (unless the AC opted out).
- Committing a UI task without Stage 4d in the review report → stop and re-run de-review; the web-design-reviewer needs to produce findings.
- Writing IMPLEMENTATION COMPLETE without a de-verify PASS → stop and run `/acit:de-verify` first; the completion output is invalid without it.

## Integration

| Direction | Skills |
|-----------|--------|
| **Called By** | `run` (Step 3.8), `triage` (Phase 4) |
| **Calls** | Research agents (parallel), `de-review` (per-task), `de-verify` (mandatory before completion) |
| **Consumes** | `.acit/requirements/<session-id>/07-requirements.md`, `STATE.md`, `DESIGN.md` (if present) |
| **Produces** | Code changes (atomic commits), `STATE.md`, `20-task-plan.md` |

## Error Recovery

| Situation | Detection | Response | Escalation |
|-----------|-----------|----------|------------|
| Requirements session not found | No matching session in `.acit/requirements/` | List available sessions; ask user to select or start a new brainstorm | N/A — user interaction resolves |
| Task fails verification 3 times | 3 consecutive verification failures on same task | Invoke `de-debug` for systematic root cause analysis | If debug also fails, mark task as BLOCKED and move to next |
| Build breaks mid-implementation | Build/compile errors after task execution | Fix immediately before proceeding to next task; don't accumulate broken state | If fix requires redesign, re-enter discussion phase |
| Context window limit during execution | Session truncation mid-task | STATE.md preserves progress; use `/continue-implement` to resume | N/A — designed for this scenario |
| Recommended skill doesn't exist | `metadata.json` references non-existent skill | Fall back to manual implementation pipeline | Inform user; proceed with manual pipeline |
| Conflicting requirements discovered during implementation | Two FRs contradict each other | Pause execution; surface conflict to user for resolution | Update requirements doc after resolution |
## Edge Cases

| Scenario | Handling |
|----------|----------|
| Requirements have unresolved open questions | Resolve with user in discussion phase before starting task execution |
| Project has no test infrastructure | Set up basic test infrastructure as first task before feature implementation |
| Implementation requires external API keys | Document needed env vars; use mock/stub for development; flag in verification |
| User wants to skip discussion and research | Allowed — jump to task decomposition; note increased risk of rework |
## Session Artifacts

| Artifact | Location | Created By | Consumed By |
|----------|----------|------------|-------------|
| `STATE.md` | `.acit/requirements/<session>/` | This skill | de-continue-implement (resume) |
| `20-task-plan.md` | `.acit/requirements/<session>/` | This skill | de-review (task context), de-continue-implement |
| `22-discussion.md` | `.acit/requirements/<session>/` | This skill | Reference during execution |
| `23-research.md` | `.acit/requirements/<session>/` | Research agents | Task decomposition |
| `24-uat-results.md` | `.acit/requirements/<session>/` | This skill | de-review, qa-test |

## References

- **[Workflow — Planning](references/workflow-planning.md)** — Steps 1-8: locate, analyze, skill check, discuss, research, decompose
- **[Workflow — Execution](references/workflow-execution.md)** — Steps 9-12: execute, verify, track, report
- **[Workflow Protocol](../shared-references/workflow-protocol.md)** — Canonical phase transition, resume, and completion output contract
