# Orchestration Guide

Detailed reference for the `run` orchestrator — state management, inter-skill context passing, resume protocol, error recovery, and stage skip logic.

---

## State File Format

The orchestrator state lives at `.acit/outcomes/<outcome>/orchestrator-state.md` and is the single source of truth for project progress.

### Template

```markdown
# Orchestrator State — <project name>

Outcome: <outcome-slug>
Current stage: 0-Research | 1-Validate | 2-Architect | 3-Build | 4-GTM | 5-Iterate
Current step: <which skill is next>
Status: active | paused | completed
Last updated: <ISO 8601>
Started: <ISO 8601>

## Stage Progress

### Preflight
- [ ] P.1 Environment check (core tools)
- [ ] P.2 Package manager detected
- [ ] P.3 Company Brain check (context)

### Execution Plan
- [ ] EP.1 Classify request (Full Pipeline / Targeted Task / Resume)
- [ ] EP.2 Select skills and agents (consult agent-routing.md)
- [ ] EP.3 Present plan to AC — APPROVED / ADJUSTED

### Stage 0: Research
- [ ] 0.1 bp-validate (landscape)
- [ ] 0.2 AC briefing

### Stage 1: Validate
- [ ] 1.1 outcome — define measurable outcome
- [ ] 1.2 bp-validate (full) — full market validation
- [ ] 1.3 bp-metrics — define KPIs
- [ ] 1.4 fn-model — unit economics
- [ ] 1.5 pipeline — design execution plan
- [ ] 1.6 GATE: Go/No-Go

### Stage 2: Architect
- [ ] 2.1 pm-discovery — problem framing
- [ ] 2.2 ur-research — user research
- [ ] 2.3 de-architecture — tech stack, system design, ADRs
- [ ] 2.4 de-brainstorm — requirements for first feature
- [ ] 2.5 lc-check — legal/compliance
- [ ] 2.6 ops-setup — CI/CD, Docker, monitoring
- [ ] 2.7 GATE: Arch Review

### Stage 3: Build
Features:
(populated dynamically as features are identified — each feature tracks its own per-step progress through 3.0-3.12)

After all features:
- [ ] 3.13 ops-deploy staging
- [ ] 3.14 Experience review
- [ ] 3.15 AC staging approval
- [ ] 3.16 ops-deploy production
- [ ] 3.17 Completion checklist
- [ ] 3.18 GATE: Launch Ready

### Parallel Tracks (Stage 3)
- Core Product: [tracks feature build loop progress]
- Growth & Marketing Prep: not started | in-progress | synced
- Quality & Operations: not started | in-progress | synced
- Brand & Experience: not started | in-progress | synced

### Stage 4: GTM
- [ ] 4.0 GTM menu — AC selects skills
(selected skills populated here)
- [ ] 4.9 GATE: GTM Ready

### Stage 5: Iterate
(continuous loop — steps run on demand)
- [ ] 5.9 Close outcome (when AC signals completion)

## Decisions Log

## Features List
```

### Field Definitions

| Field | Values | Description |
|-------|--------|-------------|
| Outcome | slug string | Matches the outcome directory name |
| Current stage | `0-Research` through `5-Iterate` | Active stage |
| Current step | Skill name or gate name | What the orchestrator will do next |
| Status | `active`, `paused`, `completed` | Overall project status |
| Last updated | ISO 8601 datetime | When state was last written |
| Started | ISO 8601 datetime | When the project began |

### Checklist Markers

| Marker | Meaning |
|--------|---------|
| `- [x] skill — completed YYYY-MM-DD` | Skill finished successfully |
| `- [x] skill — skipped (reason)` | Skill was offered but AC declined, with rationale |
| `- [ ] skill — next` | Next skill to invoke |
| `- [ ] skill — interrupted` | Skill was started but session ended before completion |
| `- [ ] skill` | Not yet reached |
| `- [x] GATE: Name — APPROVED YYYY-MM-DD` | Gate passed |
| `- [x] GATE: Name — PIVOT YYYY-MM-DD` | Gate resulted in a pivot |

### Decisions Log Format

Every AC decision gets a structured entry. **Skip decisions require an outcome-impact assessment.** The structured format creates an honest record that the retrospective can learn from — comparing assumptions against actual results.

