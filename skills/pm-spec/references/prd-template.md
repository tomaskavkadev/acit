# PRD Template — Product Specification Structure

This template defines the structure for `08-product-spec.md`. Each section maps to a specific workflow phase so the spec builds incrementally as phases complete. The template exists as a reference so the agent produces consistent, complete specs — and so downstream skills know exactly where to find what they need.

---

## Template

```markdown
# <Feature Name> — Product Specification

Session: `<session-id>`
Created: <YYYY-MM-DD>
Status: draft | approved | superseded
Spec owner: AC (product)

---

<spec_section name="problem_statement">

## Problem Statement

<2-3 sentences describing the problem this feature solves. Sourced from pm-discovery
brief and ur-research insights. Focus on user pain, not solution.>

**Who is affected:** <target user segments>
**Current workaround:** <how users solve this today, if at all>
**Cost of inaction:** <what happens if we don't build this>

</spec_section>

---

<spec_section name="target_users">

## Target Users

| Segment | Description | Primary need | How they'll use this feature |
|---------|-------------|-------------|------------------------------|
| <segment> | <who they are> | <what they need> | <expected workflow> |

<!-- Keep to 1-3 segments. If more, the feature scope is probably too broad. -->

</spec_section>

---

<spec_section name="user_stories">

## User Stories

### US-1: <story title>

**As a** <user segment>, **I want to** <action>, **so that** <outcome>.

**Acceptance test:** <how to verify this story is satisfied>

### US-2: <story title>

**As a** <user segment>, **I want to** <action>, **so that** <outcome>.

**Acceptance test:** <how to verify>

<!-- User stories bridge the gap between problem statement and functional requirements.
     Each story should map to 1+ FRs. Stories without corresponding FRs indicate a gap. -->

### User Story Map

<!-- Organize stories along two axes: user activities (horizontal) and
     priority/detail level (vertical). This reveals gaps in coverage and
     helps define the MVP boundary as a horizontal slice. -->

| Activity → | <Activity 1> | <Activity 2> | <Activity 3> |
|------------|-------------|-------------|-------------|
| **Backbone** (essential steps) | US-1 | US-3 | US-5 |
| **Walking skeleton** (MVP) | US-2 | US-4 | — |
| **Nice to have** (full scope) | US-7 | — | US-6 |

<!-- The walking skeleton row defines the MVP. Everything above it is table stakes;
     everything below it is deferred. Stories in the backbone without walking skeleton
     entries indicate activities that need MVP-level stories. -->

</spec_section>

---

<spec_section name="scope">

## Scope

### Roadmap View

<!-- Use Now/Next/Later framing to communicate scope without false precision
     on timelines. This is more honest than Gantt charts for early-stage features. -->

| Horizon | Items | Rationale |
|---------|-------|-----------|
| **Now** (MVP, this release) | <capability 1>, <capability 2> | Must-have for initial value delivery |
| **Next** (following release) | <capability 3>, <capability 4> | Important but not blocking initial launch |
| **Later** (future consideration) | <capability 5> | Depends on adoption data or future strategy |

### In Scope (MVP)

<!-- What MUST ship in the first release. Keep this minimal — every item here
     is a commitment. Items here correspond to Must-priority FRs. -->

- <capability 1>
- <capability 2>

### In Scope (Full)

<!-- What ships after MVP. Items here correspond to Should/Could-priority FRs. -->

- <capability 3>
- <capability 4>

### Out of Scope

<!-- Explicit exclusions. Being specific here prevents scope creep and assumption
     drift. "We won't do X" is more useful than silence about X. -->

- <excluded item> — <why excluded or when it might be revisited>
- <excluded item> — <reason>

</spec_section>

---

<spec_section name="acceptance_criteria">

## Acceptance Criteria

<!-- Approved by AC in Phase 3 before requirements are written.
     Format follows the AC Gate pattern from shared-references/acceptance-criteria-pattern.md -->

### Must Have (blocking)

- [ ] <criterion>
      Verify: <method>
- [ ] <criterion>
      Verify: <method>

### Should Have (important, not blocking)

- [ ] <criterion>
      Verify: <method>

### Won't Do (scope exclusions)

- <exclusion>
- <exclusion>

### Verification Summary

| Criterion | Method | Evidence |
|-----------|--------|----------|
| <criterion> | <automated / manual review / metric-based / evidence-based> | <what proves it> |

</spec_section>

---

<spec_section name="success_metrics">

## Success Metrics

<!-- Every metric must have a baseline (current value), target (desired value),
     timeframe (when to measure), and measurement method (how to collect data).
     Use specific metric types from the catalog below. -->

| Metric | Type | Current Baseline | Target | Timeframe | Measurement Method |
|--------|------|-----------------|--------|-----------|-------------------|
| <metric> | <type> | <current> | <target> | <timeframe> | <how measured> |

<!-- Metric Type Catalog — select the most relevant for this feature:

     Engagement:  DAU, MAU, DAU/MAU ratio, session length, feature adoption rate
     Revenue:     ARPU, LTV, CAC, LTV:CAC ratio, MRR, ARR, expansion revenue
     Retention:   Churn rate, retention curve (D1/D7/D30), cohort retention
     Satisfaction: NPS, CSAT, CES (Customer Effort Score), SUS (System Usability Scale)
     Efficiency:  Task completion rate, time-to-complete, error rate, support ticket volume
     Growth:      Activation rate, referral rate, viral coefficient, time-to-value

     Choose 3-5 metrics maximum. More than 5 creates measurement overhead without
     proportional insight. At least one metric should be a leading indicator (predicts
     future success) and one should be a lagging indicator (confirms past success). -->

</spec_section>

---

<spec_section name="functional_requirements">

## Functional Requirements

### Prioritization Framework

<!-- Apply one consistent framework to all FRs. Document the chosen framework
     and scoring so the AC can evaluate prioritization decisions. -->

**Framework used:** <RICE / MoSCoW / ICE / Weighted Scoring>

<!-- Framework reference:

     RICE:   Reach (users affected) × Impact (1-3) × Confidence (%) ÷ Effort (person-weeks)
     MoSCoW: Must / Should / Could / Won't — based on AC negotiation
     ICE:    Impact (1-10) × Confidence (1-10) × Ease (1-10)
     Weighted Scoring: Custom criteria with assigned weights (must sum to 100%)

     RICE works best when you have usage data. MoSCoW works best for stakeholder
     negotiation. ICE works best for rapid estimation. Weighted Scoring works best
     when specific business criteria matter (compliance, strategic alignment, etc.). -->

### FR-1: <requirement title>

<Description of what the system must do. Be specific enough that a developer
can implement without guessing, but not so prescriptive that you dictate
the technical approach.>

**Source:** <Phase 2 scope decision / Phase 3 AC criterion / upstream skill>
**Priority:** Must-P1 | Must-P2 | Should | Could
**Priority score:** <score from chosen framework, e.g., RICE: R=500, I=3, C=80%, E=2w → 600>
**Artifacts:**
- `<file-path>` — <what this file contains or changes>
- `<test-file-path>` — <tests for this FR>

### FR-2: <requirement title>

<description>

**Source:** <traceability>
**Priority:** <level>
**Priority score:** <score>
**Artifacts:**
- `<file-path>` — <description>

<!-- Rules for FR quality:
     - Each FR maps to 1-3 atomic implementation tasks
     - If an FR covers 4+ tasks, split into sub-FRs (FR-2a, FR-2b)
     - Must-P1 = critical path (MVP). Must-P2 = important but system functions without it
     - Every FR needs a Source for traceability
     - Every FR needs Artifacts listing files to create/modify
     - Every FR needs a Priority score from the chosen framework -->

</spec_section>

---

<spec_section name="fr_dependency_graph">

## FR Dependency Graph

<!-- Shows implementation order. Downstream skills (especially de-implement)
     use this to decompose work into parallelizable layers. -->

```
Layer 0 (no dependencies):   FR-1, FR-5
Layer 1 (depends: Layer 0):  FR-2, FR-4
Layer 2 (depends: Layer 1):  FR-3, FR-6
```

</spec_section>

---

<spec_section name="non_functional_requirements">

## Non-Functional Requirements

### NFR-1: <requirement title>

<description>

**Source:** <traceability>
**Measurement:** <how to verify — must be quantifiable>

### NFR-2: <requirement title>

<description>

**Source:** <traceability>
**Measurement:** <how to verify>

<!-- Common NFR categories (include only what's relevant):
     - Performance: response time, throughput, resource usage
     - Security: authentication, authorization, data protection
     - Accessibility: WCAG level, screen reader support
     - Reliability: uptime, error rate, graceful degradation
     - Observability: logging, metrics, alerting
     - Scalability: expected load, growth projections -->

</spec_section>

---

<spec_section name="technical_constraints">

## Technical Constraints

<!-- Constraints that downstream skills must respect. These come from
     Phase 1 context loading and Phase 5 dependency analysis. -->

- <constraint from existing architecture>
- <constraint from upstream dependency>
- <constraint from timeline or compliance>

</spec_section>

---

<spec_section name="edge_cases">

## Edge Cases

<!-- Scenarios that are easy to miss but expensive to fix after launch.
     Each edge case should trace to an FR or NFR. -->

| Edge Case | Expected Behavior | Related FR |
|-----------|-------------------|------------|
| <scenario> | <what should happen> | FR-N |
| <scenario> | <what should happen> | FR-N |

</spec_section>

---

<spec_section name="dependencies">

## Dependencies

### Technical Dependencies

| Dependency | Type | Owner | Status | Blocker? |
|-----------|------|-------|--------|----------|
| <service/API/library> | Upstream / Downstream / Shared | <team/person> | Available / In Progress / Not Started | Yes / No |

### Feature Dependencies

<!-- Other features that must ship before or alongside this one -->

- <feature> — <why it's a dependency>

</spec_section>

---

<spec_section name="risk_register">

## Risk Register

| ID | Risk | Likelihood | Impact | Mitigation | Owner |
|----|------|-----------|--------|------------|-------|
| R-1 | <risk description> | High/Med/Low | High/Med/Low | <mitigation strategy> | <who owns it> |
| R-2 | <risk description> | <likelihood> | <impact> | <mitigation> | <owner> |

<!-- Focus on risks specific to this feature. Generic project risks
     belong in the project-level risk register, not here. -->

</spec_section>

---

<spec_section name="release_readiness">

## Release Readiness Inputs

<!-- What each downstream team needs to prepare in parallel with development.
     See references/release-readiness.md for the full checklist. -->

### QA Needs

- Test scope: <what to test>
- Environments: <where to test>
- Data requirements: <test data needed>

### BI Needs

- Events to track: <list>
- KPIs to measure: <list>
- Instrumentation requirements: <specifics>

### Ops Needs

- Deployment requirements: <specifics>
- Monitoring: <what to watch>
- Rollback plan: <how to revert>

### Support Needs

- Documentation: <what to write>
- Training: <what support staff need to know>
- Known issues: <anticipated edge cases users will hit>

### Go-Live Criteria

<!-- What must be true before the feature flag is turned on for all users -->

- [ ] <criterion>
- [ ] <criterion>

</spec_section>

---

<spec_section name="implementation_checklist">

## Implementation Checklist

<!-- Grouped by dependency layer — not a flat list.
     Each layer shows which FRs it addresses.
     Feeds directly into de-implement task decomposition. -->

### Layer 0: Foundation (no dependencies)

- [ ] <task> — FR-N
- [ ] <task> — FR-N

### Layer 1: Core (depends: Layer 0)

- [ ] <task> — FR-N
- [ ] <task> — FR-N

### Layer 2: Features (depends: Layer 1)

- [ ] <task> — FR-N

</spec_section>

---

<spec_section name="traceability_matrix">

## Traceability Matrix

<!-- Every requirement must trace back to a source. Orphan requirements
     (no source) indicate spec drift. Missing coverage (source with no
     requirement) indicates gaps. -->

| Req ID | Scope Decision | AC Criterion | Upstream Input |
|--------|---------------|--------------|----------------|
| FR-1   | Phase 2, Q1   | Must Have #1 | pm-discovery   |
| FR-2   | Phase 2, Q3   | Must Have #2 | ur-research    |
| NFR-1  | Phase 2, Q5   | Should Have #1 | —            |

</spec_section>

---

<spec_section name="open_questions">

## Open Questions

<!-- This section MUST be empty when the spec is approved.
     All questions must be resolved during the interactive phases (2, 3, 7).
     If questions remain, go back and resolve with the AC before finalizing. -->

None.

</spec_section>

---

<spec_section name="revision_history">

## Revision History

| Date | Version | Change | Author |
|------|---------|--------|--------|
| <YYYY-MM-DD> | 1.0 | Initial spec | AC + pm-spec |

</spec_section>
```

---

For section guidance (problem statement, scope sections, FR quality checks, NFR measurement, traceability), prioritization frameworks (RICE, MoSCoW, ICE, Weighted Scoring, Kano Model), and user story mapping patterns, read [prd-guidance.md](prd-guidance.md).
