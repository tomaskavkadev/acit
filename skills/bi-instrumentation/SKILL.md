---
name: bi-instrumentation
description: >
  Use when the user needs to define analytics tracking before a release, wants an
  event taxonomy for a feature, or needs to map KPIs to trackable events. Also use
  when the user says "what should we track", "add analytics", or "define events".
  Triggers on /acit:bi-instrumentation <feature>.
disable-model-invocation: true
argument-hint: "<feature>"
license: MIT
compatibility: Claude Code, Codex CLI, Antigravity CLI. Optional tools are used when installed.
metadata:
  acit-domain: bi
  acit-tier: balanced
  acit-side-effects: none
effort: medium
---

# bi-instrumentation — Event Taxonomy & Tracking

## Overview

This skill produces a complete analytics instrumentation plan before a feature ships. It defines what to track, why each event matters (KPI linkage), and how engineers should implement tracking. The output is a single specification document that engineering, product, and data teams can all reference.

This skill does not implement tracking code — it produces the specification that `de-implement` turns into instrumented code and `qa-test` validates.

---

## Quick Start

```
/acit:bi-instrumentation <feature>
```


## When NOT to Use

- **Analyzing existing data** → use `/acit:bi-analyze`
- **KPI definition** → use `/acit:bp-metrics`
- **General analytics questions** → use `/acit:an-analyze`
- **Implementation** → use `/acit:de-implement`

## Workflow

| Phase | Name | Mode | Description |
|-------|------|------|-------------|
| 1 | **Load Context** | Autonomous | Read spec, UX flows, outcome KPIs |
| 2 | **Instrumentation Criteria** | Interactive | AC approves (event count, KPI coverage, naming convention) |
| 3 | **Event Taxonomy** | Autonomous | Events: name, trigger, properties, KPI linkage |
| 4 | **KPI Mapping** | Autonomous | KPI-to-event linkage, computation logic, gaps |
| 5 | **Tracking Spec** | Autonomous | Per-screen/component tracking requirements for developers |
| 6 | **Spec Review** | Interactive | AC approves instrumentation plan |

## Session Output

All files written to `.acit/requirements/<session-id>/`:

| File | Phase | Content |
|------|-------|---------|
| `10-bi-instrumentation.md` | 1-6 | Complete instrumentation specification |

## Phase Details

<instrumentation_layer>

### Phase 1: Load Context (Autonomous)

**Goal:** Gather all inputs needed to define instrumentation scope.

#### Steps

1. **Locate feature spec** — Search `.acit/requirements/` for the matching session by slug, ID, or topic. Read `07-requirements.md` (or equivalent spec) for functional requirements and acceptance criteria.

2. **Read UX flows** — If `ux-design` output exists in the session, read screen flows, user journeys, and interaction patterns. Note every screen, modal, form, and navigation path.

3. **Identify outcome KPIs** — Look for KPIs in the spec, product brief, or `pm-spec` output. If no KPIs are explicitly stated, infer them from the feature's purpose (e.g., onboarding flow implies activation rate, checkout flow implies conversion rate).

4. **Catalog existing instrumentation** — Search the codebase for existing analytics calls (e.g., `analytics.track`, `gtag`, `mixpanel.track`, `amplitude.logEvent`). Note naming patterns, property conventions, and SDK in use.

5. **Summarize context** — Produce an internal brief: feature purpose, screens/components involved, target KPIs, existing instrumentation patterns, analytics SDK in use.

#### Completion

Proceed to Phase 2 with context brief ready for criteria drafting.

</instrumentation_layer>

---

<instrumentation_layer>

### Phase 2: Instrumentation Criteria (Interactive)

**Goal:** Agree with the AC on the scope and standards for this instrumentation plan before producing it.

#### Steps

1. **Draft acceptance criteria** using the AC gate pattern (see `../shared-references/acceptance-criteria-pattern.md`). Typical criteria include:

   **Must Have:**
   - [ ] Event taxonomy covers all screens/flows in the feature spec
         Verify: Every screen in UX flow has at least one associated event
   - [ ] Every outcome KPI maps to at least one event
         Verify: KPI mapping table shows no gaps
   - [ ] Naming convention follows `object_action` pattern consistently
         Verify: All event names pass naming convention validation
   - [ ] Each event has defined trigger, properties, and data types
         Verify: Event schema table is complete — no empty cells

   **Should Have:**
   - [ ] Event properties include context needed for funnel analysis
         Verify: AC reviews property schemas for funnel breakdowns
   - [ ] Implementation notes specify SDK method and payload format per event
         Verify: Developer tracking spec is copy-paste ready
   - [ ] Privacy compliance documented for each event (PII assessment, consent requirements)
         Verify: No event collects PII without explicit consent documentation

   **Won't Do:**
   - Implementing tracking code (that is `de-implement`)
   - Dashboard or visualization design (that is `bi-analyze`)
   - A/B test event design (unless explicitly in scope)

