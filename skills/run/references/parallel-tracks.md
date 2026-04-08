# Parallel Build Tracks — Stage 3

## Purpose

Start non-blocking work from other domains during Stage 3 (Build) to reduce total pipeline time. While the Core Product track builds features sequentially through the per-feature loop, marketing strategy, ops hardening, and brand polish can progress independently on their own tracks.

Without parallel tracks, all non-build work waits until Stage 4 (GTM) or post-build steps. This creates a bottleneck: the team finishes building features, then starts marketing strategy from scratch, then starts operations hardening, then starts brand polish — each waiting for the previous. Parallel tracks let these workstreams overlap with the build, compressing the overall timeline.

---

## Track Overview

| Track | Purpose | Prerequisites | Skills/Agents | Sync Point |
|-------|---------|---------------|---------------|------------|
| **1. Core Product** | Build features sequentially (the critical path) | Stage 2 Arch Review gate passed | Per-feature loop skills (see [build-loop.md](build-loop.md)) | N/A — this IS the critical path |
| **2. Growth & Marketing Prep** | Develop marketing strategies and content plans while features are being built | Stage 1 completed (outcome, validation, KPIs exist), Stage 2 architecture underway or complete | `mk-strategy`, `seo-strategy`, `pb-strategy`, initial `mk-content` planning | Before Stage 4 GTM execution |
| **3. Quality & Operations** | Set up monitoring, alerting, and non-functional test plans while features are being built | Stage 2 `ops-setup` completed (CI/CD, Docker exist) | `ops-monitor`, `qa-test` (planning mode), `lc-check` (security review) | Before `ops-deploy staging` (step 3.13) |
| **4. Brand & Experience** | Refine design system and brand consistency while features are being built | `ds-system` completed for first feature (step 3.5 of first feature) | `ds-system` refinement, `ux-design` consistency review | Before final features are implemented |

---

## Track 1: Core Product (existing)

The per-feature build loop (steps 3.0–3.12) from [build-loop.md](build-loop.md). This is the critical path — all other tracks are secondary to it.

No changes to the existing loop. Features are built sequentially unless the AC explicitly requests parallel feature execution (see orchestration-guide.md, Stage 3 Feature Parallelization).

The Core Product track's progress determines when other tracks must sync. Other tracks cannot block Core Product — if a parallel track falls behind, Core Product continues and the sync point is deferred until both are ready.

---

## Track 2: Growth & Marketing Prep

### Prerequisites

- **Stage 1 completed** — outcome definition, market validation, KPIs, and pipeline design must exist. Marketing strategy without validated assumptions is wasted work.
- **Stage 2 architecture underway or complete** — the product's technical shape informs channel selection and positioning. Architecture does not need to be fully complete, but the system design and tech stack should be decided.

### Skills and Agents

| Skill | Agent(s) | What it produces |
|-------|----------|-----------------|
| `mk-strategy` | `content-strategist`, `channel-researcher`, `geo-researcher` | Channel plan — which channels to use, audience segmentation, budget allocation |
| `seo-strategy` | `keyword-researcher` | SEO plan — keyword clusters, content gap analysis, technical SEO requirements |
| `pb-strategy` | `content-strategist` | Brand positioning — differentiation thesis, messaging framework, competitive positioning |
| `mk-content` (planning mode only) | `content-strategist` | Content calendar — topics, formats, publication schedule. NOT final product copy. |

### What This Track Does NOT Include

- **Final product copy** — product copy (headings, CTAs, microcopy, documentation text) requires feature specs from the Core Product track. Copy is written during the per-feature loop at step 3.6 (`mk-content` in execution mode), not during this parallel track.
- **Landing page implementation** — landing pages need a built product to reference, screenshot, and link to. Implementation happens in Stage 4 GTM execution.
- **Campaign execution** — ads, email sequences, and outreach are execution activities that depend on the strategies this track produces. Execution happens in Stage 4 GTM Group 2 skills.