```markdown
## Decisions Log

### D1: Skip ur-research
- **Date:** 2026-03-11
- **Decision:** Skip user research for this outcome
- **Alternatives considered:** (a) Full ur-research with interviews and surveys — rejected: timeline too tight for 2-week research cycle; (b) Lightweight survey only — rejected: not enough signal for 20-person target pool
- **AI recommendation:** Recommended running ur-research (outcome has engagement KPI that user research directly informs)
- **Reasoning:** AC has 3 years of direct customer conversations and existing persona data from prior project
- **Assumptions:** Existing persona data is still accurate; user needs haven't shifted since last research
- **Expected impact:** LOW on primary metric "revenue" — user research informs UX, but AC's existing knowledge is a reasonable substitute
- **Outcome impact:** LOW

### D2: Add feature "Dashboard"
- **Date:** 2026-03-12
- **Decision:** Add Dashboard as a new feature to the build stage
- **Alternatives considered:** (a) Ship without dashboard, add in iteration — rejected: AC considers it critical for launch value proposition
- **AI recommendation:** N/A (feature addition, not skip)
- **Reasoning:** Critical for launch — users need visibility into their data from day one
- **Assumptions:** Dashboard complexity fits within current timeline
- **Expected impact:** Enables the primary engagement metric (daily active usage requires a reason to visit)

### D3: Go/No-Go gate — GO
- **Date:** 2026-03-12
- **Decision:** Proceed to Stage 2
- **Alternatives considered:** Pivot (market too crowded) — rejected: identified differentiation gap
- **AI recommendation:** GO — validation metrics met threshold
- **Reasoning:** Market validation confirms underserved niche with willingness to pay
- **Assumptions:** Differentiation thesis holds; competitor X won't ship similar feature before launch
- **Expected impact:** Full pipeline execution toward launch
```

Every decision includes: title, date, what was decided, alternatives considered with rejection reasons, AI recommendation (if applicable), reasoning, assumptions, and expected impact. **Skip decisions additionally include:** outcome-impact assessment (LOW/MEDIUM/HIGH). If impact is MEDIUM or HIGH, the orchestrator must present a warning to the AC before recording the skip.

**AI pre-fills most of this.** The AC only needs to confirm or adjust — don't make them write the whole entry. The AI drafts the decision entry from the conversation, presents it, and the AC approves.

### Features List Format

Features are tracked as they flow through the build stage:

```markdown
## Features List
1. User authentication (from de-brainstorm 20260311-user-auth)
   - de-brainstorm: completed 2026-03-11
   - pm-spec: completed 2026-03-11
   - ux-design: completed 2026-03-12
   - bi-instrumentation: skipped (no analytics needed)
   - ds-system: completed 2026-03-12
   - mk-content: completed 2026-03-12 (login copy, error messages, onboarding text)
   - de-implement: completed 2026-03-12
   - de-review: completed 2026-03-12
   - qa-test: completed 2026-03-13
2. Dashboard (from de-brainstorm 20260312-dashboard)
   - de-brainstorm: completed 2026-03-12
   - pm-spec: in progress
```

Each feature tracks its own skill progression through the build loop.

---

## When to Update State

The state file must be updated:

1. **After each skill completes** — mark it done with date
2. **After each skill is skipped** — mark it skipped with rationale
3. **After each AC decision** — add to decisions log
4. **After each gate** — record the verdict
5. **When a feature is added** — add to features list
6. **When a skill is interrupted** — mark it as interrupted
7. **At the start of each stage** — update current stage field
8. **After each atomic task completes** — update `tasks.md` status
9. **After any code change** — verify `.acit/` files still reflect reality

Write the state file immediately after each event. Do not batch updates.

---

## Atomic Task Tracking

Every piece of work is decomposed into atomic tasks tracked in `.acit/outcomes/<slug>/tasks.md`. This file is the single source of truth for granular work progress.

### tasks.md Template

```markdown
# Tasks — <project name>

Outcome: <outcome-slug>
Last updated: <ISO 8601>

## Current Sprint

### <Stage/Feature context>

| ID | Task | Status | Created | Updated |
|----|------|--------|---------|---------|
| T1 | <atomic task description> | todo | YYYY-MM-DD | |
| T2 | <atomic task description> | in-progress | YYYY-MM-DD | YYYY-MM-DD |
| T3 | <atomic task description> | done | YYYY-MM-DD | YYYY-MM-DD |
| T4 | <atomic task description> | blocked:<reason> | YYYY-MM-DD | YYYY-MM-DD |

## Completed

### <Stage/Feature context>

| ID | Task | Completed |
|----|------|-----------|
| T0 | <task description> | YYYY-MM-DD |
```

