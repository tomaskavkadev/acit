---
name: run
description: >
  Use when the user wants to start a new project from an idea, resume an in-progress
  project, or needs end-to-end orchestration from validation through build to launch.
  Also use when the user says "let's build", "start a project", "where were we",
  or "what's next". Triggers on /acit:run <idea> or /acit:run to resume.
disable-model-invocation: true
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

These are non-negotiable rules for the entire AC workflow.

### 1. NEVER ASSUME — Always Ask

Do not assume anything about the AC's intent, preferences, or decisions. Ask until you have all answers. This is the most important constraint in the entire workflow.

**What this means:**
- Every request goes through disambiguation — no request is "clear enough" to skip. See [../shared-references/intake-contract.md](../shared-references/intake-contract.md).
- Every archetype dimension must be covered — answered, asked, or explicitly waived. Asking 3-4 shallow questions when the archetype has 7 dimensions does NOT satisfy the contract.
- Answers must work together — after gathering all answers, run coherence validation. Contradictory answers are blocking ambiguities. See the Coherence Validation section in the intake contract.
- Answers must align with Company Brain — check against personas, priorities, and red-lines. Mismatches must be surfaced.
- If you are about to make a decision the AC hasn't explicitly approved, STOP and ask. The cost of asking is low; the cost of building the wrong thing is high.
- Silence is not consent — gates require explicit approval.
- Each decision is independent — a prior skip does NOT imply a future skip. Ask every time.

### 2. Atomic Task Tracking

Every piece of work must be decomposed into atomic tasks before execution. Tasks are:

- **Tracked in `.acit/outcomes/<YYYYMMDD-slug>/tasks.md`** — persisted in repo
- **Identified by date-slug** — supports parallel projects
- **Atomic** — each task can be verified, committed, and tracked independently
- **Never bundled** — "implement feature X" is NOT a task. "Add login form component", "Wire up auth API endpoint", "Write login form tests" ARE tasks.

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

Every skill that produces files must verify its output before reporting completion. The verification method depends on the output type:

- **UI files (HTML, CSS, JSX, TSX, Vue, Svelte, Astro)** — browser verification with `agent-browser` is REQUIRED, not optional. Take screenshots and confirm visual correctness.
- **Config files (build config, deploy config, env)** — run the relevant build/start command and confirm success.
- **Content files (copy, documentation)** — read back the written content and confirm it matches the approved copy.
- **Asset references (fonts, images, icons)** — verify every referenced file exists on disk before committing.

This is not "supplement" or "recommended." It is a hard requirement. A skill that writes a CSS file referencing `fonts/MuseoSansRounded.woff2` without that file existing on disk is in violation of this constraint.

See [references/verify-what-you-write.md](references/verify-what-you-write.md) for the full protocol.

### 7. Pipeline Runs Until Done

The orchestrator does not stop mid-pipeline unless:
- The AC explicitly requests a pause
- An unresolvable blocker prevents progress (and the AC is informed)
- A gate requires AC decision and the AC has not responded

"All features built" is NOT a stopping point. The pipeline continues through post-build steps (3.13-3.18), staging deployment, experience review, and production deployment. If the orchestrator finds itself about to present a completion message while post-build steps remain, STOP — continue the pipeline.

**Completion proof gate:** Before presenting ANY stage gate (especially Gate 3: Launch Ready), run `/acit:de-verify` on all completed work. The gate CANNOT be presented until de-verify returns PASS. If de-verify returns FAIL, address every gap before presenting the gate.

**Browser verification is non-negotiable:** For any project with user-facing output, `de-verify` MUST include browser verification with `agent-browser`. "Build passes" is not evidence of visual correctness — screenshots of every page on desktop and mobile are required evidence.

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

**Runs before any execution for ALL modes — new projects, resumes, and targeted tasks.**

Before doing any work, the orchestrator MUST present a high-level execution plan to the AC and get approval. Enter Plan mode (`EnterPlanMode`) to draft the plan, then present it.

### Why Plan First

Without a plan, the orchestrator picks skills and agents based on assumptions. The AC cannot correct course after execution starts — wrong agent selection, unnecessary stages, or missed shortcuts are only visible in hindsight. Planning costs minutes; wrong execution costs hours.

This planning-first principle extends to the feature level: for M/L/XL features, the `workflow-architect` agent maps all system paths before implementation begins (step 3.2a in the build loop). No code is written until the path map is reviewed and approved.

### Planning Protocol

