---
name: cs-onboard
description: >
  Use when the user needs to design a customer onboarding flow, wants to define
  activation events and success milestones, or needs an onboarding content plan.
  Also use when the user says "how do we onboard users" or "improve activation".
  Triggers on /acit:cs-onboard <product>.
argument-hint: "<product>"
license: MIT
compatibility: Claude Code, Codex CLI, Antigravity CLI. Optional tools are used when installed.
metadata:
  acit-domain: cs
  acit-tier: balanced
  acit-side-effects: none
effort: medium
---

# cs-onboard — Customer Onboarding Designer

## Overview

Designs an end-to-end onboarding experience that drives new users from signup to first value as fast as possible. Produces activation events, onboarding steps with progressive disclosure, content specifications, and a measurement framework — all approved by the AC before finalization.

```
/acit:cs-onboard <product>
```


## When NOT to Use

- **UX design** → use `/acit:ux-design`
- **Implementation** → use `/acit:de-implement`
- **Email sequences** → use `/acit:mk-email`
- **Analytics setup** → use `/acit:bi-instrumentation`

## Workflow

| Phase | Name | Mode | Description |
|-------|------|------|-------------|
| 1 | **Product Understanding** | Autonomous | Parse product, identify user personas, map core value propositions |
| 2 | **Success Criteria** | Interactive | Propose onboarding success criteria and TTFV targets; AC approves |
| 3 | **Activation Events** | Interactive | Define activation events that signal a user has found value; AC approves |
| 4 | **Onboarding Steps** | Autonomous | Design step-by-step onboarding flow with progressive disclosure |
| 5 | **Content Creation** | Autonomous | Generate content specifications for each onboarding touchpoint |
| 6 | **Measurement** | Interactive | Define metrics, health scores, and intervention triggers; AC approves |
| 7 | **Deliverable** | Autonomous | Compile full onboarding design document with all approved elements |

## Phase Details

### Phase 1 — Product Understanding

<onboarding_phase>

Parse the `<product>` argument to determine:
- **Product type**: SaaS, mobile app, marketplace, API/developer tool, or physical product
- **User personas**: primary and secondary user types
- **Core value proposition**: what problem the product solves
- **Complexity level**: simple self-serve, guided setup, or high-touch onboarding

If the product description is ambiguous, ask the AC one clarifying question before proceeding.

Identify segments that may need distinct onboarding paths (by user role, company size, use case, technical sophistication). For segment-specific strategies, read [references/onboarding-design.md](references/onboarding-design.md).

</onboarding_phase>

### Phase 2 — Success Criteria

For onboarding design frameworks, read [references/onboarding-design.md](references/onboarding-design.md).

<onboarding_phase>

Propose onboarding success criteria including:
- **Time-to-first-value (TTFV) target**: how quickly a user should reach their first meaningful outcome
- **Activation rate target**: percentage of signups expected to reach activation
- **Completion rate target**: percentage of users expected to finish the full onboarding flow
- **Drop-off tolerance**: acceptable abandonment rate per step

For TTFV measurement, aha-moment identification, and optimization techniques, read [references/onboarding-design.md](references/onboarding-design.md).

Present criteria to the AC for approval. Accept modifications before proceeding.

</onboarding_phase>

### Phase 3 — Activation Events

For activation event patterns, read [references/onboarding-design.md](references/onboarding-design.md).

<onboarding_phase>

Define activation events — the specific user actions that signal value discovery:
- **Primary activation event**: the single most important action (e.g., "sent first message", "created first project")
- **Secondary activation events**: supporting actions that correlate with retention
- **Activation window**: timeframe within which activation should occur (e.g., first 24 hours, first 7 days)
- **Leading indicators**: early signals that predict whether a user will activate

Present activation events to the AC for approval. Max 3 revision rounds before finalizing.

</onboarding_phase>

### Phase 4 — Onboarding Steps

For progressive disclosure and step design, read [references/onboarding-design.md](references/onboarding-design.md).

<onboarding_phase>

Design the onboarding flow using progressive disclosure:
- **Welcome step**: first impression, set expectations, personalize path
- **Core setup steps**: minimum actions to reach first value (keep under 5 steps)
- **Extended steps**: advanced features introduced after activation
- **Re-engagement hooks**: triggers for users who stall mid-onboarding

Each step includes:
- Step name and objective
- User action required
- UI pattern (tooltip, modal, checklist item, empty state, email)
- Skip/defer option and consequences
- Success signal (how to know the step is complete)

For progressive disclosure patterns including complexity layering, feature introduction timing, and tooltip/walkthrough design, read [references/onboarding-design.md](references/onboarding-design.md).

</onboarding_phase>

### Phase 5 — Content Creation

<onboarding_phase>

Generate content specifications for each onboarding touchpoint:
- **Welcome email**: subject line, key message, primary CTA
- **In-app messages**: copy for each tooltip, modal, and empty state
- **Checklist items**: label, description, completion criteria
- **Help content**: contextual help text for each step
- **Nudge sequences**: re-engagement emails for stalled users (timing, subject, message)

Tone and voice should match the product's complexity level from Phase 1.

</onboarding_phase>

### Phase 6 — Measurement

For metrics frameworks, read [references/onboarding-design.md](references/onboarding-design.md).

<onboarding_phase>

Define the measurement framework:
- **Funnel metrics**: completion rate per step, drop-off points, time per step
- **Activation metrics**: activation rate, time-to-activate, activation by cohort
- **Health score model**: weighted signals indicating onboarding progress
- **Intervention triggers**: thresholds that fire automated nudges or human outreach
- **Experiment plan**: A/B tests to run on onboarding variants

