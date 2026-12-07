---
name: bp-pivot
description: >
  Use when the user's metrics are underperforming, an experiment failed, or a
  strategic change is needed. Also use when the user says "should we pivot",
  "this isn't working", or "evaluate our options".
  Triggers on /acit:bp-pivot <outcome>.
argument-hint: "<outcome>"
license: MIT
compatibility: Claude Code, Codex CLI, Antigravity CLI. Optional tools are used when installed.
metadata:
  acit-domain: bp
  acit-tier: balanced
  acit-side-effects: none
effort: medium
---

# bp-pivot -- Strategic Pivot Analysis

## Overview

Evaluates whether your current strategy needs a fundamental change in direction. Takes a business outcome or signal, loads relevant metrics, analyzes what is and is not working, maps the situation against proven pivot types, and produces a ranked recommendation through interactive evaluation with the user.

---

## Constraints

- **Interactive** — Phases 2 and 4 require user participation; Phases 1, 3, and 5 are autonomous
- **Evidence-based** — Every diagnosis and recommendation must cite specific metrics or experiment results provided by the user
- **No implementation** — This skill produces a pivot recommendation, not code or product changes
- **Framework-grounded** — All pivot types come from the Lean Startup pivot taxonomy (10 types); no invented categories
- **Max 5 candidates** — Phase 3 filters to the most relevant options to keep evaluation manageable
- **Pivot accounting required** — Every recommendation must include measurable criteria to evaluate whether the pivot is working
- **Persevere option always present** — The analysis must always include "persevere with adjustments" as a baseline option
- **Length follows the reader** — no filler sections and no repeated summaries; the document is as long as the AC needs to act on it.
## Rationalization Resistance

### Core rules

1. **Base any pivot recommendation on data**, because gut feelings aren't pivot criteria.
2. **Run the persevere vs pivot decision matrix**, because it makes the trade-off explicit for the AC.

### Rationalization Table

| Excuse the Model Generates | Reality |
|---|---|
| "The AC wants to pivot, so just pivot" | Data must support the decision. Present the matrix. |
| "The market clearly shifted" | Quantify the shift. Clear to whom? Show evidence. |
| "We've been at this too long" | Time spent isn't a pivot reason. Metrics are. |

### Red Flags

- Recommending a pivot without data analysis → analyze first.
- Skipping the decision matrix → structure the decision with it.


## Integration

| Direction | Skills |
|-----------|--------|
| **Called By** | `run` (Step 5.7), user directly |
| **Calls** | — |
| **Consumes** | `.acit/outcomes/<slug>/metadata.json`, metric data |
| **Produces** | Pivot recommendation, next steps |

## Error Recovery

| Situation | Detection | Response | Escalation |
|-----------|-----------|----------|------------|
| Insufficient metrics data | User cannot provide numbers for key metrics | Use qualitative signals (user feedback, team observations); note reduced confidence | Recommend instrumentation before pivot decision if data gaps are critical |
| No pivot type fits well | All 10 types score low relevance to the diagnosed root causes | Consider that the problem may be execution, not strategy | Recommend "persevere with adjustments" and specify what to change |
| User scores conflict with evidence | User rates a pivot highly on feasibility but evidence suggests otherwise | Surface the discrepancy diplomatically; present evidence | Let user override but document the risk |
| Root cause disagreement | Phase 2 produces no agreed-upon root causes after 3 rounds | Summarize the perspectives and proceed with both hypotheses | Note in recommendation that the diagnosis is uncertain |
| Emotional attachment to current direction | User resists all pivot options despite clear evidence | Present the data neutrally; frame pivot as learning, not failure | Include "cost of delay" analysis — what happens if you persevere for 3 more months |
| Multiple equally-scored pivots | Two or more candidates tie in Phase 4 scoring | Apply tiebreakers: speed to learn > asset leverage > reversibility | Present both to AC with the tiebreaker analysis |
## Edge Cases

- **Empty input**: If `<outcome>` is blank, ask for the specific signal or metric that triggered pivot consideration
- **Too early for pivot**: If the business is less than 3 months old with minimal data, recommend completing a validation cycle first (refer to `bp-validate`)
- **Already pivoted recently**: If the user mentions a recent pivot, assess whether enough time has passed to evaluate its effect before considering another change
- **External shock**: If the trigger is an external event (regulation, pandemic, competitor acquisition), weight the "Technology" and "Channel" pivot types higher
- **Founder disagreement**: If the user indicates co-founders disagree on direction, recommend a structured evaluation process and suggest all stakeholders participate in Phase 4 scoring
---