0. **Quick size check (before anything else):**
   If the request is obviously XS/S scale (single file change, typo fix, config tweak, CSS value change, simple known-scope bug fix), redirect immediately:
   "This looks like a quick task. Use `/acit:triage <task>` for the fast path — it handles XS/S tasks without full pipeline overhead."
   Only redirect if unambiguously small. If uncertain about scope, proceed to step 1.

1. **Classify the request:**
   - **Full pipeline** — the AC described a product idea → standard Stage 0-5 flow
   - **Targeted task** — the AC described a specific task (e.g., "check visual parity", "run QA on feature X", "review this PR") → skip the full pipeline, plan a focused execution
   - **Resume** — continuing an existing project → load state, identify next steps, plan the upcoming work session

1a. **Scope Disambiguation (ALWAYS — every request):**

   **Disambiguation is always mandatory.** No request is "clear enough" to skip. Even concrete-sounding requests carry hidden decisions about audience, quality bar, constraints, and success criteria.

   For the full disambiguation contract, archetype definitions, question packs, coherence validation, and blocking-ambiguity rules, see [../shared-references/intake-contract.md](../shared-references/intake-contract.md).

   **How it works:**
   1. Resolve the request archetype (website, app, backend, content, analytics, or general) using signal keywords
   2. Check all archetype dimensions — every dimension must be addressed (answered, asked, or explicitly waived)
   3. For concrete requests that already answer all dimensions: run a **confirmation pass** (present extracted answers, AC confirms)
   4. For ambiguous requests: ask archetype-aware questions for each missing dimension
   5. Record disambiguation results in the Execution Plan under a **Scope** section

   **Minimum ready-to-plan threshold:** All 7 ready-to-plan fields must be resolved. No execution plan without them.

   **If the request is user-facing or public-web**, ensure explicit discussion of UX expectations, content/copy, SEO intent, and measurement.

1a-ii. **Coherence Validation (after disambiguation):**

   After all answers are gathered, cross-validate them before proceeding to planning. See the Coherence Validation section in [../shared-references/intake-contract.md](../shared-references/intake-contract.md).

   - Do answers contradict each other?
   - Do answers contradict Company Brain (personas, priorities, red-lines)?
   - Are scope + success criteria + constraints mutually achievable?
   - Does the timeline support the scope?

   **Output:** `COHERENCE CHECK: PASS | FAIL (N conflicts)`. If FAIL, surface each conflict and resolve before planning.

1c. **Stage 0 Sparring** (Full Pipeline and M+ Targeted Tasks):

   Before selecting skills, run the planning sparring protocol: decompose the request into typed atoms, audit existing work, check for simpler paths, surface hard constraints, and identify critical unknowns. Output a SPARRING SUMMARY block. See [../shared-references/planning-sparring.md](../shared-references/planning-sparring.md).

   Skip for Resume classification or XS/S Targeted Tasks with unambiguous scope.

2. **Select skills and agents** — consult [references/agent-routing.md](references/agent-routing.md) to match the task to the right agents. For each planned step, identify:
   - Which skill orchestrates the work
   - Which agent(s) will be spawned (by `subagent_type` name from the `agents/` directory)
   - Whether agents can run in parallel or must be sequential
   - What context each agent needs

3. **Present the plan to the AC:**

```
EXECUTION PLAN

Request: <1-sentence summary of what the AC asked for>
Classification: Full Pipeline | Targeted Task | Resume

Scope (if EP.1a ran):
- Archetype: <detected archetype>
- Primary goal: <from disambiguation>
- Key constraints: <from disambiguation>
- Quality bar: <domain-specific quality concerns>
- Unresolved: <any explicitly waived inputs, or "none">

Steps:
1. <Step description>
   - Skill: <skill name or "direct">
   - Agent(s): <agent subagent_type name(s)>
   - Parallel: yes/no
2. <Step description>
   ...

Estimated scope: <XS/S/M/L — how much work this involves>

Adjust or approve?
```

4. **Wait for AC approval** — the AC may:
   - **Approve** — proceed with the plan as presented
   - **Adjust** — swap agents, add/remove steps, change parallelism, change scope
   - **Reject** — start over with a different approach

5. **Write the approved plan to disk (MANDATORY before execution):**

   After AC approval, before calling `ExitPlanMode`, write the plan as a checklist to two persistent files:

   a. **`orchestrator-state.md` — Stage Progress** — map every approved plan step to the appropriate stage checklist entry with `- [ ] step — next`. This is the single source of truth for stage/skill progress.

   b. **`tasks.md` — Current Sprint** — decompose every approved step into atomic tasks with status `todo`. Every task that will be executed must have a row in `tasks.md` before work begins. No task may be executed unless it appears in this file. See [references/orchestration-guide.md](references/orchestration-guide.md) for the `tasks.md` template and status values.

   Update task status (`todo` → `in-progress` → `done`) immediately as each task starts and completes. Never leave a stale status.

