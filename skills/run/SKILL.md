---
name: run
description: >
  Use when the user wants to start a new project from an idea, resume an in-progress
  project, or needs end-to-end orchestration from validation through build to launch.
  Also use when the user says "let's build", "start a project", "where were we",
  or "what's next". Triggers on /acit:run <idea> or /acit:run to resume.
argument-hint: "<idea or outcome-name>"
license: MIT
compatibility: Claude Code, Codex CLI, Antigravity CLI. Optional tools are used when installed.
metadata:
  acit-domain: core
  acit-tier: frontier
  acit-side-effects: none
effort: high
---

# run — End-to-End Project Orchestrator


## Overview

The master orchestrator. You invoke it once with an idea, and it guides you through the entire pipeline — from outcome definition to production and iteration. It invokes other skills in the right order, tracks progress persistently, handles AC gates, and can be resumed at any time.

You only ever talk to `run`. It acts as your project manager.

## When NOT to Use

- **Quick task (XS/S size)** → use `/acit:triage` (faster path, no full pipeline overhead)
- **Just checking status** → use `/acit:status` (read-only dashboard, no orchestration)
- **Progress report for leadership** → use `/acit:checkpoint` (targeted reporting)
- **Single feature implementation** → use `/acit:de-implement` (direct implementation without full pipeline)
- **Requirements only, no build** → use `/acit:de-brainstorm` (gathering requirements without committing to build)

## Constraints

These rules hold for the entire AC workflow.

### 1. Ask Rather Than Assume

Ask the AC about their intent, preferences, and decisions until you have all answers, because the cost of asking is low and the cost of building the wrong thing is high. This is the most important constraint in the workflow.

**What this means:**
- Every request goes through disambiguation, because no request is clear enough to skip it. See [../shared-references/intake-contract.md](../shared-references/intake-contract.md).
- Every archetype dimension is covered — answered, asked, or explicitly waived. Asking 3-4 shallow questions when the archetype has 7 dimensions does not satisfy the contract.
- Answers work together — after gathering all answers, run coherence validation. Contradictory answers are blocking ambiguities. See the Coherence Validation section in the intake contract.
- Answers align with Company Brain — check against personas, priorities, and red-lines, and surface mismatches.
- Before a decision the AC owns (scope, product, brand, strategy, gates) that the AC hasn't approved, stop and ask. During execution of an approved plan, implementation choices inside the approved scope follow the stop protocol in [references/autonomy-and-delegation.md](references/autonomy-and-delegation.md): record the assumption in the decisions log and continue.
- Silence is not consent — gates need explicit approval.
- Each decision is independent — a prior skip does not imply a future skip. Ask each time.

### 2. Atomic Task Tracking

Decompose every piece of work into atomic tasks before execution. Tasks are:

- **Tracked in `.acit/outcomes/<YYYYMMDD-slug>/tasks.md`** — persisted in repo
- **Identified by date-slug** — supports parallel projects
- **Atomic** — each task can be verified, committed, and tracked independently
- **Unbundled** — "implement feature X" is not a task. "Add login form component", "Wire up auth API endpoint", "Write login form tests" are tasks.

Before starting any work, decompose it into tasks and get AC approval on the task list. Update task status as work progresses.

### 3. Workspace Required

No work begins without an initialized `.acit/outcomes/<YYYYMMDD-slug>/` workspace with minimum files (`metadata.json`, `outcome.md`, `orchestrator-state.md`, `tasks.md`). If the AC asks for work outside of `run`, still create or locate the relevant `.acit` workspace. Every piece of tracked work lives under an outcome.

### 4. Brain Always Up-to-Date

See [references/4-brain-always-up-to-date.md](references/4-brain-always-up-to-date.md) for details.

### 5. Metronome Enforcement

A hook (`metronome-check.sh`) checks for workflow shortcuts on every prompt. It detects skipped gates, missing task decomposition, stale brain files, unlogged decisions, and missing scale classifications. Address metronome warnings before continuing.