### Task Status Values

| Status | Meaning |
|--------|---------|
| `todo` | Not started |
| `in-progress` | Currently being worked on |
| `done` | Completed and verified |
| `blocked:<reason>` | Cannot proceed — reason stated |
| `skipped:<reason>` | AC decided to skip — reason stated |

### Task Decomposition Rules

1. **Before ANY execution** — decompose the upcoming work into atomic tasks
2. **Present to AC** — get approval on the task list before starting
3. **Atomic means atomic** — each task should be:
   - Completable in a single focused session
   - Independently verifiable
   - Committable as a single git commit
   - Describable in one sentence
4. **Bad:** "Implement user auth" — too broad
5. **Good:** "Create login form component", "Add JWT validation middleware", "Write login integration tests"
6. **Update immediately** — mark tasks in-progress when starting, done when completing. Never leave stale status.

### How Tasks Relate to Features

Features (in `orchestrator-state.md`) are high-level. Tasks (in `tasks.md`) are the atomic steps within each feature's skill execution. Example:

```
Feature: User Authentication (orchestrator-state.md)
  └── de-implement tasks (tasks.md):
      T1: Create login form component
      T2: Add JWT validation middleware
      T3: Wire up auth API endpoint
      T4: Write login integration tests
      T5: Add session persistence
```

---

## Brain Sync Protocol

`.acit/` files are the project's persistent brain. They reflect current reality, because resume, status, and the Stop hook read them instead of the conversation. This section defines when and how to keep them synchronized.

### What Constitutes "Brain"

| File | What it tracks | Update trigger |
|------|---------------|----------------|
| `orchestrator-state.md` | Stage progress, decisions, features | After every skill, decision, or gate |
| `tasks.md` | Atomic task progress | After every task status change |
| `metadata.json` | Outcome status, metrics | After status changes or metric updates |
| `outcome.md` | Outcome definition | Rarely — only if scope changes |
| `acceptance-criteria.md` | Success conditions | Rarely — only if criteria change |
| `risks.md` | Risk register | When new risks emerge or mitigations change |
| Other `.acit/` artifacts | Domain-specific state | When the relevant domain produces output |

### Brain Sync Rules

1. **Immediate updates** — update `.acit/` files in the same response as the action that triggers the update. Never say "I'll update that later."
2. **Consistency check on resume** — when resuming a project, verify `.acit/` files match the actual project state (git log, file system, build status). Fix discrepancies before proceeding.
3. **No stale data** — if you notice that an `.acit/` file contains outdated information (e.g., a task marked "in-progress" that was actually completed), fix it immediately.
4. **Decision logging is mandatory** — every AC decision, no matter how small, gets logged in the decisions log. This includes "AC said yes to the task list", "AC chose option 2 for the color scheme", etc.

---

## Inter-Skill Context Passing

When invoking a skill, pass relevant context from prior skills:

### Stage 0 Context Chain

| Skill | Receives from | Key context to pass |
|-------|---------------|---------------------|
| `bp-validate` (landscape) | User's idea | The raw idea description — run in landscape mode: competitors, existing solutions, prior art. Quick scan, not full TAM/SAM/SOM. |

### Stage 1 Context Chain

| Skill | Receives from | Key context to pass |
|-------|---------------|---------------------|
| `outcome` | User's idea + Stage 0 research | The raw idea description AND landscape findings (competitors, gaps, positioning opportunities) |
| `bp-validate` (full) | `outcome` | Outcome name, target metrics, deadline — full TAM/SAM/SOM, deep competitor analysis |
| `bp-metrics` | `outcome`, `bp-validate` | Outcome definition, validation findings |
| `fn-model` | `bp-metrics` | KPIs, market size from validation |
| `pipeline` | All of above | Full validation package |

### Stage 2 Context Chain

| Skill | Receives from | Key context to pass |
|-------|---------------|---------------------|
| `pm-discovery` | Stage 1 outputs | Outcome, validation, KPIs |
| `ur-research` | `pm-discovery` | Initiative brief, user segments |
| `de-architecture` | `pm-discovery`, pipeline | Requirements scope, tech constraints |
| `de-brainstorm` | `de-architecture` | ADRs, tech stack, system design |
| `lc-check` | `de-architecture` | Data handling, third-party integrations |
| `ops-setup` | `de-architecture` | Tech stack, deployment requirements |