## Quick Start

```
/acit:bp-pivot <outcome>
```

Where `<outcome>` describes the signal prompting pivot consideration (e.g., "users sign up but never return", "enterprise clients want features we don't have", "CAC is 3x LTV").


## When NOT to Use

- **Things going well** → use `/acit:checkpoint` for progress tracking
- **Need more data** → use `/acit:bi-analyze` first
- **Starting fresh** → use `/acit:run` (pivot modifies existing outcomes)
- **Retrospective** → use `/acit:retro` (pivot looks forward; retro looks back)

## Workflow

| Phase | Name | Mode | Description |
|-------|------|------|-------------|
| 1 | **Load Context** | Autonomous | Gather metrics, experiment results, and prior assumptions from user input |
| 2 | **Diagnose** | Interactive | Analyze what is working vs. what is not; confirm root causes with user |
| 3 | **Generate Options** | Autonomous | Map situation to pivot types; produce 3-5 ranked pivot candidates |
| 4 | **Evaluate** | Interactive | Walk through each candidate with user; score on feasibility, risk, upside |
| 5 | **Recommend** | Autonomous | Synthesize evaluation into a single recommendation with action plan |

---

## Phase 1: Load Context

Gather everything needed to diagnose the situation:

- **Outcome statement**: The `<outcome>` argument — the signal that triggered pivot consideration.
- **Metrics snapshot**: Ask the user for current numbers — revenue, users, retention, CAC, LTV, engagement, conversion rates, or whatever is relevant.
- **Experiment history**: What has been tried? What were the hypotheses and results?
- **Original assumptions**: What was the founding thesis? Which assumptions have been validated or invalidated?

Compile into a structured context block for use in later phases.

<pivot_assessment name="diagnosis">

## Phase 2: Diagnose

Present findings back to the user in two columns:

| Working | Not Working |
|---------|-------------|
| (items with evidence) | (items with evidence) |

For each "not working" item, propose a root cause hypothesis. Ask the user to confirm, refine, or reject each one. The goal is to reach agreement on 2-4 core problems before generating pivot options.

For each "not working" item, classify the blocker: is it assumed, mutable, temporal, or immutable? See [../shared-references/barrier-taxonomy.md](../shared-references/barrier-taxonomy.md). Mutable blockers are candidates for fixing rather than pivoting.

### Persevere vs Pivot Decision Matrix

Before generating pivot options, explicitly evaluate whether persevering is the right choice:

| Criterion | Persevere Signal | Pivot Signal |
|-----------|-----------------|-------------|
| Core metrics trend | Improving, even slowly | Flat or declining after 3+ iterations |
| Root cause | Execution (team, process, tactics) | Strategy (wrong market, wrong problem, wrong model) |
| Experiment exhaustion | Untested hypotheses remain | Key hypotheses invalidated by repeated experiments |
| Customer signal | Problem confirmed, solution needs iteration | Problem itself is questioned |
| Runway | Sufficient to run 3+ more experiments | Insufficient for current trajectory to reach viability |

**UX rules:**
- Present one root cause hypothesis at a time
- Accept confirmation, refinement, or rejection
- Summarize agreed root causes before moving to Phase 3
- Present the persevere-vs-pivot assessment before moving to Phase 3

</pivot_assessment>

<pivot_assessment name="option_generation">

## Phase 3: Generate Options

For the pivot type framework, read [references/pivot-framework.md](references/pivot-framework.md).

### Pivot Taxonomy

For the full pivot taxonomy (all 10 Lean Startup pivot types with definitions, signals, examples, and evaluation criteria), read [references/pivot-framework.md](references/pivot-framework.md).

Using the diagnosed root causes, map the situation against all 10 pivot types. Filter to the 3-5 most relevant types and for each produce:

- **Pivot type** and one-line definition
- **How it applies** to this specific situation
- **What changes** vs. what stays the same
- **Key risk** — the biggest thing that could go wrong
- **Evidence needed** — what you would test first to validate
- **Rough effort** — low / medium / high
- **Reversibility** — can you undo this if it fails? (easy / hard / irreversible)

