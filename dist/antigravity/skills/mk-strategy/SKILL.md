---
name: mk-strategy
description: >
  Use when the user needs a go-to-market marketing strategy, wants channel analysis
  and content planning, or needs a growth plan. Also use when the user says "how do
  we reach customers", "marketing plan", or "GTM strategy".
  Triggers on /acit:mk-strategy <outcome>.
argument-hint: "<outcome>"
license: MIT
compatibility: Claude Code, Codex CLI, Antigravity CLI. Optional tools are used when installed.
metadata:
  acit-domain: mk
  acit-tier: balanced
  acit-side-effects: none
effort: medium
---

# mk-strategy — Go-to-Market Strategy Builder


## Overview

Build a complete, evidence-based marketing strategy anchored to a single measurable business outcome.

## Quick Start

```
/acit:mk-strategy <outcome>
```

Where `<outcome>` is the business goal, e.g. "1000 paying users in 6 months" or "launch B2B SaaS in DACH region".


## When NOT to Use

- **Content creation** → use `/acit:mk-content`
- **Email campaigns** → use `/acit:mk-email`
- **Sales funnel** → use `/acit:sl-funnel`
- **Personal brand** → use `/acit:pb-strategy`

## Workflow

| Phase | Name | Mode | Description |
|-------|------|------|-------------|
| 1 | **Outcome & ICP** | Interactive | Clarify the outcome, define Ideal Customer Profile, confirm positioning |
| 2 | **Acceptance Criteria** | Interactive | AC proposes success metrics; user approves before execution |
| 3 | **Channel Analysis** | Autonomous | Evaluate organic and paid channels against ICP and budget |
| 4 | **Content Strategy** | Autonomous | Define pillars, calendar, distribution, audience-content fit |
| 5 | **Growth Loops** | Autonomous | Design self-reinforcing loops (viral, content, paid, sales) |
| 6 | **Budget & Allocation** | Interactive | Propose budget split across channels; user confirms |
| 7 | **Measurement Plan** | Autonomous | KPIs, dashboards, review cadence, kill criteria |
| 8 | **Strategy Document** | Autonomous | Synthesize all phases into a single actionable strategy |

---

<strategy_phase>

## Phase 1: Outcome & ICP

Parse `$ARGUMENTS` as the desired business outcome. Then gather context interactively:

1. **Outcome sharpening** — restate the outcome as a SMART goal (Specific, Measurable, Achievable, Relevant, Time-bound). Ask the user to confirm or adjust.
2. **ICP definition** — ask 3-5 questions one at a time (numbered options, defaults, "Other"):
   - Who is the buyer? (role, seniority, company size)
   - What pain does the product solve for them?
   - Where do they already spend attention? (communities, media, events)
   - What is the current stage? (pre-launch, early traction, scaling)
   - B2B vs B2C vs hybrid?
3. **Positioning statement** — draft a one-sentence positioning statement and present for approval.

Save answers internally for use in later phases.

</strategy_phase>

<strategy_phase>

## Phase 2: Acceptance Criteria

Propose 5-8 measurable acceptance criteria that define "strategy complete and actionable." Examples:

- Channel plan covers at least 3 channels with projected CAC
- Content calendar spans 90 days with weekly cadence
- At least 2 growth loops documented with trigger metrics
- Budget allocation totals 100% with per-channel justification
- Measurement plan includes leading and lagging indicators

Present to the user. Proceed only after explicit approval. If the user wants changes, revise and re-present.

</strategy_phase>

<strategy_phase>

## Phase 3: Channel Analysis

For channel evaluation frameworks and the full channel list, read [references/channel-analysis.md](references/channel-analysis.md).

Evaluate each candidate channel against the ICP from Phase 1:

1. Score channels on reach, cost, time-to-result, ICP fit, and defensibility
2. Separate organic vs paid
3. Rank by expected ROI for the stated outcome
4. Recommend a primary channel, 2 secondary channels, and 1 experimental channel
5. Note channels explicitly excluded and why
6. Apply channel attribution modeling (first-touch, last-touch, multi-touch) appropriate to the business model

