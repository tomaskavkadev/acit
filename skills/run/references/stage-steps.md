# Stage Steps — run (Stages 1, 2, 5)

Stage 0 is in [protocol.md](protocol.md), Stage 3 in [build-loop.md](build-loop.md) and [post-build.md](post-build.md), Stage 4 in [gtm-stage.md](gtm-stage.md).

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
For criteria details: [references/stage-gates.md](stage-gates.md)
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
For criteria details: [references/stage-gates.md](stage-gates.md)
---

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

When the AC signals completion, follow the close-out procedure in [references/close-out.md](close-out.md).