### Agents

| Agent | Role | Produces |
|-------|------|----------|
| `content-strategist` | Plans content strategy across channels, defines messaging framework | Content calendar, messaging guidelines |
| `keyword-researcher` | Identifies keyword opportunities, clusters, and competitive gaps | Keyword cluster map, priority ranking |
| `channel-researcher` | Evaluates channel effectiveness for the target ICP | Channel scorecard, recommended mix |
| `geo-researcher` | Assesses geographic market opportunities and localization needs | Geo-market analysis, localization priorities |

### Sync Point

Growth & Marketing Prep must converge with Core Product **before Stage 4 GTM execution begins**. The strategies produced by this track feed directly into GTM Group 2 execution skills:

- `channel-plan.md` → informs `mk-content` execution, `mk-email`, `sl-outreach`
- `seo-plan.md` → informs `seo-audit`, `mk-content` SEO optimization
- `content-calendar.md` → schedules `mk-content`, `pb-post` execution
- `brand-positioning.md` → informs `pb-strategy` refinement, all customer-facing copy

At the sync point, this track produces a Phase Gate Handoff (see [handoff-protocol.md](../../shared-references/handoff-protocol.md)) documenting all strategy artifacts, open items, and readiness for GTM execution.

### Output Artifacts

| Artifact | Location | Purpose |
|----------|----------|---------|
| `channel-plan.md` | `.acit/outcomes/<slug>/` | Channel selection, audience segments, budget allocation |
| `seo-plan.md` | `.acit/outcomes/<slug>/` | Keyword clusters, content gaps, technical SEO checklist |
| `content-calendar.md` | `.acit/outcomes/<slug>/` | Publication schedule, topics, formats, ownership |
| `brand-positioning.md` | `.acit/outcomes/<slug>/` | Differentiation thesis, messaging framework, competitive positioning map |

---

## Track 3: Quality & Operations

### Prerequisites

- **Stage 2 `ops-setup` completed** — CI/CD pipeline, Docker configuration, and basic infrastructure must exist. Monitoring and alerting build on top of the ops foundation. Deploying monitoring before CI/CD is ready creates orphaned infrastructure.

### Skills and Agents

| Skill | Agent(s) | What it produces |
|-------|----------|-----------------|
| `ops-monitor` | `monitoring-agent`, `infrastructure-planner` | Monitoring dashboards, alerting rules, health check endpoints |
| `qa-test` (planning mode) | `non-functional-tester` (planning mode) | Non-functional test plan — performance benchmarks, load test scenarios, security test cases |
| `lc-check` (security review) | `cicd-agent` | Security review checklist — dependency audit, secrets scanning, access controls |

### What This Track Produces

- **Monitoring dashboards** — application metrics, infrastructure metrics, business metrics visualization
- **Alerting rules** — threshold-based alerts, anomaly detection rules, escalation policies, on-call routing
- **Non-functional test plan** — performance benchmarks (p50/p95/p99 latency targets), load test scenarios (expected concurrent users, spike patterns), security test cases (OWASP top 10 coverage)
- **Security review checklist** — dependency vulnerability scan, secrets exposure check, access control audit, data handling review

### Agents

| Agent | Role | Produces |
|-------|------|----------|
| `monitoring-agent` | Sets up observability stack — dashboards, metrics collection, log aggregation | Dashboard configs, metric definitions |
| `non-functional-tester` (planning mode) | Designs performance and security test plans without executing them | Test plan document, benchmark targets |
| `cicd-agent` | Reviews CI/CD pipeline security, dependency scanning, secrets management | Security review findings, pipeline hardening recommendations |
| `infrastructure-planner` | Plans infrastructure scaling, redundancy, and disaster recovery | Infrastructure plan, capacity estimates |

### Sync Point

Quality & Operations must converge with Core Product **before `ops-deploy staging` (step 3.13)**. Specifically:

