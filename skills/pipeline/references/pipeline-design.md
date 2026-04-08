# Pipeline Design Patterns

## Table of Contents

1. [Multi-Stage Execution Plans](#multi-stage-execution-plans)
2. [Parallelization](#parallelization)
3. [Decision Gates](#decision-gates)
4. [Handoff Protocols](#handoff-protocols)
5. [NEXUS Handoff Template](#nexus-handoff-template)

---

## Multi-Stage Execution Plans

A pipeline is an ordered sequence of **stages**. Each stage groups one or more skill invocations that can run concurrently because they share no mutual dependencies.

### Stage Structure

```
Stage N: <Name>
  Skills: skill-a, skill-b (parallel)
  Inputs: artifacts from Stage N-1
  Outputs: artifacts consumed by Stage N+1
  Acceptance: list of pass/fail criteria
  Gate: none | approval-required (<approver>)
```

### Ordering Rules

1. A stage cannot begin until every stage it depends on has passed all acceptance criteria.
2. If a stage has a decision gate, execution pauses until the designated approver signs off.
3. Stages with no mutual dependencies are candidates for parallelization (see below).

### Stage Sizing

Keep stages coarse enough to be meaningful but fine enough to allow parallelism:

| Too coarse | Right size | Too fine |
|------------|-----------|----------|
| "Build the product" | "Implement auth module" | "Write login button CSS" |
| "Do all marketing" | "Draft launch email sequence" | "Pick email subject line font" |

A stage should map to 1-3 skill invocations. If it needs more, split it.

---

## Parallelization

### Identifying Parallel Opportunities

Two skills can run in parallel when:

1. Neither consumes an output produced by the other.
2. They do not modify the same artifacts (no write conflicts).
3. No decision gate sits between them.

### Parallel Stage Layout

```
Stage 2:
  |-- skill-a (produces: brand-guide.md)
  |-- skill-b (produces: api-spec.yaml)
  +-- skill-c (produces: test-plan.md)
```

All three run concurrently. Stage 3 begins only after all three complete.

### Critical Path

The critical path is the longest chain of sequentially dependent stages. It determines the minimum wall-clock time for the pipeline.

To find it:

1. Assign an estimated duration to each stage.
2. Trace every path from the first stage to the last.
3. The path with the greatest total duration is the critical path.

Optimization focuses on shortening the critical path -- parallelizing non-critical work does not reduce total duration.

### Width vs. Depth Trade-off

Wide pipelines (many parallel stages) demand more concurrent capacity. Narrow pipelines are simpler to monitor but take longer. The optimizer balances width against available capacity.

---

## Decision Gates

A decision gate pauses the pipeline and requires human approval before proceeding.

### When to Insert a Gate

| Trigger | Example |
|---------|---------|
| Legal or compliance review | After `lc-check` produces a risk assessment |
| Budget commitment | Before `fn-model` commits funds |
| Brand approval | After `pb-strategy` produces visual assets |
| Go/no-go milestone | Before `ops-deploy` pushes to production |
| External dependency | When a stage output is sent to a third party |

### Gate Definition

```
Gate: approval-required
  Approver: <role or person>
  Evidence: <what the approver reviews>
  Options: approve | request-changes | reject
  Timeout: <max wait before escalation>
```

If the approver requests changes, execution returns to the producing stage. If the approver rejects, the pipeline halts and the AC is notified.

---

## Handoff Protocols

A handoff defines what one stage produces and what the next stage consumes. Explicit handoffs prevent "it worked on my machine" failures across domain boundaries.

### Handoff Format

```
Handoff: Stage 2 -> Stage 3
  Artifact: brand-guide.md
  Format: Markdown with embedded image links
  Validation: file exists, contains "Color Palette" section, images resolve
  Consumer skill: mk-strategy
  Consumer reads: brand-guide.md sections "Tone", "Color Palette", "Logo Usage"
```

### Validation Rules

Every handoff must include at least one validation check:

- **File exists** -- the artifact was produced.
- **Format check** -- the artifact matches expected structure (headers, schema, file type).
- **Content check** -- key sections or fields are present and non-empty.

If validation fails, the producing stage is re-run or the AC is notified.

---

## NEXUS Handoff Template

The NEXUS handoff template is a structured block appended to `pipeline.md` that a NEXUS orchestrator can parse to begin automated execution.

### Template Format

```yaml
# --- NEXUS HANDOFF ---
nexus:
  outcome: "<outcome-name>"
  version: 1
  stages:
    - id: 1
      name: "<stage-name>"
      skills:
        - trigger: "/<domain>:<skill> <args>"
          inputs: []
          outputs: ["<artifact>"]
      depends_on: []
      acceptance:
        - "<criterion>"
      gate: null
    - id: 2
      name: "<stage-name>"
      skills:
        - trigger: "/<domain>:<skill> <args>"
          inputs: ["<artifact-from-stage-1>"]
          outputs: ["<artifact>"]
      depends_on: [1]
      acceptance:
        - "<criterion>"
      gate:
        approver: "<role>"
        evidence: "<what-to-review>"
  critical_path: [1, 2, 4, 6]
  estimated_duration: "<total>"
```

### Field Definitions

| Field | Description |
|-------|-------------|
| `outcome` | The business outcome this pipeline delivers |
| `version` | Schema version (currently `1`) |
| `stages[].id` | Integer stage identifier |
| `stages[].name` | Human-readable stage name |
| `stages[].skills` | List of skill invocations in this stage |
| `stages[].skills[].trigger` | The slash command to invoke the skill |
| `stages[].skills[].inputs` | Artifacts this skill consumes (from earlier stages) |
| `stages[].skills[].outputs` | Artifacts this skill produces |
| `stages[].depends_on` | List of stage IDs that must complete first |
| `stages[].acceptance` | List of pass/fail acceptance criteria |
| `stages[].gate` | Decision gate definition, or `null` if none |
| `critical_path` | Ordered list of stage IDs on the critical path |
| `estimated_duration` | Total estimated wall-clock time for the pipeline |

### Parsing Notes

- The NEXUS block begins after the `# --- NEXUS HANDOFF ---` marker.
- The block is valid YAML and can be parsed independently.
- A NEXUS orchestrator reads the `depends_on` graph to determine execution order and parallelism.
- Gates with a non-null value pause execution and wait for human input.

---

## Pipeline Templates

Starter templates for common outcome types. Use these as a starting point and adapt based on domain assessment results.

For comprehensive, detailed runbooks covering 18 project archetypes, see [runbooks.md](runbooks.md). The templates below are simplified starting points; runbooks provide full skill-by-skill configuration.

### SaaS MVP Pipeline

```
Stage 1: Validate — bp-validate, outcome, bp-metrics
Stage 2: Architect — pm-discovery, de-architecture, lc-check, ops-setup
Stage 3: Build (per feature) — pm-spec, ux-design, bi-instrumentation, ds-system, de-implement, de-review, qa-test
Stage 4: Deploy — ops-deploy (staging), ops-deploy (production)
Stage 5: GTM — mk-strategy, seo-strategy, mk-content, mk-email
Stage 6: Iterate — cs-feedback, bi-analyze, checkpoint
```

### Content Website Pipeline

```
Stage 1: Validate — outcome, bp-metrics
Stage 2: Architect — de-architecture, ops-setup
Stage 3: Design — ux-design, ds-system
Stage 4: Content — seo-strategy, mk-content
Stage 5: Build — de-implement, de-review, qa-test
Stage 6: Deploy — ops-deploy
Stage 7: GTM — seo-audit, mk-email, pb-post
```

### API/Backend Service Pipeline

```
Stage 1: Validate — outcome, bp-metrics
Stage 2: Architect — pm-discovery, de-architecture, lc-check
Stage 3: Build — de-brainstorm, pm-spec, de-implement, de-review
Stage 4: QA — qa-test, ops-setup
Stage 5: Deploy — ops-deploy, ops-monitor
Stage 6: Docs — pr-document
```

---

## Worked Example

A complete `pipeline.md` for a SaaS B2B analytics dashboard with 4 stages, domain assignments, dependency mapping, and acceptance criteria.

```markdown
# Pipeline — MetricFlow Analytics Dashboard

Outcome: 20260301-metricflow-analytics-dashboard
Created: 2026-03-04
Type: SaaS MVP

## Pipeline Summary

| Stage | Name | Skills | Depends On | Parallel? | Est. Duration |
|-------|------|--------|------------|-----------|---------------|
| 1 | Foundation & Architecture | pm-discovery, de-architecture, lc-check, ops-setup | — | Partial | 5 days |
| 2 | Core Feature Build | de-brainstorm, pm-spec, ux-design, bi-instrumentation, ds-system, mk-content, de-implement, de-review, qa-test (x3 features) | Stage 1 | Sequential per feature | 15 days |
| 3 | Integration & Deploy | ops-deploy (staging), ops-deploy (production) | Stage 2 | Sequential | 3 days |
| 4 | Go-to-Market | mk-strategy, seo-strategy, mk-content, mk-email, pb-post | Stage 3 | Partial | 5 days |

Total estimated duration: 28 days (4 weeks)
Critical path: Stage 1 -> Stage 2 (Interactive Dashboard feature, largest) -> Stage 3 -> Stage 4

## Stage 1: Foundation & Architecture

### Skills

| Skill | Domain | Inputs | Outputs | Parallel Group |
|-------|--------|--------|---------|----------------|
| pm-discovery | product | outcome.md, bp-validate.md | initiative-brief.md | A |
| de-architecture | dev | initiative-brief.md, pipeline.md | ADRs, system-design.md | B (after pm-discovery) |
| lc-check | legal | system-design.md, data-flow docs | compliance-report.md | C (parallel with ops-setup) |
| ops-setup | ops | system-design.md, ADRs | CI/CD config, Docker config, monitoring | C (parallel with lc-check) |

### Dependency Map

```
pm-discovery --> de-architecture --+--> lc-check
                                   +--> ops-setup
```

pm-discovery must complete before de-architecture (needs initiative brief). lc-check and ops-setup can run in parallel after de-architecture completes — they have no mutual dependencies.

### Acceptance Criteria

- [ ] Initiative brief defines user segments, problem framing, and success criteria
- [ ] At least 2 ADRs produced (tech stack, database choice)
- [ ] System design document covers data flow from connectors through to dashboard rendering
- [ ] Compliance report confirms GDPR data handling is addressed (B2B analytics involves customer data)
- [ ] CI/CD pipeline runs on push to main with automated tests
- [ ] Docker Compose config enables local development with one command

### Gate: Architecture Review

Approver: AC
Evidence: ADRs, system design, compliance report, CI/CD status

## Stage 2: Core Feature Build

Three features built sequentially. Each feature follows the full build loop.

### Feature 1: Data Connector Pipeline (M)

| Skill | Domain | Inputs | Outputs |
|-------|--------|--------|---------|
| de-brainstorm | dev | architecture, ADRs | requirements session |
| pm-spec | product | brainstorm session | feature-spec.md |
| bi-instrumentation | analytics | feature-spec.md, KPIs | instrumentation-plan.md |
| de-implement | dev | spec, instrumentation plan | source code |
| de-review | dev | source code, spec | review-report.md |
| qa-test | qa | spec, source code | test-results.md |

Note: ux-design, ds-system, and mk-content skipped — pure backend feature with no visual interface or user-facing text.

### Feature 2: Interactive Dashboard (L)

| Skill | Domain | Inputs | Outputs |
|-------|--------|--------|---------|
| de-brainstorm | dev | architecture, ADRs, Feature 1 code | requirements session |
| pm-spec | product | brainstorm session | feature-spec.md |
| ux-design | design | feature-spec.md, user segments | wireframes, user flows |
| bi-instrumentation | analytics | feature-spec.md, KPIs | instrumentation-plan.md |
| ds-system | design | wireframes, brand requirements | design-tokens.json, component specs |
| mk-content | content | feature-spec.md, wireframes, outcome | dashboard copy (headings, empty states, tooltips, onboarding walkthrough) |
| de-implement | dev | spec, wireframes, design tokens, copy files | source code |
| de-review | dev | source code, spec, copy files | review-report.md |
| qa-test | qa | spec, source code, copy files | test-results.md |

Note: Full build loop — user-facing feature with visual interface and textual content.

### Feature 3: Real-Time Alerts (M)

| Skill | Domain | Inputs | Outputs |
|-------|--------|--------|---------|
| de-brainstorm | dev | architecture, ADRs, Features 1-2 code | requirements session |
| pm-spec | product | brainstorm session | feature-spec.md |
| ux-design | design | feature-spec.md | wireframes for alert config UI |
| bi-instrumentation | analytics | feature-spec.md, KPIs | instrumentation-plan.md |
| ds-system | design | wireframes, existing design tokens | updated component specs |
| mk-content | content | feature-spec.md, wireframes, outcome | alert configuration copy, notification templates |
| de-implement | dev | spec, wireframes, design tokens, copy files | source code |
| de-review | dev | source code, spec, copy files | review-report.md |
| qa-test | qa | spec, source code, copy files | test-results.md |

### Dependency Map (Feature Level)

```
Feature 1: Data Connector --> Feature 2: Interactive Dashboard --> Feature 3: Real-Time Alerts
```

Feature 2 depends on Feature 1 (dashboard reads data from connectors). Feature 3 depends on Feature 2 (alerts trigger based on dashboard metric thresholds). Sequential execution required.

### Acceptance Criteria

- [ ] All 3 features pass de-review with no HIGH findings
- [ ] All 3 features pass qa-test with no critical failures
- [ ] Integration test: data flows from connector -> dashboard rendering -> alert trigger
- [ ] Instrumentation verified: KPI events firing for all 3 features
- [ ] Content review: all user-facing text matches approved mk-content copy

## Stage 3: Integration & Deploy

| Skill | Domain | Inputs | Outputs |
|-------|--------|--------|---------|
| ops-deploy (staging) | ops | source code, CI/CD config | staging URL, health check results |
| Experience review | — | staging URL | walkthrough report |
| ops-deploy (production) | ops | staging approval | production URL, health check results |

### Dependency Map

```
ops-deploy (staging) --> Experience review --> AC approval --> ops-deploy (production)
```

Strictly sequential — each step requires the previous to pass.

### Acceptance Criteria

- [ ] Staging deployment accessible and health checks passing
- [ ] Experience review confirms: primary user journeys work, mobile viewport tested, content quality verified, visual quality meets professional standard
- [ ] AC approves staging
- [ ] Production deployment accessible and health checks passing
- [ ] Completion checklist (SaaS type) run with zero critical FAIL items
- [ ] Analytics verified on production: primary metric events firing

### Gate: Launch Ready

Approver: AC
Evidence: QA results, experience review, deployment health, completion checklist, analytics verification

## Stage 4: Go-to-Market

| Skill | Domain | Inputs | Outputs | Parallel Group |
|-------|--------|--------|---------|----------------|
| mk-strategy | marketing | outcome, validation, production URL | channel-plan.md | A (strategy first) |
| seo-strategy | seo | outcome, production URL | keyword-clusters.md, seo-plan.md | A (strategy first) |
| mk-content | content | mk-strategy output | landing page copy, blog posts | B (after strategy) |
| mk-email | marketing | mk-strategy output, production URL | email sequences | B (after strategy) |
| pb-post | brand | mk-strategy output, production URL | social media content | B (after strategy) |

### Dependency Map

```
mk-strategy --+--> mk-content
               +--> mk-email
               +--> pb-post

seo-strategy --> mk-content (SEO keywords inform content)
```

Group A (mk-strategy, seo-strategy) runs first. Group B (mk-content, mk-email, pb-post) runs in parallel after strategies exist.

### Acceptance Criteria

- [ ] Marketing strategy covers at least 3 channels with budget allocation
- [ ] SEO strategy identifies primary keyword clusters with search volume data
- [ ] At least 2 content pieces ready for launch day
- [ ] Email sequence of 3+ emails ready for launch announcement
- [ ] Social posts scheduled for launch week

### Gate: GTM Ready

Approver: AC
Evidence: Channel plan, content pieces, email sequences, social calendar

# --- NEXUS HANDOFF ---
nexus:
  outcome: "metricflow-analytics-dashboard"
  version: 1
  stages:
    - id: 1
      name: "Foundation & Architecture"
      skills:
        - trigger: "/acit:pm-discovery metricflow-analytics-dashboard"
          inputs: ["outcome.md", "bp-validate.md"]
          outputs: ["initiative-brief.md"]
        - trigger: "/acit:de-architecture metricflow-analytics-dashboard"
          inputs: ["initiative-brief.md"]
          outputs: ["ADRs", "system-design.md"]
        - trigger: "/acit:lc-check metricflow-analytics-dashboard"
          inputs: ["system-design.md"]
          outputs: ["compliance-report.md"]
        - trigger: "/acit:ops-setup metricflow-analytics-dashboard"
          inputs: ["system-design.md", "ADRs"]
          outputs: ["ci-cd-config", "docker-config"]
      depends_on: []
      acceptance:
        - "Initiative brief complete with user segments and problem framing"
        - "At least 2 ADRs produced"
        - "CI/CD pipeline operational"
      gate:
        approver: "AC"
        evidence: "ADRs, system design, compliance report, CI/CD status"
    - id: 2
      name: "Core Feature Build"
      skills:
        - trigger: "/acit:de-brainstorm data-connector"
          inputs: ["ADRs", "system-design.md"]
          outputs: ["requirements-session"]
        - trigger: "/acit:de-implement data-connector"
          inputs: ["requirements-session"]
          outputs: ["source-code"]
      depends_on: [1]
      acceptance:
        - "All 3 features pass de-review and qa-test"
        - "Integration test passes end-to-end"
      gate: null
    - id: 3
      name: "Integration & Deploy"
      skills:
        - trigger: "/acit:ops-deploy staging"
          inputs: ["source-code", "ci-cd-config"]
          outputs: ["staging-url"]
        - trigger: "/acit:ops-deploy production"
          inputs: ["staging-url", "ac-approval"]
          outputs: ["production-url"]
      depends_on: [2]
      acceptance:
        - "Production health checks passing"
        - "Completion checklist zero critical FAIL items"
      gate:
        approver: "AC"
        evidence: "QA results, experience review, deployment health, completion checklist"
    - id: 4
      name: "Go-to-Market"
      skills:
        - trigger: "/acit:mk-strategy metricflow-analytics-dashboard"
          inputs: ["outcome.md", "production-url"]
          outputs: ["channel-plan.md"]
        - trigger: "/acit:seo-strategy metricflow-analytics-dashboard"
          inputs: ["outcome.md", "production-url"]
          outputs: ["seo-plan.md"]
        - trigger: "/acit:mk-content metricflow-analytics-dashboard"
          inputs: ["channel-plan.md", "seo-plan.md"]
          outputs: ["content-pieces"]
        - trigger: "/acit:mk-email metricflow-analytics-dashboard"
          inputs: ["channel-plan.md"]
          outputs: ["email-sequences"]
      depends_on: [3]
      acceptance:
        - "At least 2 content pieces ready for launch"
        - "Email sequence of 3+ emails ready"
      gate:
        approver: "AC"
        evidence: "Channel plan, content, email sequences"
  critical_path: [1, 2, 3, 4]
  estimated_duration: "28 days"
```