### Stage 3 Context Chain (Per Feature)

| Skill | Receives from | Key context to pass |
|-------|---------------|---------------------|
| `de-brainstorm` | Feature description, architecture | ADRs, system design, prior features |
| `pm-spec` | `de-brainstorm` | Requirements session reference |
| `workflow-architect` | `pm-spec`, `de-architecture` | Feature spec, acceptance criteria, architecture docs, UX design (if user-facing) |
| `ux-design` | `pm-spec` | Feature spec, user flows |
| `bi-instrumentation` | `pm-spec`, outcome KPIs | Feature spec, metrics to track |
| `ds-system` | `ux-design`, outcome brand | UX wireframes, design decisions, brand requirements |
| `mk-content` | `pm-spec`, `ux-design`, outcome | Feature spec (what to write), UX wireframes (where text goes), outcome definition (voice, audience, goals). Produces final copy files that `de-implement` uses verbatim. |
| `de-implement` | `de-brainstorm` session, `mk-content` copy, `ux-design` wireframes, `ds-system` tokens, `workflow-architect` path map | Requirements session slug, approved copy files, design specs, path map with implementation checklist. Developer implements from these artifacts — no writing original content. |
| `de-review` | `de-implement` output, `mk-content` copy | Code paths to review + verify content matches approved copy |
| `qa-test` | `pm-spec`, `de-implement`, `mk-content` | Feature spec, implementation details, approved copy for content accuracy check |

### How to Pass Context

When invoking a skill:
1. State the skill trigger command with its argument
2. Provide a 2-3 sentence context summary referencing prior skill outputs
3. Reference specific file paths from prior skill outputs (e.g., `.acit/outcomes/<slug>/outcome.md`)
4. Let the invoked skill gather its own detailed context from those files

Do not dump the entire prior output — point to where it lives and summarize the key points.

When skills invoke agents, prepare context documents per [shared-references/context-protocol.md](../../shared-references/context-protocol.md). Agents receive structured Agent Context Documents (task, input artifacts with summaries, constraints, expected output, escalation target) and produce structured Agent Reports (verdict, findings, confidence, escalation items, downstream context).

---

## Resume Protocol

### Step 1: Discover Active Projects

```
Scan .acit/outcomes/*/orchestrator-state.md
Filter for Status: active or Status: paused
Sort by Last updated (most recent first)
```

### Step 2: Select Project

- **Zero results:** "No active projects found. Start a new one with `/acit:run <idea>`."
- **One result:** Load it and show status summary. Ask "Continue?"
- **Multiple results:** List all with name, stage, last updated. Ask "Which project?"
- **Specific name provided:** Match against outcome slugs. If no match, search outcome names.

### Step 3: Reconstruct Context

1. Read `orchestrator-state.md` — determine current stage, step, and features status
2. Read `metadata.json` — outcome definition, metrics, acceptance criteria
3. Read `outcome.md` — full outcome context
4. Check for interrupted skills — any marked `— interrupted` in the checklist
5. Scan `.acit/knowledge/playbooks/` for stage-relevant playbooks

### Step 4: Present Status

Display a status summary to the AC:

```
Resuming: <project name>
Stage: <current stage>
Next step: <next skill or gate>

Completed:
- outcome -- defined 2026-03-10
- bp-validate -- GO verdict 2026-03-10

In Progress:
- bp-metrics -- interrupted

Not Started (this stage):
- fn-model
- pipeline
- GATE: Go/No-Go

Features (if in Stage 3):
- Feature 1: "User auth" -- implemented, reviewed, tested
- Feature 2: "Dashboard" -- spec in progress

Continue from <next step>?
```

### Step 5: Handle Interrupted Skills

If a skill was marked as interrupted:
- Ask: "Last time, <skill> was interrupted mid-execution. Continue it or skip?"
- If continue: re-invoke the skill (it should have its own resume logic, e.g., `de-continue-implement`)
- If skip: mark as skipped in state with rationale, move to next step

### Step 6: Continue

Proceed with the normal orchestration flow from the current step.

---

## Feature Tracking

