# Implementation Workflow — Planning Phase

Steps 1-8: Locate, analyze, skill check, initialize, route, discuss, research, and decompose.

---

## Step 1: Locate Requirement

When the user runs `/acit:de-implement <name>`:

1. Scan `.acit/requirements/` for session directories.
2. Match `<name>` against:
   - The slug portion of the session ID (e.g., `auth-system` matches `20260303-141500-auth-system`)
   - The full session ID
   - The `topic` field in `metadata.json`
3. If **no match found**:
   - List available sessions with their topics and statuses
   - Suggest: "Run `/brainstorm <topic>` first to create requirements"
   - Stop
4. If **multiple matches found**:
   - Present the matches and ask the user to choose
5. If **match found but status is not `"completed"`**:
   - Warn: "This requirement session is `<status>`. The requirements may be incomplete."
   - Ask if the user wants to proceed anyway

### Session Discovery

```
.acit/requirements/
  20260303-141500-auth-system/
    metadata.json               <- read status, topic, recommended skill
    07-requirements.md          <- the spec to implement
    03-discovery-answers.md     <- context: user's original intent
    04-analysis.md              <- context: codebase findings
    06-expert-answers.md        <- context: design decisions
```

Read `metadata.json` first for quick filtering, then load `07-requirements.md` for the full spec.

---

## Step 2: Read and Analyze

Load and parse `07-requirements.md`:

| Section | What to extract |
|---------|----------------|
| **Overview** | High-level goal and motivation |
| **Functional Requirements** | FR-1, FR-2, etc. with priorities (Must/Should/Could) |
| **Non-Functional Requirements** | NFR-1, etc. |
| **Technical Constraints** | Hard limits from codebase analysis |
| **Out of Scope** | What NOT to implement |
| **Open Questions** | Unresolved items needing clarification |
| **Implementation Strategy** | Recommended skill and implementation notes |
| **Traceability Matrix** | Where each requirement originated |

Also read the supporting session files for context:
- `03-discovery-answers.md` -- user's original intent and priorities
- `04-analysis.md` -- existing code patterns, symbols, architecture
- `06-expert-answers.md` -- design decisions and rationale

If **Open Questions** exist, present them to the user before proceeding. These must be resolved before implementation starts.

### Brownfield Codebase Assessment

If the feature touches an existing codebase (not a greenfield project), check for a codebase map:

1. Look in `.acit/codebase-maps/` for an existing map covering the relevant scope
2. If a recent map exists (< 7 days), use it as context -- copy relevant sections to `21-codebase-context.md`
3. If no map or map is stale, suggest: "This is a brownfield project. Run `/map-codebase [path]` first for better results, or I can proceed with the brainstorm analysis."
4. If the user wants to proceed without mapping, use `04-analysis.md` from the brainstorm as the primary codebase context

The `de-map-codebase` skill produces a structured analysis of architecture, patterns, conventions, integration points, and concerns -- significantly more thorough than ad-hoc scanning.

### Consult Knowledge Base

Before proceeding to implementation, check for relevant prior learnings:

1. Scan `.acit/knowledge/playbooks/` for playbooks matching the feature's domain, technology, or problem type
2. Scan `.acit/knowledge/patterns/` for applicable patterns (both positive patterns to follow and anti-patterns to avoid)
3. If relevant playbooks exist:
   - Read the top 1-3 most relevant matches
   - Extract: what worked, what failed, specific technical decisions and their outcomes
   - Record applicable lessons in `STATE.md` under a "Prior Learnings" section
   - Feed these into discussion (Step 6) and task decomposition (Step 8) -- e.g., if a playbook says "avoid polling, use WebSockets" and this feature involves real-time updates, that becomes a design constraint
4. If `.acit/knowledge/` does not exist or is empty, skip silently

This step is what makes the system compound -- each completed outcome's retrospective feeds forward into the next implementation, preventing repeated mistakes and accelerating decision-making.

---

## Step 3: Check for Recommended Skill

Parse the **Implementation Strategy** section of `07-requirements.md`:

1. Extract the `**Skill:**` value
2. If a skill name is present and not `"none"`:
   - Verify the skill exists in `.claude/skills/`
   - Read the skill's rationale to understand why it was chosen
   - If skill exists -> proceed to Step 5 (skill-based implementation)
   - If skill doesn't exist -> warn user, fall back to manual implementation
3. If no Implementation Strategy section or skill is `"none"`:
   - Proceed with manual implementation (Step 6+)
   - Ask user for confirmation: "No skill was recommended. Proceeding with direct implementation. OK?"

---

## Step 4: Initialize Session State

Update the session's `metadata.json`:

```json
{
  "status": "implementing",
  "implementation_started_at": "<ISO 8601 timestamp>",
  "implementing_with_skill": "<skill-name or null>"
}
```

### Create STATE.md

Create `STATE.md` in the session directory as a **cross-session continuity file**. This file persists decisions, blockers, and the current position so any future session (or `/continue-implement`) can pick up without re-reading the full history.

```markdown
# Implementation State -- <topic>

Session: `<session-id>`
Last updated: <ISO 8601 timestamp>

## Position

Current phase: Discussion / Research / Decomposition / Execution (Layer N) / Verification
Current task: T<N> -- <title>

## Decisions Locked

- D1: <decision> -- <rationale>
- D2: ...

## Blockers

- (none)

## Notes

- <any observations, adjustments, or context for future sessions>
```

Update `STATE.md` whenever:
- A significant decision is made during implementation
- A blocker is encountered or resolved
- The current position changes (new layer, new phase)
- An implementation deviates from the original plan