</strategy_phase>

<strategy_phase>

## Phase 4: Content Strategy

For content pillars, calendar templates, and distribution frameworks, read [references/content-strategy.md](references/content-strategy.md).

Build a content strategy aligned to the channels selected in Phase 3:

1. Define 3-5 content pillars tied to ICP pain points
2. Map pillar to funnel stage (awareness, consideration, decision)
3. Draft a 90-day content calendar with format, channel, and cadence
4. Specify distribution plan per content piece
5. Define content success metrics

</strategy_phase>

<strategy_phase>

## Phase 5: Growth Loops

For loop archetypes, design patterns, and metrics, read [references/growth-loops.md](references/growth-loops.md).

Design at least 2 self-reinforcing growth loops:

1. Identify which loop types fit the business model
2. Map each loop: trigger -> action -> output -> re-trigger
3. Estimate loop cycle time and expected compounding rate
4. Define the metric that proves each loop is working
5. Identify the bottleneck most likely to break each loop
6. For PLG models, evaluate viral loops, network effects, and freemium conversion paths

</strategy_phase>

<strategy_phase>

## Phase 6: Budget & Allocation

Propose a budget allocation across all recommended channels and activities:

1. Allocate percentages (must total 100%)
2. Justify each allocation relative to expected CAC and LTV
3. Include a "minimum viable budget" scenario and a "scale" scenario
4. Flag any channel that requires upfront tooling or setup cost

Present to the user for approval. Revise if needed.

</strategy_phase>

<strategy_phase>

## Phase 7: Measurement Plan

Build the measurement framework:

1. Define 3-5 north-star and supporting KPIs
2. Map each KPI to a data source and collection method
3. Set review cadence (weekly, monthly, quarterly)
4. Define kill criteria — when to stop investing in a channel
5. Propose a dashboard structure (sections, key charts)

For CRO and funnel optimization guidance, read [references/cro.md](references/cro.md).

</strategy_phase>

<strategy_phase>

## Phase 8: Strategy Document

Synthesize all phases into a single Markdown strategy document:

```
## Executive Summary
## Business Outcome (SMART)
## Ideal Customer Profile
## Positioning
## Channel Strategy
## Content Strategy
## Growth Loops
## Budget Allocation
## Measurement Plan
## 90-Day Action Plan
## Risks & Mitigations
## Appendix: Acceptance Criteria Checklist
```

Verify every acceptance criterion from Phase 2 is satisfied. Present the final document to the user.

**Synthesis guidance:** The Executive Summary should distill the entire strategy into 3-5 sentences. Example opening: "To achieve [SMART outcome], we will focus on [primary channel] supported by [secondary channels], targeting [ICP summary]. Our 90-day plan prioritizes [top 2 actions] with a total budget of [amount] and a kill criterion of [metric threshold]."

</strategy_phase>

---

## Constraints

- **Interactive phases (1, 2, 6)** require user participation — never assume answers
- **One question at a time** in interactive phases; numbered options with defaults
- **Evidence over claims** — every channel recommendation needs a reason grounded in ICP data
- **Max 3 attempts** per subtask before escalating to the user
- **No implementation** — this skill produces strategy, not execution (no ad accounts, no publishing)
- **Budget-agnostic by default** — work with whatever budget the user provides; if none given, ask
- **Length follows the reader** — no filler sections and no repeated summaries; the document is as long as the AC needs to act on it.
## Rationalization Resistance

### Core rules

1. **Align the strategy with the ICP before choosing channels**, because marketing without a defined audience wastes budget.
2. **Include a measurement plan in every strategy**, because without metrics the AC can't tell what to keep or cut.

### Rationalization Table

| Excuse the Model Generates | Reality |
|---|---|
| "Focus on social media" | Channel analysis first. Social may not be the right channel. |
| "The strategy is clear, skip measurement" | Without measurement, you can't optimize. |

### Red Flags