Features emerge from brainstorm sessions and flow through the build stage.

### How Features Enter the List

1. **From Stage 2 brainstorm** — the first feature is brainstormed during architecture. Add it to the features list.
2. **From AC requests** — the AC can say "add feature X" at any time during Stage 3. Add it to the list.
3. **From iteration** — Stage 5 feedback can generate new feature ideas that loop back to Stage 3.

### T-Shirt Size Tracking

Every feature must have a T-shirt size classification (XS/S/M/L/XL) assigned by the scale-analyzer agent. Add the size marker to the feature's entry in the Features List:

```markdown
## Features List
1. User authentication (M) (from de-brainstorm 20260311-user-auth)
2. Dashboard (L) (from de-brainstorm 20260312-dashboard)
3. Fix login typo (XS) (from AC request)
```

The size determines the pipeline path:
- **XS/S**: Fast-track — skip brainstorm/spec/UX phases, go directly to implement → review → test
- **M**: Standard workflow (current default, unchanged)
- **L**: Standard workflow + mandatory ADR step after spec, architecture review before implementation
- **XL**: Full pipeline + mandatory architecture review + design doc + ADR + acceptance test generation before implementation

### Feature Lifecycle

```
Identified -> Classified (T-shirt size) -> Brainstormed -> Specced -> Designed -> Instrumented -> Styled -> Copywritten -> Implemented -> Reviewed -> Tested -> Done
```

Not every feature needs every step, but skips must be justified against the outcome:
- Features skip `ux-design` ONLY when the output has no visual interface (pure backend, CLI, library, data pipeline). Websites, landing pages, documentation sites, dashboards, and content portals are all user-facing and require UX design.
- Features skip `bi-instrumentation` ONLY when the outcome's KPIs do not depend on tracking user behavior in this feature. Check the KPIs from `bp-metrics` — if any KPI requires tracking user actions, instrumentation is required.
- Features skip `ds-system` ONLY when there is no visual interface, OR the AC explicitly waives brand differentiation with outcome-impact justification.
- Features skip `mk-content` (copy) ONLY when the feature has no user-facing textual content (pure visual, pure data display, pure API). If users read ANY text in the feature — page copy, headings, documentation, CTAs, microcopy, error messages — then a copywriter writes it, not the developer.
- The AC decides which steps apply, but the orchestrator must present a recommendation with an outcome-impact note for every proposed skip. No silent skips.

### Tracking in State

Each feature gets its own sub-section under the Features List with per-skill status. Update this after each skill completes for each feature.

---

## Gate Decision Framework

At each gate, present a structured summary to the AC and wait for an explicit decision.

### Presentation Format

```
GATE: <Gate Name>

Summary:
<2-3 sentence overview of what was accomplished in this stage>

Key Findings:
- <finding 1>
- <finding 2>
- <finding 3>

Risks:
- <risk 1 and mitigation status>

Decision Required:
- Approve: Proceed to Stage <N+1>
- Revise: Return to <specific step> to address <issue>
- Pivot: Invoke /acit:bp-pivot to reassess direction
- Stop: Halt the project (state is preserved for future resume)

Your decision?
```

### Gate Rules

- The AC must explicitly approve — silence is not consent
- Present evidence, not opinions — link to artifacts
- If the AC requests changes, return to the relevant step (not the start of the stage)
- Record every gate decision in the decisions log with rationale
- A "Pivot" decision invokes `bp-pivot` and may redirect the project
- A "Stop" decision sets project status to `paused` (not deleted — can resume later)

---

## Error Recovery

<error_recovery>

### Skill Fails to Complete

1. Note the failure in the state file with the error summary
2. Ask the AC: "The <skill> encountered an issue: <summary>. Retry, skip, or investigate?"
3. If retry: re-invoke the skill (max 3 attempts)
3a. **Scope lock on retry**: Before retrying, confirm the original scope still applies. Present:
    "The original scope was: [summary]. Retrying with the same scope. Confirm, or adjust?"
    Never silently reduce scope to make a retry succeed — if scope must change, that is a new
    AC decision.
4. If skip: mark as skipped, note the failure in decisions log
5. If investigate: pause orchestration, let the AC debug manually

### Skill Produces Poor Results