6. **Exit Plan mode** (`ExitPlanMode`) and execute the approved plan.

### Targeted Task Planning

When the request is a specific task rather than a full product idea:

1. **Do NOT create a full outcome workspace** unless the AC explicitly wants pipeline tracking
2. **Identify the minimum skill/agent combination** that accomplishes the task
3. **Plan the execution** — which agents, what they receive as context, what they produce
4. **Present the plan** — focused and concise, no pipeline overhead

### Full Pipeline Planning

For new project ideas, consult [runbooks.md](../pipeline/references/runbooks.md) to match the idea to a project archetype. Use the matched runbook as a starting point for the plan. The plan must show pipeline stages with key skills highlighted per stage.

**The plan must NOT contain skill outputs.** The plan answers "which skills run in what order" — never "what those skills will produce." See Iron Law #8 in [references/rationalization-resistance.md](references/rationalization-resistance.md).

### Resume Planning

When resuming, the plan summarizes current state and proposes next actions.

For full examples of all three plan types (targeted task, full pipeline, resume), see [references/execution-plan-examples.md](references/execution-plan-examples.md).

---

## Workflow Overview

```
STAGE 0        STAGE 1        STAGE 2          STAGE 3                     STAGE 4          STAGE 5
RESEARCH  ->   VALIDATE  ->   ARCHITECT  ->    BUILD  ->                   GO TO MARKET ->  ITERATE
                                                                                              |
bp-validate outcome     pm-discovery     [per feature loop]           mk-strategy     cs-feedback
(landscape)    bp-metrics  ur-research      de-brainstorm                seo-strategy    bi-analyze
               fn-model    de-architecture  pm-spec                      mk-content      de-brainstorm
               pipeline    de-brainstorm    ux-design                    mk-email        de-implement
                              lc-check         bi-instrumentation           sl-funnel       checkpoint
                              ops-setup        ds-system                    sl-outreach     fn-track
                                                  mk-content (copy)           pb-strategy     bp-pivot?
                                                  de-implement                pb-post         retro
                                                  de-review
                                                  de-debug (if needed)
                                                  qa-test
                                                  experience-review
                                                  ops-deploy staging
                                                  ops-deploy production
               GATE:          GATE:              GATE:                        GATE:           LOOP
               Go/No-Go       Arch Review        Launch Ready                 GTM Ready
```

Each stage ends with a gate. You review and approve before moving forward.

---

## Step 0: Workspace Initialization

**Runs before anything else when `/acit:run <idea>` starts a new project.**

### Protocol

