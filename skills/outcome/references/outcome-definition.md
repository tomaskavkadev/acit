# Outcome Definition Guide

## Outcome vs Output

Understanding this distinction is critical. Getting it wrong means tracking activity instead of impact.

| | Outcome | Output |
|---|---|---|
| **Definition** | A measurable change in state or behavior | A deliverable or artifact produced |
| **Example** | Customer churn drops from 8% to 4% | Ship the retention dashboard feature |
| **Focus** | Why we do the work | What we produce |
| **Controllability** | Influenced, not directly controlled | Directly controlled |
| **Timeframe** | Measured over weeks/months | Completed at a point in time |

**Rule of thumb:** If you can "ship" it and check it off, it is an output. If you have to wait and measure, it is an outcome.

### Converting Outputs to Outcomes

| Output (avoid) | Outcome (prefer) |
|---|---|
| Launch onboarding flow | New user activation rate reaches 60% within 30 days |
| Build API documentation | Developer time-to-first-API-call drops below 15 minutes |
| Migrate to new database | P99 query latency stays below 50ms at 2x current load |
| Hire 3 engineers | Team delivers 40% more story points per sprint within 2 months |

---

## SMART Criteria for Outcomes

Every outcome must pass all five SMART checks.

### S — Specific

The outcome states exactly what changes. No vague language.

- Bad: "Improve user experience"
- Good: "Reduce average support ticket resolution time from 48 hours to 12 hours"

### M — Measurable

A concrete metric with a defined measurement method exists.

- Bad: "Users are happier"
- Good: "NPS score increases from 32 to 50"
- Required: Define how and where the metric is collected

### A — Achievable

The outcome is realistic given current resources, constraints, and timeline.

- Check: Has a comparable improvement been achieved before (internally or industry)?
- Check: Are the required resources (people, budget, technology) available?
- Check: Are there known blockers that make this impossible?

### R — Relevant

The outcome connects to at least one strategic priority in the Company Brain.

- Check: Which strategic priority does this serve?
- Check: Does achieving this outcome move the company toward its mission?
- Check: Are there red lines in the Company Brain this might conflict with?

### T — Time-bound

A specific deadline exists with optional milestones.

- Check: Is the deadline a specific date (not "Q3" or "soon")?
- Check: Are intermediate milestones defined for long outcomes (> 3 months)?

---

## Time Horizon Frameworks

Different outcomes need different time horizons. Match the horizon to the nature of the change.

### Short-term (1-4 weeks)

Best for: Operational improvements, quick wins, tactical fixes.

- Metric moves quickly after intervention
- Single team can own the outcome
- Low dependency on external factors
- Example: "Reduce CI build time from 12 minutes to 5 minutes by March 30"

### Medium-term (1-3 months)

Best for: Feature-driven outcomes, process improvements, team-level changes.

- Requires sustained effort across multiple sprints
- May depend on user adoption or behavior change
- Needs milestone checkpoints
- Example: "Increase API adoption from 50 to 200 active integrations by June 30"

### Long-term (3-12 months)

Best for: Strategic shifts, market positioning, organizational transformation.

- Multiple teams and workstreams contribute
- External factors heavily influence success
- Requires leading indicators to track progress before lagging metrics move
- Must decompose into medium-term sub-outcomes
- Example: "Achieve $2M ARR from enterprise segment by December 31"

### Choosing the Right Horizon

| Signal | Suggested Horizon |
|---|---|
| "We can ship this in a sprint" | Short-term (but reframe as outcome, not output) |
| "This needs a few iterations" | Medium-term |
| "This changes how we operate" | Long-term with sub-outcomes |
| "We need to change user behavior" | Medium-term minimum |
| "This depends on market conditions" | Long-term with leading indicators |

---

## Outcome Statement Template

```
[ACTION VERB] [METRIC] from [BASELINE] to [TARGET] by [DEADLINE],
enabling [STRATEGIC CONNECTION].
```

Examples:
- "Reduce customer onboarding time from 14 days to 3 days by April 15, enabling faster time-to-value for enterprise customers."
- "Increase monthly active contributors from 12 to 50 by July 1, enabling sustainable open-source community growth."
- "Decrease production incident rate from 4/month to 1/month by May 30, enabling the team to shift focus from firefighting to feature development."

---

## Baseline Establishment

Every outcome needs a reliable baseline. Without one, you cannot measure progress.

### How to Establish a Baseline

1. **Identify the metric** — what exactly are you measuring?
2. **Find the data source** — where is this metric already tracked?
3. **Measure current state** — collect at least 2-4 weeks of data
4. **Account for variance** — use averages, not single data points
5. **Document the method** — so anyone can reproduce the measurement