2. **Present criteria** — Show to AC with: "Approve, adjust, or reject?"

3. **Wait for approval** — Do not proceed until AC approves. If AC adjusts, confirm the updated version.

#### Completion

Proceed to Phase 3 with approved criteria locked.

</instrumentation_layer>

---

<instrumentation_layer>

### Phase 3: Event Taxonomy (Autonomous)

**Goal:** Define every event the feature needs, with naming, triggers, properties, and KPI linkage.

#### Steps

1. **Apply naming convention** — Use `object_action` pattern. For the full naming rules, property naming conventions, and reserved prefixes, read [Event Taxonomy](references/event-taxonomy.md).

2. **Categorize events** — Assign each event to a category:
   - **Page/Screen Views** — User navigates to a screen
   - **User Actions** — Clicks, form submissions, toggles, selections
   - **System Events** — Errors, loading states, background processes
   - **Lifecycle Events** — Feature entry, completion, abandonment

3. **Define event schemas** — For each event, specify event name, trigger, properties (with data types and required/optional), and KPI linkage. Use the property schemas and data types from [Event Taxonomy](references/event-taxonomy.md).

4. **Map to screens** — Create a screen-to-event matrix showing which events fire on which screens.

5. **Version events** — Assign schema version (starting at `1.0`). For versioning rules, read [Event Taxonomy](references/event-taxonomy.md).

#### Privacy-Compliant Tracking

For every event, assess privacy implications using the PII assessment, consent categories, data retention policies, and GDPR/CCPA compliance guidance in [Event Taxonomy](references/event-taxonomy.md).

#### Output Format

Group events by category (Page Views, User Actions, System Events, Lifecycle Events). For each event, include: event name, trigger, properties with types, and KPI linkage. See category definitions and common event patterns in [Event Taxonomy](references/event-taxonomy.md).
#### Completion

Proceed to Phase 4 with complete event taxonomy.

</instrumentation_layer>

---

<instrumentation_layer>

### Phase 4: KPI Mapping (Autonomous)

**Goal:** Link every outcome KPI to the events that measure it, define computation logic, and identify coverage gaps.

#### Steps

Follow the KPI-to-Event Mapping Methodology in [KPI Frameworks](references/kpi-frameworks.md):

1. **List all KPIs** — From Phase 1 context, define each KPI using the template in [KPI Frameworks](references/kpi-frameworks.md).
2. **Map KPIs to events** — For each KPI, identify source events, computation logic, and segmentation breakdowns.
3. **Classify metrics** — Leading/lagging, input/output, AARRR category per [KPI Frameworks](references/kpi-frameworks.md).
4. **Identify gaps** — KPIs with no events (instrumentation gap), events feeding no KPI (noise), and cross-feature dependencies.
5. **Produce mapping table** — Use the output format from [KPI Frameworks](references/kpi-frameworks.md), including coverage gaps section.

#### Completion

Proceed to Phase 5 with complete KPI mapping.

</instrumentation_layer>

---

<instrumentation_layer>

### Phase 5: Tracking Spec (Autonomous)

See [references/phase-5-tracking-spec.md](references/phase-5-tracking-spec.md) for the tracking spec generation process.

# Verify events fire on the target page
agent-browser network requests --filter "analytics\|segment\|mixpanel\|amplitude" --url <page-url>

# Check specific event payload
agent-browser network requests --filter "checkout_started" --url /checkout