1. **Generate slug** — `YYYYMMDD-<kebab-case-idea>` (today's date, max 40 chars for slug)
2. **Create workspace directory** — `.acit/outcomes/<YYYYMMDD-slug>/`
3. **Create minimum files:**

| File | Content | Purpose |
|------|---------|---------|
| `metadata.json` | Outcome ID, status `"initializing"`, created date, owner `"AC"` | Machine-readable tracking |
| `outcome.md` | Placeholder with idea description | Will be populated by `outcome` |
| `orchestrator-state.md` | Initialized template from orchestration guide | Stage tracking and decisions |
| `tasks.md` | Empty task tracker with headers | Atomic task tracking |

4. **Company Brain check (REQUIRED — step P.3)** — Check if `.acit/company-brain/` exists and has at least **Good** completeness (all 5 core files: vision, mission, personas, priorities, red-lines):
   - **If Good or above:** Proceed. Load Company Brain context for the outcome.
   - **If below Good (missing core files):** This is a hard gate — workflow cannot proceed.
     Present: "Company Brain is incomplete ([N]/5 core files). Missing: [list]. This is required — every skill needs strategic context to operate correctly. Setting up now..."
     Invoke `/acit:context` to fill the gaps. Return here after context completes.
   - **If empty or missing:** Present: "Company Brain does not exist. This is required before any workflow can proceed. Setting up now..."
     Invoke `/acit:context`. Return here after context completes.
   - **No skip option.** If the AC attempts to skip, explain: "Company Brain is required, not optional. Without it, skills operate without strategic grounding — they cannot check alignment, validate against personas, respect red-lines, or use your brand context. This takes 15-20 minutes and prevents hours of misaligned work."
   - **After Company Brain reaches Good:** Also surface brand manual availability: "Core context is set. Brand Manual sections (voice, visual identity, etc.) are optional but enhance content, design, and marketing skills. Set up now with /acit:context, or add later."

5. **Confirm with AC** — "Workspace initialized at `.acit/outcomes/<slug>/`. Ready to proceed?"
## Stage 0: Research

**Goal:** Understand the landscape before defining the outcome. Research first, decide second.

See [references/protocol.md](references/protocol.md) for stage steps and details.

**Why research first:** Without landscape research, the outcome definition is based on assumptions. The AC might define a metric that's impossible, pick a scope that already exists, or miss a critical competitor. 5 minutes of research prevents hours of wasted build time.

---

## Stage 1: Validate

**Goal:** Determine if this idea is worth building. The outcome definition is now informed by Stage 0 research.

| Step | Skill | Mode | What happens |
|------|-------|------|-------------|
| 1.1 | `outcome` | Present | "Next: Outcome Definition — defines a measurable outcome from your idea, informed by Stage 0 research. Proceed or skip?" |
| 1.2 | `bp-validate` | Present | "Next: Full Market Validation — TAM/SAM/SOM, deep competitor analysis, ICP profiling. Recommended for any product with external users. Proceed or skip?" |
| 1.3 | `bp-metrics` | Present | "Next: KPI Definition — defines 3-5 KPIs with benchmarks and tracking plan. Proceed or skip?" |
| 1.4 | `fn-model` | Present | "Next: Unit Economics — CAC, LTV, runway, break-even analysis. Recommended for revenue-generating products. Proceed or skip?" |
| 1.5 | `pipeline` | Present | "Next: Execution Pipeline — designs the cross-domain execution plan for all remaining stages. Proceed or skip?" |
| 1.6 | **GATE** | AC Approval | Present validation summary. "Go, Pivot (/acit:bp-pivot), or Stop?" |
**Gate: Go/No-Go** — Present validation summary. AC decides: Go, Pivot (/acit:bp-pivot), or Stop.
For criteria details: [references/stage-gates.md](references/stage-gates.md)
---

## Stage 2: Architect

**Goal:** Design the system before building it.

| Step | Skill | Mode | What happens |
|------|-------|------|-------------|
| 2.1 | `pm-discovery` | Present | "Next: Problem Framing — frames the problem space, produces initiative brief with stakeholders, constraints, and success metrics. Recommended for user-facing products. Proceed or skip?" |
| 2.2 | `ur-research` | Present | "Next: User Research — designs interview scripts, surveys, usability tests. Recommended for outcomes with user engagement/conversion metrics. Skipping means design decisions will be based on assumptions. Proceed or skip?" |
| 2.3 | `de-architecture` | Present | "Next: Architecture — tech stack selection, system design, ADRs. Proceed or skip?" |
| 2.4 | `de-brainstorm` | Present | "Next: Requirements Brainstorm — requirements gathering for the first feature. Proceed or skip?" |
| 2.5 | `lc-check` | Present | "Next: Legal/Compliance Check — GDPR, data handling, licensing, regulatory compliance. Recommended when handling user data or third-party integrations. Proceed or skip?" |
| 2.6 | `ops-setup` | Present | "Next: Ops Setup — CI/CD, Docker, monitoring, secrets management. Recommended for production deployments. Proceed or skip?" |
| 2.7 | **GATE** | AC Approval | Present architecture review. "Approve and proceed to build?" |
**Gate: Arch Review** — Present architecture review. AC decides: Approve and proceed to build, or Revise.
For criteria details: [references/stage-gates.md](references/stage-gates.md)
---

## Stage 3: Build

**Goal:** Implement all features, deploy to production.

For the per-feature build loop details, see [references/build-loop.md](references/build-loop.md).

For scale-based routing rules, see [references/scale-routing.md](references/scale-routing.md).

For post-build steps (deploy, experience review, completion checklist), see [references/post-build.md](references/post-build.md).

## Stage 4: Go to Market

See [references/gtm-stage.md](references/gtm-stage.md) for GTM skills menu and gate criteria.

## Stage 5: Iterate

**Goal:** Continuous improvement loop, ending with a conscious close-out.

| Step | Skill | Mode | What happens |
|------|-------|------|-------------|
| 5.1 | `cs-feedback` | Present | "Next: Customer Feedback — analyzes user feedback, detects churn signals. Proceed or skip?" |
| 5.2 | `bi-analyze` | Present | "Next: Product Analytics — post-launch learning, usage analysis. Proceed or skip?" |
| 5.3 | — | AC Decision | "What should we improve?" — capture feature ideas |
| 5.4 | — | Loop | Return to Stage 3 for each improvement |
| 5.5 | `checkpoint` | Present (periodic) | "Next: Progress Checkpoint — report on progress vs targets. Proceed or skip?" |
| 5.6 | `fn-track` | Present (periodic) | "Next: Financial Tracking — actuals vs projections. Proceed or skip?" |
| 5.7 | `bp-pivot` | Present (when AC triggers) | "Next: Pivot Assessment — evaluate whether to pivot, persevere, or stop. Proceed or skip?" |
| 5.8 | `retro` | Present (on completion) | "Next: Retrospective — extract playbooks and anti-patterns to `.acit/knowledge/`. Proceed or skip?" |
| 5.9 | — | Close Outcome | When the AC signals completion: close out the outcome (see below) |
No gate — continuous loop until the AC decides this outcome is done.

### Outcome Close-Out (Step 5.9)

When the AC signals completion, follow the close-out procedure in [references/close-out.md](references/close-out.md).

---

## Persistent State & Resume

All progress is saved in `.acit/outcomes/<outcome>/orchestrator-state.md` so you can stop anytime and resume with `/acit:run`. For state file format, update protocol, and resume logic, read [references/orchestration-guide.md](references/orchestration-guide.md).

---

## Context Loading & Knowledge

Before invoking any skill, load relevant Company Brain and Product Context sections. Before each stage, consult `.acit/knowledge/playbooks/` and `.acit/knowledge/patterns/`. After every skill completion, check for Brain update triggers.

For the full context loading protocol (resolution order, domain-to-section mapping, brain update triggers, context-aware step presentation), see [references/context-loading.md](references/context-loading.md).

**Phase transitions:** After every completed step, show what changed and what's next. After every gate, state the verdict and which stage is unlocked. On resume, state current stage, last completed step, and next pending step. Use [../shared-references/workflow-protocol.md](../shared-references/workflow-protocol.md).

---

## Rationalization Resistance

Read [references/rationalization-resistance.md](references/rationalization-resistance.md) for the complete list of 14 iron laws, rationalization patterns, and red flags. Key principles:

- NEVER skip a gate, assume a step is unnecessary, or batch skip decisions
- NEVER skip the Execution Plan or present it while blocking ambiguities remain
- NEVER use a skill name as an agent subagent_type — check [references/agent-routing.md](references/agent-routing.md)
- NEVER include skill outputs in the execution plan
- NEVER proceed with incoherent answers or skip Company Brain setup
- NEVER claim completion without verification evidence
- NEVER present a stage gate without `/acit:de-verify` PASS — run de-verify first, fix gaps, then present
- NEVER skip browser verification for user-facing projects — "build compiles" is not "output renders correctly"
- NEVER begin execution without writing the plan checklist to disk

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

| Artifact | Location | Created By | Consumed By |
|----------|----------|------------|-------------|
| `orchestrator-state.md` | `.acit/outcomes/<slug>/` | run (this skill) | run (resume), status, checkpoint |
| `metadata.json` | `.acit/outcomes/<slug>/` | outcome | run, status, checkpoint, retro |
| `outcome.md` | `.acit/outcomes/<slug>/` | outcome | All downstream skills |
| `tasks.md` | `.acit/outcomes/<slug>/` | run (this skill) | run (resume), status, checkpoint, all skills |
| `pipeline.md` | `.acit/outcomes/<slug>/` | pipeline | run (stage sequencing) |
| Decisions log | Inside `orchestrator-state.md` | run | checkpoint, retro |
| Features list | Inside `orchestrator-state.md` | run | checkpoint |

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
- **[Rationalization Resistance](references/rationalization-resistance.md)** — 14 iron laws, rationalization table, and red flags
- **[Context Loading](references/context-loading.md)** — Context resolution order, domain-to-section mapping, brain update triggers, context-aware step presentation
- **[Agent Routing](references/agent-routing.md)** — Which agent to use for which task type, decision tree, parallel patterns, and skill-vs-agent distinction
- **[Domain Catalog](../pipeline/references/domain-catalog.md)** — All 23 domains and 65 skills available for orchestration
- **[Parallel Tracks](references/parallel-tracks.md)** — Cross-domain parallel work tracks during Stage 3
- **[Runbooks](../pipeline/references/runbooks.md)** — 19 project-type runbooks for pipeline pre-configuration
- **[Brain Update Protocol](../shared-references/brain-update-protocol.md)** — When and how to propose Company Brain updates during workflow runs
- **[Product Context Schema](../shared-references/product-context-schema.md)** — Outcome-level context that overrides Company Brain