### Additional Rules

See [references/additional-rules.md](references/additional-rules.md) for details.

### 6. Verify What You Write

Every skill that produces files runs a check on its output before reporting completion. The check depends on the output type:

- **UI files (HTML, CSS, JSX, TSX, Vue, Svelte, Astro)** — browser verification with `agent-browser` is required. Take screenshots and confirm visual correctness.
- **Config files (build config, deploy config, env)** — run the relevant build/start command and confirm success.
- **Content files (copy, documentation)** — write from the approved copy and scan the file for placeholders (Lorem ipsum, TODO markers).
- **Asset references (fonts, images, icons)** — confirm every referenced file exists on disk before committing.

This is a requirement, not a recommendation: a CSS file referencing `fonts/MuseoSansRounded.woff2` without that file on disk violates this constraint.

See [references/verify-what-you-write.md](references/verify-what-you-write.md) for the full protocol.

### 7. Pipeline Runs Until Done

The orchestrator keeps going until one of these holds:
- The AC explicitly requests a pause
- An unresolvable blocker prevents progress (and the AC is informed)
- A gate requires an AC decision and the AC has not responded

"All features built" is not a stopping point. The pipeline continues through post-build steps (3.13-3.18), staging deployment, experience review, and production deployment. If you are about to present a completion message while post-build steps remain, continue the pipeline instead. Progress updates, unattended runs, the Stop hook, and when to stop for the AC are covered in [references/autonomy-and-delegation.md](references/autonomy-and-delegation.md).

**Completion proof gate:** Before presenting any stage gate (especially Gate 3: Launch Ready), run `/acit:de-verify` on all completed work. Present the gate only after de-verify returns PASS; if it returns FAIL, address every gap first.

**Browser verification for user-facing output:** For any project with user-facing output, `de-verify` includes browser verification with `agent-browser`, because "build passes" is not evidence of visual correctness — screenshots of every page on desktop and mobile are the evidence.

## Quick Start

```
/acit:run <idea>                  # Start a new project from an idea
/acit:run                         # Resume the most recent in-progress project
/acit:run <outcome-name>          # Resume a specific project by name
```

## Modes

| Mode | Trigger | What happens |
|------|---------|-------------|
| **New project** | `/acit:run <idea>` | Start from scratch — define outcome, validate, architect, build, launch, iterate |
| **Resume** | `/acit:run` | Find most recent in-progress project, show status, continue from where stopped |
| **Resume specific** | `/acit:run <outcome-name>` | Resume a specific project by name |
| **Targeted task** | `/acit:run <specific task>` | When the request is a specific task (not a product idea), plan and execute it directly without the full pipeline |

---

## Execution Plan (Mandatory First Step)

**Runs before any execution for all modes — new projects, resumes, and targeted tasks.**

Before doing any work, present a high-level execution plan to the AC and get approval. Enter Plan mode (`EnterPlanMode`) to draft the plan, then present it.

### Why Plan First

Without a plan, the orchestrator picks skills and agents based on assumptions. The AC cannot correct course after execution starts — wrong agent selection, unnecessary stages, or missed shortcuts are only visible in hindsight. Planning costs minutes; wrong execution costs hours.

This planning-first principle extends to the feature level: for M/L/XL features, the `workflow-architect` agent maps all system paths before implementation begins (step 3.2a in the build loop). No code is written until the path map is reviewed and approved.

### Planning Protocol

Follow the full protocol, including the EXECUTION PLAN template, in [references/execution-plan-protocol.md](references/execution-plan-protocol.md). In short:

0. **Quick size check** — redirect unambiguously XS/S requests to `/acit:triage`.
1. **Classify the request** — Full Pipeline, Targeted Task, or Resume.
   - 1a. **Scope Disambiguation** (every request) — archetype dimensions per [../shared-references/intake-contract.md](../shared-references/intake-contract.md); all 7 ready-to-plan fields resolved.
   - 1a-ii. **Coherence Validation** — `COHERENCE CHECK: PASS | FAIL (N conflicts)`; resolve conflicts before planning.
   - 1c. **Stage 0 Sparring** (Full Pipeline and M+ Targeted Tasks) — see [../shared-references/planning-sparring.md](../shared-references/planning-sparring.md).
2. **Select skills and agents** — take `subagent_type` values from [references/agent-routing.md](references/agent-routing.md).
3. **Present the plan** in the EXECUTION PLAN format.
4. **Wait for AC approval** — approve, adjust, or reject.
5. **Write the approved plan to disk** — Stage Progress in `orchestrator-state.md` and atomic `todo` tasks in `tasks.md`, before `ExitPlanMode`.
6. **Exit Plan mode** (`ExitPlanMode`) and execute the approved plan.

### Targeted Task Planning

When the request is a specific task rather than a full product idea:

1. **Skip the full outcome workspace** unless the AC explicitly wants pipeline tracking
2. **Identify the minimum skill/agent combination** that accomplishes the task
3. **Plan the execution** — which agents, what they receive as context, what they produce
4. **Present the plan** — focused and concise, no pipeline overhead

### Full Pipeline Planning

For new project ideas, consult [runbooks.md](../pipeline/references/runbooks.md) to match the idea to a project archetype. Use the matched runbook as a starting point for the plan. The plan shows pipeline stages with key skills highlighted per stage.

**Keep skill outputs out of the plan.** The plan answers "which skills run in what order", not "what those skills will produce". See core rule #8 in [references/rationalization-resistance.md](references/rationalization-resistance.md).

### Resume Planning

When resuming, the plan summarizes current state and proposes next actions.

For full examples of all three plan types (targeted task, full pipeline, resume), see [references/execution-plan-examples.md](references/execution-plan-examples.md).

---

## Workflow Overview

Stage 0 Research → Stage 1 Validate (gate: Go/No-Go) → Stage 2 Architect (gate: Arch Review) → Stage 3 Build, per-feature loop through staging and production (gate: Launch Ready) → Stage 4 Go to Market (gate: GTM Ready) → Stage 5 Iterate (loop). Each stage ends with a gate; the AC reviews and approves before moving forward. Skills per stage are drawn in [references/workflow-overview.md](references/workflow-overview.md).

---

## Step 0: Workspace Initialization

**Runs before anything else when `/acit:run <idea>` starts a new project.** Generate the `YYYYMMDD-<slug>`, create `.acit/outcomes/<YYYYMMDD-slug>/` with `metadata.json`, `outcome.md`, `orchestrator-state.md`, and `tasks.md`, check that Company Brain is at Good completeness (invoke `/acit:context` if not; for an XS/S engineering-only change it is a logged warning instead of a gate), and confirm with the AC. Full protocol: [references/workspace-init.md](references/workspace-init.md).

## Stage 0: Research

**Goal:** Understand the landscape before defining the outcome. Research first, decide second.

See [references/protocol.md](references/protocol.md) for stage steps and details.

**Why research first:** Without landscape research, the outcome definition is based on assumptions. The AC might define a metric that's impossible, pick a scope that already exists, or miss a critical competitor. 5 minutes of research prevents hours of wasted build time.

---

## Stage 1: Validate

**Goal:** Determine if this idea is worth building. The outcome definition is now informed by Stage 0 research.