If the AC rejects a skill's output at its internal acceptance criteria gate:
1. The skill's own revision loop handles it (up to 3 cycles)
2. If still unsatisfactory after 3 cycles, escalate to the orchestrator
3. Ask the AC: "The <skill> output was rejected 3 times. Skip this skill, try a different approach, or halt?"

### Context Window Limits

If a session hits context limits mid-skill:
1. The state file preserves all progress
2. On resume, the orchestrator reconstructs context from the state file and outcome workspace
3. The interrupted skill is re-invoked with its own resume mechanism if available (e.g., `de-continue-implement`)

### Scope Drift on Retry

When a skill or task is retried after failure, the retry keeps the original scope unless
the AC explicitly approves a change. Before starting the retry, compare its deliverables against
the original. If any items are missing, surface this to the AC: "Original scope included [X].
Proposed retry does not include [X]. Approve reduced scope or retry with full scope?"

"Succeeding by doing less" without AC approval is not valid recovery.

</error_recovery>

---

## Stage Skip Protocol

If the AC requests jumping ahead (e.g., "skip to build"):

1. **Acknowledge** the request
2. **Assess outcome impact** — for each skipped skill, evaluate: "Given the outcome's primary metric is [X], what is the risk of skipping this skill?" Classify as LOW/MEDIUM/HIGH.
3. **Present specific risks per outcome type** — don't give generic warnings. State exactly: what metrics cannot be tracked, what quality gaps will exist, and the estimated impact on the primary metric. Example: "Skipping validation means we won't have KPIs defined — you'll have no way to measure [primary metric]. Skipping UX design for a user-facing product with [engagement] as the primary metric directly risks that metric."
4. **Get explicit confirmation** after presenting risks — the AC must acknowledge each HIGH-risk skip individually
5. **Record** each skip decision in the decisions log with rationale AND outcome-impact assessment
6. **Mark** all skipped skills and gates in the state file
7. **Proceed** to the requested stage

Don't tell the AC that "skipped stages can be revisited later" as a false safety net. Skipping a stage has real consequences — present them honestly.

### Minimum Requirements Per Stage

Even when skipping, some skills have hard dependencies:

<gate_criteria type="minimum-requirements">

| To enter Stage | Must have |
|----------------|-----------|
| 2-Architect | An outcome definition with a primary metric and target (not just a name and goal) |
| 3-Build | An architecture decision with system design AND tech stack (not just a tech stack choice) |
| 4-GTM | A deployed product with passing QA (automated + manual experience review) — not just "deployed to staging" |
| 5-Iterate | A shipped product in production with verified health checks and baseline metric tracking |

</gate_criteria>

If the AC tries to skip past a hard dependency, explain what is needed and create the minimum viable version — but do not lower the quality bar. A minimal outcome definition still needs a metric. A minimal architecture still needs a system design. A minimal deployment still needs QA.

---

## Parallel Execution Guidance

### Stage 4 Parallelization

GTM skills can run in parallel because they produce independent artifacts:

- **Group 1 (strategy first):** `mk-strategy`, `seo-strategy`, `pb-strategy`, `sl-funnel`
- **Group 2 (execution after strategy):** `mk-content`, `mk-email`, `sl-outreach`, `pb-post`, `seo-audit`

Run Group 1 first. Once strategies exist, Group 2 skills can execute in any order.

Present the grouping to the AC and let them choose which skills to include.

### Stage 3 Feature Parallelization

Features that have no code dependencies on each other can be built in parallel. However, this requires multiple concurrent implementation sessions, which is complex. Default to sequential feature delivery unless the AC explicitly requests parallel execution.

### Stage 3 Cross-Domain Parallel Tracks

In addition to within-feature parallelism, Stage 3 supports 4 parallel work tracks that start non-blocking work from other domains while the Core Product track progresses. See [parallel-tracks.md](parallel-tracks.md) for track definitions, activation rules, and sync points.

Present the parallel tracks to the AC at the start of Stage 3:

"Stage 3 supports parallel tracks for marketing prep, ops/quality, and brand work. These can start now while features are being built. Activate any tracks?"

The AC can activate all, some, or none. Track progress is recorded in the Parallel Tracks section of orchestrator-state.md.

### Within-Feature Parallel Task Execution

When parallel agents execute tasks within a single feature (de-implement):

1. **Foundation first**: Layer 0 must be verified complete before any Layer 1 agent starts.
   The orchestrator confirms the foundation is stable, not just committed.