- **Monitoring and alerting** must be ready before staging deployment so the deployment can be observed
- **Non-functional test plans** must be ready before `qa-test` execution so non-functional tests can run alongside functional tests
- **Security review** must be complete before production deployment (step 3.16)

At the sync point, this track produces a Phase Gate Handoff documenting monitoring readiness, test plan coverage, and security review status.

### Output Artifacts

| Artifact | Location | Purpose |
|----------|----------|---------|
| Monitoring dashboards | Infrastructure configs / `.acit/outcomes/<slug>/ops/` | Application and infrastructure observability |
| Alerting rules | Infrastructure configs / `.acit/outcomes/<slug>/ops/` | Threshold alerts, anomaly detection, escalation policies |
| Non-functional test plan | `.acit/outcomes/<slug>/` | Performance benchmarks, load scenarios, security test cases |
| Security review checklist | `.acit/outcomes/<slug>/` | Dependency audit, secrets scan, access control review |

---

## Track 4: Brand & Experience

### Prerequisites

- **`ds-system` completed for first feature** (step 3.5 of first feature) — the design system must exist before it can be refined. This track extends the initial design system with additional components, consistency rules, and brand compliance checks.

### Skills and Agents

| Skill | Agent(s) | What it produces |
|-------|----------|-----------------|
| `ds-system` refinement | `design-consistency-auditor` | Additional component specs, extended design tokens, pattern library |
| Brand guide finalization | `design-consistency-auditor` | Complete brand compliance checklist, usage guidelines |
| `ux-design` consistency review | `web-design-reviewer` | Cross-feature UX consistency audit, interaction pattern alignment |

### What This Track Produces

- **Complete design system** — extended beyond the initial first-feature tokens to cover all anticipated components, states, and responsive breakpoints
- **Brand compliance checklist** — rules for logo usage, color application, typography hierarchy, spacing consistency, tone of voice alignment with visual identity
- **Experience review prep doc** — pre-populates the experience review (step 3.14) with identified consistency issues, cross-feature flow analysis, and brand alignment assessment

### Agents

| Agent | Role | Produces |
|-------|------|----------|
| `design-consistency-auditor` | Audits design system coverage, identifies gaps, verifies brand compliance | Consistency report, missing component list, brand compliance checklist |
| `web-design-reviewer` | Reviews cross-feature UX consistency — navigation patterns, interaction models, visual hierarchy | UX consistency audit, interaction pattern catalog |

### Sync Point

Brand & Experience must converge with Core Product **before final features are implemented**. Specifically:

- **Design tokens and component specs** must be finalized before the last features in the build queue are implemented, so they use the complete design system rather than the initial minimal version
- **Experience review inputs** feed into step 3.14 (Experience review), providing a head start on identifying consistency issues before the formal review

At the sync point, this track produces a Phase Gate Handoff documenting design system completeness, brand compliance status, and experience review findings.

### Output Artifacts

| Artifact | Location | Purpose |
|----------|----------|---------|
| Complete design system | `.acit/outcomes/<slug>/design/` | Extended tokens, component specs, pattern library |
| Brand compliance checklist | `.acit/outcomes/<slug>/` | Brand usage rules, compliance verification criteria |
| Experience review prep doc | `.acit/outcomes/<slug>/` | Pre-populated findings for step 3.14 experience review |

---

## Track Activation Rules

The orchestrator presents the parallel tracks to the AC at the start of Stage 3, after the Arch Review gate is passed and before the first feature enters the build loop.

### Presentation Format

```
PARALLEL TRACKS — Stage 3

While features are being built on the Core Product track, these additional tracks
can start non-blocking work from other domains:

Track 2: Growth & Marketing Prep
  - Channel planning, SEO strategy, brand positioning, content calendar
  - Prerequisites: MET (Stage 1 complete, Stage 2 architecture done)
  - Estimated effort: M

Track 3: Quality & Operations
  - Monitoring setup, non-functional test planning, security review
  - Prerequisites: MET (ops-setup complete)
  - Estimated effort: S

Track 4: Brand & Experience
  - Design system refinement, brand guide, UX consistency review
  - Prerequisites: NOT YET MET (ds-system not yet completed — activates after first feature step 3.5)
  - Estimated effort: S

Activate all, some, or none?
```