---

## Step 5: Invoke Skill or Continue Manually

### Skill-based Implementation

If a skill was detected in Step 3:

1. Announce: "Using `<skill-name>` skill for implementation (as recommended in requirements)"
2. Use the Skill tool with the recommended skill name
3. Pass context to the skill:
   - The full `07-requirements.md` content
   - Key findings from `04-analysis.md` (relevant symbols, architecture)
   - Design decisions from `06-expert-answers.md`
4. The skill follows its own workflow -- trust it
5. After the skill completes, skip to Step 11 (track progress)

### Manual Implementation

If no skill or skill unavailable:

1. Note: "Direct implementation (no skill recommended or skill unavailable)"
2. Continue to Step 6 (Discussion Phase)

---

## Step 6: Discussion Phase -- Capture Implementation Decisions

Before planning tasks, identify and resolve **gray areas** -- decisions that affect implementation but aren't fully specified in requirements.

### Process

1. **Scan requirements for ambiguities** -- identify areas where multiple valid approaches exist:
   - UI/UX details: layout, density, interactions, responsive behavior
   - API design: response formats, pagination, error shapes
   - Data modeling: schema choices, indexing, normalization
   - Architecture: where new code lives, how it integrates
   - Naming: conventions for new modules, functions, variables
   - Content: tone, labels, placeholder text

2. **Present decisions to the user** -- group by category, offer concrete options

3. **Lock decisions** -- after user answers, record in `STATE.md` under "Decisions Locked"

4. **Save discussion output** to `22-discussion.md` for reference.

### When to Skip

Skip this phase if:
- The requirements are extremely detailed with no gray areas
- The user says "just decide" or "use your judgment"
- The feature is simple enough that decisions are obvious

---

## Step 7: Research Phase -- Parallel Domain Investigation

Before decomposing tasks, investigate the implementation domain with **parallel research agents** to gather knowledge that will inform the task plan.

### Process

1. **Identify research areas** from requirements and discussion decisions. Typical areas:
   - **Stack research**: Libraries, frameworks, APIs to use
   - **Pattern research**: How similar features are implemented in the codebase or ecosystem
   - **Architecture research**: How the new code integrates with existing modules
   - **Risk research**: Known pitfalls, edge cases, performance concerns

2. **Spawn parallel research agents** using the Agent tool (subagent_type: `Explore` or `general-purpose`):
   - Each agent investigates one research area
   - Agents are read-only -- no code changes
   - Each returns a focused summary of findings

3. **Collect findings** -- merge agent results into `23-research.md`

4. **Feed research into decomposition** -- the research findings directly inform task definitions, acceptance criteria, and implementation approach in Step 8.

### When to Skip

Skip this phase if:
- The implementation is straightforward with well-known patterns
- The codebase analysis from brainstorm (`04-analysis.md`) is sufficient
- The user says "skip research, I know what I need"

---

## Step 8: Task Decomposition

Analyze the requirements (informed by discussion decisions and research findings) and decompose into **atomic, isolated tasks** organized in **dependency layers**. Each task should be implementable independently.

### 8a. Decomposition Process

1. **Identify atomic units** -- each task should produce a single, testable artifact (a module, interface, adapter, component, etc.)
2. **Map dependencies** -- determine which tasks depend on outputs of other tasks
3. **Assign to dependency layers** -- group tasks by when they can start:
   - **Layer 0**: No dependencies -- can start immediately (foundation, scaffolding)
   - **Layer 1**: Depends only on Layer 0 -- can all run in parallel
   - **Layer 2**: Depends on Layer 1 outputs -- can all run in parallel within the layer
   - Continue layering until all tasks are assigned
4. **Mark parallelism** -- within each layer, all tasks are parallel by default unless they share mutable state
5. **Estimate task size** -- each task should be completable in a single focused session (not too large, not trivially small)

### 8b. Task Definition Format

For each task, define:

| Field | Description |
|-------|-------------|
| **ID** | Short identifier (e.g., T1, T2) |
| **Title** | What to implement (imperative form) |
| **Description** | Detailed scope, inputs, outputs, acceptance criteria |
| **Layer** | Dependency layer number |
| **Depends on** | List of task IDs that must complete first |
| **Parallel?** | Whether it can run alongside other tasks in its layer |
| **Requirements** | Which FR/NFR IDs this task addresses |
| **Artifacts** | Files/modules this task creates or modifies |
| **Verify** | How to verify this task is done (test command, manual check, etc.) |

### 8c. Dependency Graph

Present a visual dependency graph showing the parallelism structure.

### 8d. Presentation

Present the full task breakdown to the user as a table grouped by layer, with the dependency graph. Ask: "Does this task decomposition look good? Should I adjust any tasks or dependencies?"

### 8e. Saving Task Plan

After user approval, save the task plan to `.acit/requirements/<session-id>/20-task-plan.md` as the **single source of truth** for all tasks. This file is a **living document** -- task statuses are updated as implementation progresses.

**Status values:** `pending`, `in-progress`, `done`, `skipped`

Update `20-task-plan.md` after each task completes -- change the status cell and update the summary counts. Also update `metadata.json` with plan metadata (`total_tasks`, `layers`, `max_parallel_width`, `task_plan_file`).

### 8f. Creating Tracked Tasks

After saving the task plan, create **tracked tasks** using the `TaskCreate` tool for every task in the plan. Set up **dependency links** using `TaskUpdate` with `addBlockedBy` to link each task to its dependencies.