For health score design (leading indicators, weighted scoring, intervention thresholds) and A/B testing methodology (primary/secondary metrics, sample sizing, drop-off analysis), read [references/onboarding-design.md](references/onboarding-design.md).

Present measurement framework to the AC for approval.

</onboarding_phase>

### Testing Onboarding Flows with agent-browser

Use `agent-browser` to walk through the designed onboarding flow: open the signup URL, fill forms, click through onboarding steps, screenshot key states (welcome, each step, empty states, post-activation), verify progressive disclosure hides advanced features, and test skip/defer paths.
### Phase 7 — Deliverable

Compile all approved elements into a single onboarding design document containing:
1. Product context (type, personas, value proposition)
2. Success criteria and TTFV targets
3. Activation events with leading indicators
4. Step-by-step onboarding flow (with segment variations if applicable)
5. Content specifications per touchpoint
6. Measurement framework and intervention triggers
7. A/B testing plan with hypotheses and success criteria
8. Implementation priority recommendations
## Constraints

- **AC approval required** for success criteria (Phase 2), activation events (Phase 3), and measurement (Phase 6)
- **Max 3 revision rounds** per approval phase before finalizing with best available version
- **TTFV-driven** — every design decision optimizes for reducing time-to-first-value
- **No implementation** — produces the onboarding design document, not the actual product changes
- **Progressive disclosure** — never overwhelm users; introduce complexity only after core value is delivered
- **Evidence-based targets** — activation and completion rates must reference industry benchmarks, not guesses
- **Length follows the reader** — no filler sections and no repeated summaries; the document is as long as the AC needs to act on it.
## Rationalization Resistance

### Core rules

1. **Define the activation event before designing onboarding**, because every step exists to move users toward it.
2. **Include measurement setup in the design**, because without it the flow can't be optimized.

### Rationalization Table

| Excuse the Model Generates | Reality |
|---|---|
| "Standard onboarding works for everyone" | Every product has different activation events. Customize. |
| "Measurement can wait" | Without measurement, you can't optimize. |

### Red Flags

- Designing flows without understanding the product → understand the product first.
- Skipping the activation event definition → define it; activation drives everything.


## Integration

| Direction | Skills |
|-----------|--------|
| **Called By** | User directly |
| **Calls** | — |
| **Consumes** | Product context, KPIs from `bp-metrics` |
| **Produces** | Onboarding flow design, activation events, measurement plan |

## Error Recovery

| Situation | Detection | Response | Escalation |
|-----------|-----------|----------|------------|
| Ambiguous product description | Cannot determine product type or core value | Ask AC one clarifying question about the product's primary user and main action | If still unclear, proceed with best-guess assumptions and flag them in deliverable |
| No comparable benchmarks exist | Product type is novel with no industry data | Use closest analogous product category for benchmarks | Flag benchmark uncertainty in success criteria; recommend establishing baselines through initial launch data |
| AC rejects criteria 3+ times | Revision round limit reached | Finalize with the best available version incorporating all AC feedback | Note open items and unresolved disagreements in the deliverable |
| Product has multiple distinct user types | More than 3 personas identified | Focus on primary and secondary personas; note additional personas as future work | Design segment-specific onboarding paths for top 2; outline framework for remaining segments |
| No activation event correlates with retention | Historical data shows no clear retention predictor | Propose candidate activation events based on product value hypothesis | Recommend running activation analysis after launch with real user data |
| Onboarding flow exceeds 7 steps | Core path design exceeds recommended maximum | Split into core path (3-5 steps) and extended path (post-activation) | Present both versions to AC; recommend the shorter path with deferred steps |
## Edge Cases

| Scenario | Handling |
|----------|----------|
| B2B product with admin setup and end-user onboarding | Design two parallel onboarding flows: admin setup (account config, team creation, integrations) and end-user activation (first value moment); link them with handoff triggers |
| API/developer tool with no UI | Design onboarding around documentation, quickstart guides, and first API call; replace UI patterns with CLI/SDK examples and webhook events |
| Marketplace with two-sided onboarding | Design separate flows for supply side (sellers/providers) and demand side (buyers/consumers); identify the critical side to onboard first |
| Product with mandatory compliance training | Integrate compliance steps without blocking TTFV; use parallel paths where training runs alongside value discovery |
| Free-to-paid conversion onboarding | Design two activation events: free-tier value moment and paid-tier value moment; ensure free-tier onboarding naturally leads toward paid features |
| Re-onboarding after major product update | Design a lightweight re-onboarding flow that highlights new features without repeating basics; use changelog + guided tour pattern |
## Session Artifacts

| Artifact | Location | Created By | Consumed By |
|----------|----------|------------|-------------|
| Onboarding design document | Presented in conversation | Phase 7 | AC, product team, engineering, design |
| Success criteria | Embedded in design document | Phase 2 | Phases 3-7, AC |
| Activation event definitions | Embedded in design document | Phase 3 | Phases 4, 6, 7, AC |
| Content specifications | Embedded in design document | Phase 5 | Design team, copywriting team |
| Measurement framework | Embedded in design document | Phase 6 | Analytics team, product team, AC |
| A/B test plan | Embedded in design document | Phase 6 | Growth team, product team |

## References

- **[Onboarding Design](references/onboarding-design.md)** — TTFV frameworks, progressive disclosure, activation events, step design patterns, measurement models, health score design, A/B testing methodology, segment-specific patterns