### Rules

1. **AC approval required** — each track requires explicit AC approval to activate. The orchestrator does not activate tracks silently.
2. **Prerequisites are hard gates** — a track cannot start until its prerequisites are met. Track 4 (Brand & Experience) cannot start until `ds-system` completes for the first feature, even if the AC activates it early.
3. **Activation is optional** — the AC can activate all tracks, some tracks, or none. Running only the Core Product track is the default behavior (no parallel tracks).
4. **Activation is reversible** — the AC can pause or cancel an activated track at any time. Paused tracks retain their progress.
5. **Prerequisite status is dynamic** — the orchestrator re-checks prerequisites when the AC asks to activate a track. A track that was "NOT YET MET" at Stage 3 start may become activatable later.

---

## Track Status Tracking

Track progress is recorded in the `orchestrator-state.md` file under a dedicated section within Stage 3:

```markdown
### Parallel Tracks (Stage 3)
- Core Product: [tracks feature build loop progress]
- Growth & Marketing Prep: not started | in-progress | synced
- Quality & Operations: not started | in-progress | synced
- Brand & Experience: not started | in-progress | synced
```

### Status Values

| Status | Meaning |
|--------|---------|
| `not started` | Track not activated or prerequisites not met |
| `in-progress` | Track activated and work is underway |
| `synced` | Track completed its work and produced its sync point handoff |
| `paused` | Track was activated but AC requested a pause |
| `skipped` | AC explicitly declined this track |

### Update Rules

- Update track status immediately when a track is activated, paused, or completes
- Track status updates follow the same Brain Sync rules as all other state file updates (see orchestration-guide.md)
- When a track moves to `synced`, record the sync date: `Growth & Marketing Prep: synced 2026-03-20`

---

## Sync Point Protocol

Sync points are where parallel tracks converge with the Core Product track. Each sync point is a formal checkpoint where the orchestrator verifies that the parallel track's outputs are ready before the critical path proceeds past the dependency point.

### How Sync Points Work

1. **Orchestrator identifies the approaching sync point** — when Core Product reaches a step that depends on a parallel track's output (e.g., approaching step 3.13 which depends on Track 3 monitoring readiness), the orchestrator checks the track's status.

2. **If the track is `synced`** — the handoff report is available, proceed past the sync point.

3. **If the track is `in-progress`** — the orchestrator presents the situation to the AC:
   ```
   SYNC POINT — Quality & Operations

   Core Product is approaching ops-deploy staging (step 3.13), which depends on
   Track 3 (Quality & Operations) being complete.

   Track 3 status: in-progress
   Remaining work: alerting rules configuration

   Options:
   1. Wait for Track 3 to complete (estimated: 1 session)
   2. Proceed without Track 3 outputs (deploy without monitoring — risk: blind deployment)
   3. Proceed with partial Track 3 outputs (deploy with dashboards but without alerting)

   Your decision?
   ```

4. **If the track is `not started`** — the dependency was never activated. The orchestrator notes the gap and asks the AC whether to proceed without it or activate and complete the track now.

### Handoff at Sync Points

Each track produces a **Phase Gate Handoff** (Template 5 from [handoff-protocol.md](../../shared-references/handoff-protocol.md)) at its sync point. The handoff documents:

- **Stage Completed** — the track name and scope of work done
- **Artifacts Produced** — all output artifacts with paths and summaries
- **Open Items Carried Forward** — anything incomplete or deferred
- **Gate Verdict** — APPROVED (track work is complete and ready) or REVISED (track work is partial, proceed with noted gaps)