- Picking channels without analysis → analyze first.
- Skipping the measurement plan → add it; every strategy needs metrics.


## Integration

| Direction | Skills |
|-----------|--------|
| **Called By** | `run` (Stage 4) |
| **Calls** | — |
| **Consumes** | `.acit/outcomes/<slug>/outcome.md`, ICP from `bp-validate` |
| **Produces** | Marketing strategy doc, channel plan, 90-day action plan |

## Error Recovery

| Situation | Detection | Response | Escalation |
|-----------|-----------|----------|------------|
| User provides vague or single-word outcome | Outcome cannot be restated as SMART goal | Ask clarifying questions: timeline, metric, target number | After 3 attempts, proceed with best interpretation and note assumptions |
| ICP definition is contradictory (e.g., B2B + mass consumer) | Conflicting signals in buyer description | Present the contradiction explicitly and ask user to resolve | Escalate to user with two alternative ICP framings |
| No benchmark data available for niche vertical | Web search returns no relevant CAC/LTV benchmarks | Use adjacent-vertical benchmarks and flag the substitution | Note data gap in strategy document, recommend primary research |
| Channel scoring produces a tie | Two or more channels score identically | Apply tiebreaker: defensibility first, then ICP reach | Present both options to user for final selection |
| Budget is unrealistically low for stated outcome | Budget cannot cover minimum viable channel mix | Present minimum viable budget estimate with justification | Escalate to user to adjust either budget or outcome scope |
| User rejects acceptance criteria 3 times | Three revision rounds completed without approval | Summarize disagreements and ask for open-ended direction | Pause workflow; request user to draft their own criteria as starting point |
## Edge Cases

| Scenario | Handling |
|----------|----------|
| Pre-revenue startup with no historical data | Use industry benchmarks exclusively; flag all projections as estimates; recommend rapid experimentation over long-term commitments |
| Highly regulated industry (healthcare, finance) | Add compliance review step before channel recommendations; flag channels requiring legal review (e.g., paid health claims) |
| International / multi-market strategy | Split channel analysis by geography; note platform availability differences (e.g., no Google Ads in China); recommend localization |
| Solo founder with zero marketing team | Constrain recommendations to channels manageable by one person; prioritize automation-friendly channels; flag capacity limits |
| Marketplace / two-sided platform | Run separate ICP and channel analysis for supply and demand sides; identify cross-side growth loops |
| Pivot scenario — existing product, new market | Audit existing content/channels for reusability; prioritize quick-win channels to validate new market fit |
## Session Artifacts

| Artifact | Location | Created By | Consumed By |
|----------|----------|------------|-------------|
| SMART outcome statement | Phase 1 output | Outcome & ICP phase | All subsequent phases |
| ICP definition document | Phase 1 output | Outcome & ICP phase | Channel Analysis, Content Strategy, Growth Loops |
| Acceptance criteria list | Phase 2 output | Criteria Proposal phase | Phase 8 verification |
| Scored channel matrix | Phase 3 output | Channel Analysis phase | Budget & Allocation, Measurement Plan |
| Content pillar map + 90-day calendar | Phase 4 output | Content Strategy phase | Strategy Document |
| Growth loop diagrams with metrics | Phase 5 output | Growth Loops phase | Measurement Plan, Strategy Document |
| Budget allocation table | Phase 6 output | Budget & Allocation phase | Strategy Document |
| KPI dashboard specification | Phase 7 output | Measurement Plan phase | Strategy Document |
| Final strategy document | Phase 8 output | Strategy Document phase | User / execution team |

## References

- **[Channel Analysis](references/channel-analysis.md)** — Channel evaluation framework, attribution modeling, 10+ channels with scoring criteria
- **[Content Strategy](references/content-strategy.md)** — Content pillars, calendar, distribution, measurement
- **[Growth Loops](references/growth-loops.md)** — Loop archetypes, PLG patterns, community-led growth, design patterns, metrics, examples
- **[CRO](references/cro.md)** — Landing pages, CTA design, A/B testing, funnel optimization