# Verify no duplicate events on page refresh
agent-browser network requests --filter "<event-name>" --url <page-url> --action refresh
```

Include these verification commands in the QA checklist for each critical event.
#### Tracking QA Checklist

For each event, verify correct trigger, payload schema match, no duplicates, cross-platform consistency, ad blocker resilience, and consent handling. Read the full QA checklist in [Tracking Implementation](references/tracking-implementation.md).

#### Output Format

Use the per-component tracking spec template from [Tracking Implementation](references/tracking-implementation.md). Each screen section must include: event name, trigger, SDK call, payload example, validation rules, and QA steps.
#### Completion

Proceed to Phase 6 with complete tracking spec.

</instrumentation_layer>

---

<instrumentation_layer>

### Phase 6: Spec Review (Interactive)

See [references/phase-6-review.md](references/phase-6-review.md) for the spec review process.

## Constraints

- **Specification only** — Does not write tracking code; produces the plan that `de-implement` executes
- **Writes only to `.acit/requirements/`** — Output file `10-bi-instrumentation.md` in the session directory
- **Requires feature context** — Needs a feature spec (`pm-spec` or `07-requirements.md`) or UX flows (`ux-design`) as input
- **Interactive gates** — Phases 2 and 6 require AC participation; Phases 1, 3, 4, 5 are autonomous
- **Privacy by design** — Every event must be assessed for PII content and consent requirements before inclusion
## Rationalization Resistance

### Iron Laws

1. **NEVER define events without linking them to KPIs. Unlinked events are noise.**
2. **NEVER skip privacy review of tracked data.**

### Rationalization Table

| Excuse the Model Generates | Reality |
|---|---|
| "Track everything, we'll figure it out later" | Events must map to KPIs. Unfocused tracking creates noise. |
| "Privacy doesn't apply to analytics" | All user data tracking needs privacy review. |
| "We can add tracking later" | Retroactive instrumentation misses historical data. |

### Red Flags

- "If you find yourself defining events without KPI mapping, STOP." → Every event serves a metric.
- "If you find yourself tracking PII without privacy review, STOP." → Review first.


## Integration

| Direction | Skills |
|-----------|--------|
| **Called By** | `run` (Step 3.4) |
| **Calls** | — |
| **Consumes** | KPIs from `bp-metrics`, feature spec from `pm-spec` |
| **Produces** | Event taxonomy, tracking spec, KPI-to-event mapping |

## Error Recovery

| Situation | Detection | Response | Escalation |
|-----------|-----------|----------|------------|
| No feature spec or UX flows available | Search for spec files returns no results | Ask AC to provide feature description or point to documentation; attempt to infer scope from codebase | Cannot proceed without minimum feature context; request AC provide at least a verbal feature description |
| Existing analytics SDK not identifiable | Codebase search for analytics calls returns no results | Propose SDK recommendation based on project type and requirements (see SDK comparison); document the recommendation in the spec | Present SDK options to AC for selection before writing the tracking spec |
| Naming conflicts with existing event taxonomy | New event names collide with existing events that have different semantics | Disambiguate by adding context prefix (e.g., `checkout_address_updated` vs `profile_address_updated`); document the conflict and resolution | If disambiguation is unclear, present options to AC |
| KPI cannot be measured with available events | Gap analysis reveals no feasible event combination for a KPI | Propose new events to fill the gap, or suggest server-side tracking as alternative; estimate implementation effort | If KPI measurement requires cross-team instrumentation, flag as a dependency for AC |
| Too many events proposed (>50 for a single feature) | Event count exceeds practical implementation threshold | Prioritize by KPI coverage — keep events that feed KPIs, mark UX-research-only events as "nice to have", remove events with no stated purpose | Present prioritized list to AC with recommendation to defer non-essential events |
| Privacy concern identified (PII in proposed event) | PII assessment flags event properties containing email, name, phone, or IP | Remove PII property; propose hashed alternative or server-side-only tracking; document the privacy decision | If the KPI requires PII-adjacent data, escalate to AC with privacy-compliant alternatives |
## Edge Cases

| Scenario | Handling |
|----------|----------|
| Feature has no user-facing UI (backend service, API, cron job) | Use server-side events exclusively; define events based on system actions rather than user interactions; document that no client-side tracking is needed |
| Feature modifies an existing flow that already has instrumentation | Catalog existing events first; propose minimal additions/modifications; avoid breaking existing dashboard dependencies; use event versioning for schema changes |
| Multi-tenant application where events must be scoped to organization | Include `organization_id` as a standard property on all events; document tenant isolation requirements; ensure no cross-tenant data leakage in event properties |
| Real-time feature (chat, collaborative editing) with high event volume | Propose sampling strategy (e.g., track every Nth message, or track session-level aggregates instead of individual actions); document volume estimates and cost implications |
| Feature serves both authenticated and anonymous users | Define identity resolution strategy: use `anonymous_id` for pre-auth, `user_id` for post-auth; specify merge behavior when anonymous user authenticates |
| Regulatory requirements (HIPAA, SOC 2) restrict data collection | Document regulatory constraints upfront; propose on-premises analytics or self-hosted solutions (PostHog); exclude sensitive data categories from event properties |
## Session Artifacts

| Artifact | Location | Consumed By |
|----------|----------|-------------|
| Instrumentation specification (event taxonomy, KPI mapping, tracking spec, QA checklist, privacy assessment) | `.acit/requirements/<session-id>/10-bi-instrumentation.md` | `de-implement`, `qa-test`, `bi-analyze` |

## References

- **[Event Taxonomy](references/event-taxonomy.md)** — Naming conventions, event categories, property schemas, versioning, privacy considerations
- **[KPI Frameworks](references/kpi-frameworks.md)** — AARRR, North Star, KPI definition templates, mapping methodology
- **[Tracking Implementation](references/tracking-implementation.md)** — SDK patterns, data layer design, server-side vs client-side, QA checklists, per-component spec format

For acceptance criteria format, see `../shared-references/acceptance-criteria-pattern.md`.