### When No Baseline Exists

If the metric is not currently tracked:
1. Start tracking it immediately (instrument first, define outcome second)
2. Use a proxy metric with available data as a temporary baseline
3. Set a "discovery milestone" — first 2 weeks are baseline establishment, then outcome tracking begins

---

## Anti-Patterns

| Anti-Pattern | Problem | Fix |
|---|---|---|
| **Vanity outcome** | "Reach 1M page views" — big number, no impact | Tie to a business action: conversion rate, not views |
| **Binary outcome** | "Launch feature X" — pass/fail, no gradient | Add a success metric: adoption rate, usage frequency |
| **Unmeasurable outcome** | "Improve code quality" — no agreed metric | Pick a proxy: defect rate, review cycle time, test coverage |
| **Moving goalpost** | Target changes mid-cycle | Lock the target at approval; create a new outcome if scope changes |
| **Sandbagged target** | Target set so low it is guaranteed | Compare to industry benchmarks; use stretch goals |
| **Orphan outcome** | No connection to strategy | Must link to Company Brain priority; if it does not link, question whether it matters |

---

## metadata.json Schema

The metadata.json file is the machine-readable record of an outcome. Its field names align with what `status` expects for dashboard rendering.

```json
{
  "name": "Human-readable outcome name",
  "slug": "kebab-case-slug",
  "status": "planning",
  "started_at": "ISO 8601",
  "deadline": "ISO 8601",
  "owner": "AC",
  "metric": {
    "name": "Primary metric name",
    "baseline": "current value",
    "target": "target value",
    "stretch": "stretch value",
    "unit": "metric unit"
  },
  "acceptance_criteria": [
    { "id": 1, "description": "Specific verifiable condition", "met": false }
  ],
  "domains": [
    { "name": "domain-name", "progress": 0, "notes": "" }
  ],
  "blockers": [],
  "strategic_priorities": ["priority-1", "priority-2"],
  "risk_count": 0
}
```

### Field Reference

| Field | Type | Description |
|-------|------|-------------|
| `name` | string | Human-readable outcome name |
| `slug` | string | Directory slug (e.g. `onboarding-flow-redesign`) |
| `status` | string | One of: `planning`, `in-progress`, `blocked`, `done`, `abandoned` |
| `started_at` | string | ISO 8601 timestamp |
| `deadline` | string | ISO 8601 target date |
| `acceptance_criteria` | array | Objects with `id`, `description`, `met` (boolean) |
| `domains` | array | Objects with `name`, `progress` (0-100), `notes` |
| `blockers` | array | Strings describing current blockers |
| `strategic_priorities` | array | Company Brain priorities this outcome serves |
| `risk_count` | number | Number of identified risks |

---

## Completion Output Template

After writing outcome files in Phase 5, present:

```
Outcome defined and saved to: .acit/outcomes/YYYYMMDD-slug/

Files created:
- metadata.json -- machine-readable outcome tracking
- outcome.md -- full outcome definition
- acceptance-criteria.md -- verifiable acceptance criteria
- risks.md -- risk register with mitigations
- tasks.md -- atomic task tracker

Next steps:
1. Review: .acit/outcomes/YYYYMMDD-slug/outcome.md
2. Track progress against acceptance criteria
3. Schedule first milestone review
```

---

## Worked Example

A SMART outcome definition for improving developer onboarding, with Company Brain alignment, acceptance criteria, and metadata.json.

### Outcome Statement

```
Increase developer onboarding completion rate from 40% to 75% within 90 days,
enabling faster time-to-value for API-first SaaS customers and reducing support burden.
```

### SMART Validation

| Check | Result | Evidence |
|-------|--------|----------|
| **Specific** | PASS | "Onboarding completion rate" is a defined metric — percentage of developers who complete all 5 onboarding steps (account creation, API key generation, first API call, webhook setup, dashboard configuration) within 7 days of signup. |
| **Measurable** | PASS | Tracked via Mixpanel funnel: `signup -> api_key_created -> first_api_call -> webhook_configured -> dashboard_configured`. Current baseline: 40% (measured over past 60 days, n=312 signups). |
| **Achievable** | PASS | Industry benchmark for developer onboarding completion is 55-80% (Source: DevEx Benchmark Report 2025). Target of 75% is within range. Prior improvement initiative (Q3 2025) moved rate from 28% to 40% with documentation changes alone — this initiative adds interactive tooling. |
| **Relevant** | PASS | Connects to Company Brain strategic priority "Reduce time-to-value for self-serve customers." Onboarding completion directly drives the North Star metric (monthly active API users). No red-line conflicts identified. |
| **Time-bound** | PASS | Deadline: 2026-06-15 (90 days from 2026-03-17). Milestones: 55% by day 30, 65% by day 60, 75% by day 90. |