2. **Shared brief**: Each parallel agent receives: (a) the foundation's verified output and how
   to use it, (b) conventions established in prior layers, (c) relevant knowledge from
   `.acit/knowledge/` (playbooks and anti-patterns). Include via the Relevant Knowledge field
   in the agent context document (see context-protocol.md).
3. **Batch ordering**: If a layer has many tasks, split into ordered batches with verification
   gates between them. Core/shared modules in batch 1; dependent modules in batch 2.
4. **No dual-system without approval**: During migration/refactoring, agents must not keep the
   old system alongside the new "for safety" without AC approval. The old system is either fully
   replaced or the AC explicitly approves coexistence with documented rules. Keeping both without
   approval creates conflicts (duplicate configs, shadowed settings, precedence ambiguity).

### Stage 5 Continuous Operations

Iteration skills run on demand, not on a fixed schedule. The orchestrator suggests periodic check-ins:
- `checkpoint` — after each significant feature ships
- `fn-track` — monthly or when the AC requests financial updates
- `cs-feedback` — when new feedback data is available
- `bp-pivot` — when metrics suggest a direction change is needed

---

## Worked Example

A complete `orchestrator-state.md` for a SaaS dashboard project at Stage 3 (Build), showing three features (two completed, one in-progress) and a decisions log with skip and go decisions.