The Phase Gate Handoff is recorded in the orchestrator state and referenced by downstream skills that consume the track's outputs.

---

## Worked Example

A SaaS analytics dashboard project with 3 features. The AC activates all parallel tracks at the start of Stage 3.

### Track Activation

```
AC: "Activate all tracks."

Orchestrator records:
### Parallel Tracks (Stage 3)
- Core Product: Feature 1 (Data Connector Pipeline) — de-brainstorm
- Growth & Marketing Prep: in-progress (prerequisite met: Stage 1 + Stage 2 complete)
- Quality & Operations: in-progress (prerequisite met: ops-setup complete)
- Brand & Experience: not started (prerequisite not met: ds-system not yet completed)
```

### Timeline Visualization

```
Week 1-2: Core Product (Feature 1: Data Connector Pipeline)
          + Quality & Operations (monitoring dashboards, alerting rules setup)
          + Growth & Marketing Prep (mk-strategy: channel planning)
          |
          | ds-system completes for Feature 1 (step 3.5) →
          | Brand & Experience activates (design system refinement begins)

Week 2-3: Core Product (Feature 2: Interactive Dashboard)
          + Growth & Marketing Prep (seo-strategy, pb-strategy, content calendar)
          + Brand & Experience (additional component specs, brand guide)
          + Quality & Operations (non-functional test plan, security review)

Week 3-4: Core Product (Feature 3: Real-Time Alerts)
          + Brand & Experience (UX consistency review, experience review prep)
          |
          | Track 3 syncs → monitoring ready for staging deploy
          | Track 2 syncs → strategies ready for GTM
          | Track 4 syncs → design system complete, experience review inputs ready

Week 4:   Sync → ops-deploy staging (3.13) → Experience review (3.14) →
          AC staging approval (3.15) → ops-deploy production (3.16) →
          GATE: Launch Ready (3.18) → Stage 4 GTM
```

### Track Progress Over Time

**End of Week 1:**
```markdown
### Parallel Tracks (Stage 3)
- Core Product: Feature 1 — de-implement in-progress
- Growth & Marketing Prep: in-progress (mk-strategy: channel plan drafted)
- Quality & Operations: in-progress (ops-monitor: dashboards configured)
- Brand & Experience: not started (waiting for ds-system completion)
```

**End of Week 2:**
```markdown
### Parallel Tracks (Stage 3)
- Core Product: Feature 2 — ux-design in-progress
- Growth & Marketing Prep: in-progress (seo-strategy complete, pb-strategy in-progress)
- Quality & Operations: in-progress (non-functional test plan drafted)
- Brand & Experience: in-progress (additional component specs in-progress)
```

**End of Week 3:**
```markdown
### Parallel Tracks (Stage 3)
- Core Product: Feature 3 — de-implement in-progress
- Growth & Marketing Prep: synced 2026-03-18 (all strategies complete)
- Quality & Operations: synced 2026-03-19 (monitoring ready, test plan ready)
- Brand & Experience: in-progress (UX consistency review in-progress)
```

**Week 4 (pre-deploy):**
```markdown
### Parallel Tracks (Stage 3)
- Core Product: Feature 3 — qa-test complete
- Growth & Marketing Prep: synced 2026-03-18
- Quality & Operations: synced 2026-03-19
- Brand & Experience: synced 2026-03-21 (experience review prep complete)
```

### Sync Point Handoff Example (Track 3)