### Company Brain Alignment

```markdown
## Strategic Alignment

### Connected Priorities
1. **"Reduce time-to-value for self-serve customers"** (Priority #2 in Company Brain)
   - Onboarding completion is the primary gate between signup and value realization
   - Every 10% improvement in onboarding completion correlates with 8% improvement in 90-day retention (internal analysis, Q4 2025)

2. **"Decrease support team burden to enable scaling"** (Priority #4 in Company Brain)
   - "Getting started" support tickets account for 38% of total volume (120 of 315 tickets/month)
   - Improving onboarding self-service directly reduces this category

### Red-Line Check
- No conflicts with Company Brain red lines identified
- Data handling: onboarding data is first-party usage analytics, already covered under existing privacy policy
- Resource commitment: single AC + AI pipeline, no additional headcount required
```

### Acceptance Criteria

```markdown
# Acceptance Criteria — Developer Onboarding Completion

Outcome: 20260317-dev-onboarding-completion

## Criteria

### AC-1: Onboarding funnel completion rate reaches 75%
- **Metric:** Percentage of new signups completing all 5 onboarding steps within 7 days
- **Measurement:** Mixpanel funnel report, 30-day rolling average
- **Target:** 75% (from 40% baseline)
- **Verification:** Export Mixpanel funnel data for the 30-day period ending at deadline. Rolling average must be >= 75%.

### AC-2: Median time-to-first-API-call drops below 10 minutes
- **Metric:** Time from signup to first successful API call
- **Measurement:** Mixpanel time-between-events: `signup` to `first_api_call_success`
- **Target:** Median < 10 minutes (from 45-minute baseline)
- **Verification:** Export Mixpanel cohort analysis for signups in the final 30-day period. Median time must be < 10 minutes.

### AC-3: "Getting started" support tickets decrease to fewer than 30 per month
- **Metric:** Monthly count of support tickets tagged "getting-started" or "onboarding"
- **Measurement:** Zendesk tag-based report
- **Target:** < 30/month (from 120/month baseline)
- **Verification:** Zendesk monthly report for the calendar month containing the deadline. Count must be < 30.

### AC-4: Interactive sandbox has < 3 second execution time at p95
- **Metric:** Time from "Run" button click to visible output in sandbox
- **Measurement:** Application performance monitoring (Datadog RUM)
- **Target:** p95 < 3 seconds
- **Verification:** Datadog RUM dashboard for sandbox execution events over 7-day period. p95 latency must be < 3000ms.
```

### metadata.json

```json
{
  "name": "Increase developer onboarding completion rate to 75%",
  "slug": "20260317-dev-onboarding-completion",
  "status": "planning",
  "started_at": "2026-03-17T09:00:00Z",
  "deadline": "2026-06-15T23:59:59Z",
  "owner": "AC",
  "metric": {
    "name": "Onboarding completion rate",
    "baseline": "40%",
    "target": "75%",
    "stretch": "85%",
    "unit": "percentage"
  },
  "acceptance_criteria": [
    {
      "id": 1,
      "description": "Onboarding funnel completion rate reaches 75% (30-day rolling average)",
      "met": false
    },
    {
      "id": 2,
      "description": "Median time-to-first-API-call drops below 10 minutes",
      "met": false
    },
    {
      "id": 3,
      "description": "Getting-started support tickets decrease to fewer than 30 per month",
      "met": false
    },
    {
      "id": 4,
      "description": "Interactive sandbox execution time under 3 seconds at p95",
      "met": false
    }
  ],
  "domains": [
    { "name": "dev", "progress": 0, "notes": "Interactive sandbox, guided learning paths, API reference generator" },
    { "name": "design", "progress": 0, "notes": "Onboarding UX, sandbox interface, learning path UI" },
    { "name": "content", "progress": 0, "notes": "Learning path scripts, sandbox examples, onboarding copy" },
    { "name": "analytics", "progress": 0, "notes": "Funnel instrumentation, sandbox performance monitoring" },
    { "name": "ops", "progress": 0, "notes": "Sandbox execution environment, deployment pipeline" }
  ],
  "blockers": [],
  "strategic_priorities": [
    "Reduce time-to-value for self-serve customers",
    "Decrease support team burden to enable scaling"
  ],
  "risk_count": 3
}
```