Always include "Persevere with adjustments" as a baseline option for comparison.

Present all candidates as a numbered list for Phase 4 evaluation.

</pivot_assessment>

<pivot_assessment name="evaluation">

## Phase 4: Evaluate

Walk through each pivot candidate interactively:

1. Present the candidate summary
2. Ask the user to score **feasibility** (1-5), **risk tolerance** (1-5), and **upside potential** (1-5)
3. Capture any qualitative notes or concerns
4. After scoring all candidates, show a comparison table:

| # | Pivot Type | Feasibility | Risk | Upside | Total | Notes |
|---|-----------|-------------|------|--------|-------|-------|

Allow the user to adjust scores or eliminate candidates before proceeding.

</pivot_assessment>

<pivot_assessment name="recommendation">

## Phase 5: Recommend

Synthesize the evaluation into a single recommendation:

- **Recommended pivot**: The highest-scoring candidate with rationale
- **Pivot statement**: One sentence — "We are pivoting from X to Y because Z"
- **What stays**: Assets, code, relationships, knowledge that carry forward
- **What changes**: Strategy, target, channel, product, or model shifts
- **90-day action plan**: 3-5 concrete next steps with owners and milestones
- **Kill criteria**: Measurable signals that this pivot is also not working (to avoid pivot-to-nowhere)
- **Alternative**: The second-best option if the primary recommendation is rejected

If no pivot scores well, recommend "persevere with adjustments" and explain what to change within the current strategy.

### Pivot Accounting

For the recommended pivot, define how to measure whether it is working:

| Timeframe | Success Metric | Target | Kill Criterion |
|-----------|---------------|--------|---------------|
| 30 days | [early signal] | [threshold] | [failure signal] |
| 60 days | [medium signal] | [threshold] | [failure signal] |
| 90 days | [validation metric] | [threshold] | [failure signal] |

Pivot accounting answers: "How do we know the pivot is working, and when do we know it is not?" This prevents the pivot-to-nowhere failure mode where the team changes direction without establishing new accountability.

### Goal-Conditioned Presentation

When 2+ pivot candidates score within 2 points of each other, present the recommendation conditioned on the AC's primary goal:

```text
If optimizing for speed to market: [recommendation + rationale]
If reducing risk of failure: [recommendation + rationale]
If maximizing learning: [recommendation + rationale]
```

Use this format only when evidence genuinely supports multiple valid pivots. If one candidate clearly leads, state it directly.

</pivot_assessment>

---

<session_artifacts>

## Session Artifacts

| Artifact | Created In | Location | Consumed By |
|----------|-----------|----------|-------------|
| Context block (metrics, experiments, assumptions) | Phase 1 | Session output | Phases 2-5 |
| Diagnosed root causes (agreed with user) | Phase 2 | Session output | Phase 3 option generation |
| Persevere-vs-pivot assessment | Phase 2 | Session output | Phase 3, Phase 5 |
| Ranked pivot candidates (3-5) | Phase 3 | Session output | Phase 4 evaluation |
| Scored evaluation table | Phase 4 | Session output | Phase 5 recommendation |
| Pivot recommendation with action plan | Phase 5 | Session output (final deliverable) | AC decision; downstream `bp-validate` for new direction |
| Pivot accounting table (30/60/90 day metrics) | Phase 5 | Session output | Ongoing pivot evaluation |

</session_artifacts>

## Output Format

The final deliverable is a structured markdown document:

```
## Pivot Analysis: <Outcome>

### Context
- Outcome signal, key metrics, experiment history, original assumptions

### Diagnosis
- Working vs not working table
- Agreed root causes

### Persevere vs Pivot Assessment
- Matrix evaluation with evidence

### Pivot Candidates
- Ranked list with scores (feasibility, risk, upside)

### Recommendation
- Recommended pivot (or persevere) with rationale
- Pivot statement: "We are pivoting from X to Y because Z"
- What stays, what changes
- 90-day action plan
- Pivot accounting table (30/60/90 day success metrics and kill criteria)
- Alternative recommendation
```
## References

- **[Pivot Framework](references/pivot-framework.md)** — All 10 Lean Startup pivot types with definitions, signals, examples, and evaluation criteria
- **[Barrier Taxonomy](../shared-references/barrier-taxonomy.md)** — Blocker classification: assumed, mutable, temporal, immutable