```
HANDOFF REPORT

Handoff Type: Phase Gate
Source: Quality & Operations track
Target: Core Product track (ops-deploy staging)

Verdict: PASS
Confidence: 92%

Findings:
Monitoring infrastructure is configured and tested. Non-functional test plan
covers performance, load, and security dimensions. Security review identified
2 LOW-severity items (documented, non-blocking).

Stage Completed: Quality & Operations parallel track

Gate Summary:
  Key Findings:
  - Application dashboards configured: API latency, error rates, throughput
  - Infrastructure dashboards configured: CPU, memory, disk, network
  - Alerting rules: 12 rules covering critical paths with PagerDuty integration
  - Non-functional test plan: 8 performance scenarios, 3 load scenarios, OWASP top 10

  Risks:
  - Load testing requires staging environment (cannot validate until after deploy)

  Metrics:
  | Metric | Value | Target | Status |
  |--------|-------|--------|--------|
  | Dashboard coverage | 100% | 100% | MET |
  | Alert rule coverage | 12/12 critical paths | All critical paths | MET |
  | Security review items | 2 LOW | 0 CRITICAL/HIGH | MET |

Gate Verdict: APPROVED

Artifacts Produced:
| Name | Path | Summary |
|------|------|---------|
| Monitoring config | .acit/outcomes/20260301-metricflow/ops/monitoring.yaml | Dashboard and metric definitions |
| Alerting rules | .acit/outcomes/20260301-metricflow/ops/alerts.yaml | 12 threshold-based alert rules |
| Non-functional test plan | .acit/outcomes/20260301-metricflow/nft-plan.md | Performance, load, and security test cases |
| Security review | .acit/outcomes/20260301-metricflow/security-review.md | Dependency audit, secrets scan, access review |

Open Items Carried Forward:
- Load test execution deferred to staging (requires deployed environment)

Timestamp: 2026-03-19T16:00:00Z
```

---

## Anti-Patterns

| Anti-Pattern | Problem | Fix |
|---|---|---|
| **Starting marketing copy before feature specs exist** | Product copy requires feature specs (FRs, ACs, UX wireframes) from the Core Product track. Writing copy without specs produces content that does not match the built product and must be rewritten. | Track 2 produces strategy and planning artifacts only. Final product copy is written at step 3.6 (`mk-content`) within the per-feature loop, after `pm-spec` and `ux-design` complete. |
| **Deploying monitoring before CI/CD is ready** | Monitoring infrastructure without a CI/CD pipeline creates orphaned configs that cannot be deployed, updated, or version-controlled alongside the application. | Track 3 prerequisite enforces `ops-setup` completion before activation. No monitoring work starts until CI/CD and Docker exist. |
| **Running brand polish before design system exists** | Brand refinement without an initial design system has nothing to refine — it produces abstract guidelines with no concrete tokens or components to anchor them. | Track 4 prerequisite enforces `ds-system` completion for the first feature before activation. The track extends an existing system, not creating one from scratch. |
| **Ignoring sync points** | Proceeding past a sync-dependent step without checking the parallel track's status creates gaps — deploying without monitoring, launching GTM without strategies, implementing final features without the complete design system. | The orchestrator checks track status at every sync point and presents options to the AC. No silent bypass of sync dependencies. |
| **Treating parallel tracks as blocking** | Waiting for a parallel track to complete before continuing Core Product work defeats the purpose. Parallel tracks are non-blocking by design. | Core Product never waits for parallel tracks. If a parallel track is behind at a sync point, the AC decides: wait, proceed without, or proceed with partial outputs. |
| **Activating all tracks without considering capacity** | Running 4 tracks simultaneously may exceed the team's or the AI's effective capacity, producing shallow work across all tracks instead of quality work on fewer. | The orchestrator presents each track with effort estimates. The AC can activate all, some, or none based on available capacity and priorities. |
| **Skipping the handoff at sync points** | Parallel track outputs without a formal handoff report are unverified — downstream skills may consume incomplete or inconsistent artifacts. | Every sync point requires a Phase Gate Handoff from the parallel track. No sync without a handoff report. |
| **Running track work out of prerequisite order** | Starting Quality & Operations work before ops-setup, or Brand & Experience before ds-system, produces artifacts built on assumptions instead of the actual infrastructure or design foundation. | Prerequisites are hard gates checked by the orchestrator. Even with AC activation, a track does not start until its prerequisites are verified met. |