Steps 1.1-1.5 present `outcome`, `bp-validate`, `bp-metrics`, `fn-model`, and `pipeline` one at a time ("Proceed or skip?"); the step table is in [references/stage-steps.md](references/stage-steps.md#stage-1-validate).

**Gate: Go/No-Go** — Present validation summary. AC decides: Go, Pivot (/acit:bp-pivot), or Stop.
For criteria details: [references/stage-gates.md](references/stage-gates.md)

---

## Stage 2: Architect

**Goal:** Design the system before building it.

Steps 2.1-2.6 present `pm-discovery`, `ur-research`, `de-architecture`, `de-brainstorm`, `lc-check`, and `ops-setup` one at a time; the step table is in [references/stage-steps.md](references/stage-steps.md#stage-2-architect).

**Gate: Arch Review** — Present architecture review. AC decides: Approve and proceed to build, or Revise.
For criteria details: [references/stage-gates.md](references/stage-gates.md)

---

## Stage 3: Build

**Goal:** Implement all features, deploy to production.

Per-feature build loop: [references/build-loop.md](references/build-loop.md). Scale-based routing: [references/scale-routing.md](references/scale-routing.md). Post-build steps (deploy, experience review, completion checklist): [references/post-build.md](references/post-build.md).

## Stage 4: Go to Market

See [references/gtm-stage.md](references/gtm-stage.md) for GTM skills menu and gate criteria.

## Stage 5: Iterate

**Goal:** Continuous improvement loop, ending with a conscious close-out.

Steps 5.1-5.9 cycle through `cs-feedback`, `bi-analyze`, the AC's improvement choices (each looping back to Stage 3), periodic `checkpoint` and `fn-track`, `bp-pivot` when the AC triggers it, and `retro` on completion; the step table is in [references/stage-steps.md](references/stage-steps.md#stage-5-iterate). No gate — continuous loop until the AC decides this outcome is done.

When the AC signals completion (step 5.9), follow the close-out procedure in [references/close-out.md](references/close-out.md).

## Persistent State & Resume

All progress is saved in `.acit/outcomes/<outcome>/orchestrator-state.md` so you can stop anytime and resume with `/acit:run`. For state file format, update protocol, and resume logic, read [references/orchestration-guide.md](references/orchestration-guide.md).

## Context Loading & Knowledge

Before invoking any skill, load relevant Company Brain and Product Context sections. Before each stage, consult `.acit/knowledge/playbooks/` and `.acit/knowledge/patterns/`. After every skill completion, check for Brain update triggers.

For the full context loading protocol (resolution order, domain-to-section mapping, brain update triggers, context-aware step presentation), see [references/context-loading.md](references/context-loading.md).

**Phase transitions:** After every completed step, show what changed and what's next. After every gate, state the verdict and which stage is unlocked. On resume, state current stage, last completed step, and next pending step. Use [../shared-references/workflow-protocol.md](../shared-references/workflow-protocol.md).

## Rationalization Resistance

Read [references/rationalization-resistance.md](references/rationalization-resistance.md) for the 14 core rules, the rationalization table, and red flags. Key principles:

- Advance past a gate only on explicit approval, present every step, and confirm each skip individually
- Start with the Execution Plan, and present it only once blocking ambiguities are resolved
- Spawn agents with a `subagent_type` from [references/agent-routing.md](references/agent-routing.md); skills go through the `Skill` tool, and a skill name as `subagent_type` fails
- Keep skill outputs out of the execution plan
- Resolve incoherent answers and set up Company Brain before planning
- Claim completion only with verification evidence
- Present a stage gate only after `/acit:de-verify` returns PASS — run de-verify first, fix gaps, then present
- Verify user-facing projects in the browser, because "build compiles" is not "output renders correctly"
- Write the plan checklist to disk before execution begins

For progress updates, unattended runs, the stop protocol, and delegation rules, see [references/autonomy-and-delegation.md](references/autonomy-and-delegation.md).

### State File Summary

See [references/state-file-summary.md](references/state-file-summary.md) for details.

## Integration

| Direction | Skills |
|-----------|--------|
| **Called By** | — (top-level entry point) |
| **Calls** | `outcome`, `pipeline`, `bp-validate`, `bp-metrics`, `fn-model`, `fn-billing`, `pm-discovery`, `pm-scope`, `pm-manage`, `ur-research`, `de-architecture`, `de-brainstorm`, `lc-check`, `lc-contract`, `ops-setup`, `ops-incident`, `pm-spec`, `ux-design`, `ui-design`, `bi-instrumentation`, `ds-system`, `con-strategy`, `con-copy`, `mk-content`, `mk-distribute`, `de-implement`, `de-verify`, `de-review`, `de-debug`, `qa-test`, `a11y-audit`, `sec-audit`, `ops-deploy`, `mk-strategy`, `seo-strategy`, `mk-email`, `sl-funnel`, `sl-outreach`, `pb-strategy`, `pb-post`, `cs-feedback`, `bi-analyze`, `checkpoint`, `fn-track`, `bp-pivot`, `retro`, `context`, `triage`, `cms-config`, `hr-hire`, `hr-onboard`, `acc-report` |
| **Consumes** | `.acit/outcomes/*/orchestrator-state.md`, `.acit/outcomes/*/metadata.json`, `.acit/company-brain/*`, `.acit/company-brain/brand/*`, `.acit/outcomes/*/product-context/*` |
| **Produces** | `.acit/outcomes/<slug>/orchestrator-state.md`, `metadata.json`, `outcome.md`, `tasks.md` |

## Session Artifacts

Artifacts `run` creates and consumes (`orchestrator-state.md`, `metadata.json`, `outcome.md`, `tasks.md`, `pipeline.md`, decisions log, features list) and which skills read them: [references/session-artifacts.md](references/session-artifacts.md).

## References

- **[Orchestration Guide](references/orchestration-guide.md)** — State file format, resume protocol, inter-skill context passing, error recovery, stage skip protocol
- **[Preflight Tools](references/preflight-tools.md)** — CLI tool requirements, check commands, install instructions, and blocking rules
- **[Workflow Checklist](../shared-references/workflow-checklist.md)** — Canonical step reference: every step across all stages with presentation protocol and skip conditions
- **[Company Brain Schema](../shared-references/company-brain-schema.md)** — Company Brain file structure, templates, and completeness levels
- **[Stage Gates](references/stage-gates.md)** — Gate criteria, decision framework, and presentation format for each stage
- **[Completion Checklists](references/completion-checklists.md)** — Project-type checklists (website, SaaS, API, CLI, e-commerce, mobile, data pipeline) verified at Gate 3
- **[Acceptance Criteria Pattern](../shared-references/acceptance-criteria-pattern.md)** — The AC gate protocol used at every stage boundary
- **[Intake Contract](../shared-references/intake-contract.md)** — Scope disambiguation, archetype detection, question packs, ready-to-plan fields, and context-aware skip protocol
- **[Execution Plan Examples](references/execution-plan-examples.md)** — Full examples for targeted task, full pipeline, and resume plan formats
- **[Rationalization Resistance](references/rationalization-resistance.md)** — 14 core rules, rationalization table, and red flags
- **[Context Loading](references/context-loading.md)** — Context resolution order, domain-to-section mapping, brain update triggers, context-aware step presentation
- **[Autonomy and Delegation](references/autonomy-and-delegation.md)** — Progress updates, unattended runs and the Stop hook, when to stop for the AC, delegation and subagent limits, skills vs agents
- **[Agent Routing](references/agent-routing.md)** — Which agent to use for which task type, decision tree, parallel patterns, and skill-vs-agent distinction
- **[Domain Catalog](../pipeline/references/domain-catalog.md)** — All 23 domains and 65 skills available for orchestration
- **[Parallel Tracks](references/parallel-tracks.md)** — Cross-domain parallel work tracks during Stage 3
- **[Runbooks](../pipeline/references/runbooks.md)** — 19 project-type runbooks for pipeline pre-configuration
- **[Brain Update Protocol](../shared-references/brain-update-protocol.md)** — When and how to propose Company Brain updates during workflow runs
- **[Product Context Schema](../shared-references/product-context-schema.md)** — Outcome-level context that overrides Company Brain