```markdown
# Orchestrator State — MetricFlow Analytics Dashboard

Outcome: 20260301-metricflow-analytics-dashboard
Current stage: 3-Build
Current step: de-implement (feature: Real-Time Alerts)
Status: active
Last updated: 2026-03-15T14:22:00Z
Started: 2026-03-02T09:00:00Z

## Stage Progress

### Preflight
- [x] P.1 Environment check (core tools) — completed 2026-03-02
- [x] P.2 Package manager detected — completed 2026-03-02 (pnpm)
- [x] P.3 Company Brain check (context) — completed 2026-03-02

### Execution Plan
- [x] EP.1 Classify request — Full Pipeline 2026-03-02
- [x] EP.2 Select skills and agents — standard pipeline, no targeted agents 2026-03-02
- [x] EP.3 Present plan to AC — APPROVED 2026-03-02

### Stage 0: Research
- [x] 0.1 bp-validate (landscape) — completed 2026-03-02
- [x] 0.2 AC briefing — completed 2026-03-02

### Stage 1: Validate
- [x] 1.1 outcome — completed 2026-03-03
- [x] 1.2 bp-validate (full) — completed 2026-03-03
- [x] 1.3 bp-metrics — completed 2026-03-04
- [x] 1.4 fn-model — skipped (AC has existing financial model from prior product)
- [x] 1.5 pipeline — completed 2026-03-04
- [x] GATE: Go/No-Go — APPROVED 2026-03-04

### Stage 2: Architect
- [x] 2.1 pm-discovery — completed 2026-03-05
- [x] 2.2 ur-research — skipped (AC has 4 years of direct customer conversations and validated personas from prior analytics product)
- [x] 2.3 de-architecture — completed 2026-03-06
- [x] 2.4 de-brainstorm — completed 2026-03-06
- [x] 2.5 lc-check — completed 2026-03-07
- [x] 2.6 ops-setup — completed 2026-03-07
- [x] GATE: Arch Review — APPROVED 2026-03-07

### Stage 3: Build
Features:
(see Features List below)

After all features:
- [ ] 3.13 ops-deploy staging
- [ ] 3.14 Experience review
- [ ] 3.15 AC staging approval
- [ ] 3.16 ops-deploy production
- [ ] 3.17 Completion checklist
- [ ] 3.18 GATE: Launch Ready

### Stage 4: GTM
- [ ] 4.0 GTM menu — AC selects skills
- [ ] 4.9 GATE: GTM Ready

### Stage 5: Iterate
- [ ] 5.9 Close outcome (when AC signals completion)

## Decisions Log

### D1: Skip fn-model
- **Date:** 2026-03-04
- **Decision:** Skip financial modeling for this outcome
- **Alternatives considered:** (a) Full fn-model with CAC/LTV projections — rejected: AC already has a detailed financial model from prior analytics product that covers this market; (b) Lightweight unit-economics check — rejected: redundant with existing model
- **AI recommendation:** Recommended running fn-model (new product could have different unit economics than prior product)
- **Reasoning:** AC's existing financial model covers the same ICP and pricing tier. The new product extends the existing platform, not a separate business line.
- **Assumptions:** Existing financial model's CAC and LTV projections transfer to the new dashboard product; pricing model remains the same
- **Expected impact:** LOW on primary metric "monthly active users" — financial modeling does not directly influence product adoption
- **Outcome impact:** LOW

### D2: Skip ur-research
- **Date:** 2026-03-05
- **Decision:** Skip user research for this outcome
- **Alternatives considered:** (a) Full ur-research with interviews — rejected: 3-week timeline for recruitment and interviews exceeds sprint capacity; (b) Survey-only approach — rejected: AC's existing persona data is more detailed than a quick survey would produce
- **AI recommendation:** Recommended running ur-research (outcome has engagement KPI that user research directly informs)
- **Reasoning:** AC has 4 years of direct customer conversations and validated personas from the prior analytics product. Target users are the same ICP.
- **Assumptions:** User needs for the new dashboard align with validated personas; no significant workflow changes since last research
- **Expected impact:** MEDIUM on primary metric "monthly active users" — user research informs UX decisions that affect adoption. AC's existing knowledge is a reasonable substitute but may miss emerging needs.
- **Outcome impact:** MEDIUM

### D3: Go/No-Go gate — GO
- **Date:** 2026-03-04
- **Decision:** Proceed to Stage 2
- **Alternatives considered:** Pivot (saturated BI market) — rejected: identified underserved mid-market segment needing real-time analytics at SMB pricing
- **AI recommendation:** GO — validation metrics met threshold, clear ICP differentiation
- **Reasoning:** Market validation confirms 2,400+ mid-market companies paying $500+/mo for legacy BI tools that lack real-time capabilities. Willingness-to-pay interviews confirmed $199/mo price point.
- **Assumptions:** Mid-market companies will switch from legacy BI tools; real-time analytics is a sufficient differentiator; competitor Databox won't ship comparable real-time features within 6 months
- **Expected impact:** Full pipeline execution toward launch

### D4: Add feature "Real-Time Alerts"
- **Date:** 2026-03-10
- **Decision:** Add Real-Time Alerts as a third feature in the build stage
- **Alternatives considered:** (a) Defer to Stage 5 iteration — rejected: AC considers alerting critical for daily active usage, the primary engagement metric
- **AI recommendation:** N/A (feature addition, not skip)
- **Reasoning:** Without alerts, users must manually check dashboards. Alerting drives the daily active usage metric by pulling users back into the product when thresholds are breached.
- **Assumptions:** Alert delivery via email and in-app notifications is sufficient for v1; Slack/webhook integrations can wait for iteration

## Features List
1. Data Connector Pipeline (M) (from de-brainstorm 20260306-data-connector)
   - de-brainstorm: completed 2026-03-06
   - pm-spec: completed 2026-03-07
   - ux-design: skipped (pure backend, no visual interface)
   - bi-instrumentation: completed 2026-03-08 (connector health metrics, sync latency tracking)
   - ds-system: skipped (no visual interface)
   - mk-content: skipped (no user-facing textual content)
   - de-implement: completed 2026-03-09
   - de-review: completed 2026-03-09
   - qa-test: completed 2026-03-10
2. Interactive Dashboard (L) (from de-brainstorm 20260306-interactive-dashboard)
   - de-brainstorm: completed 2026-03-06
   - pm-spec: completed 2026-03-08
   - ux-design: completed 2026-03-09
   - bi-instrumentation: completed 2026-03-10 (widget interaction tracking, session duration, chart engagement)
   - ds-system: completed 2026-03-10
   - mk-content: completed 2026-03-11 (dashboard headings, empty states, tooltip text, onboarding walkthrough copy)
   - de-implement: completed 2026-03-12
   - de-review: completed 2026-03-13
   - qa-test: completed 2026-03-14
3. Real-Time Alerts (M) (from de-brainstorm 20260310-realtime-alerts)
   - de-brainstorm: completed 2026-03-10
   - pm-spec: completed 2026-03-11
   - ux-design: completed 2026-03-12
   - bi-instrumentation: completed 2026-03-13
   - ds-system: completed 2026-03-13
   - mk-content: completed 2026-03-14 (alert configuration copy, notification templates, threshold explanation text)
   - de-implement: in progress
```
