---
name: checkpoint
description: >
  Use when the user wants to check progress on active outcomes, needs metrics
  compared against acceptance-criteria targets, or needs a status report for
  leadership. Also use when the user asks "how are we doing", "where do we
  stand", or "show me a progress report". Triggers on /acit:checkpoint [outcome-name].
disable-model-invocation: true
argument-hint: "[outcome-name]"
license: MIT
compatibility: Claude Code, Codex CLI, Antigravity CLI. Optional tools are used when installed.
metadata:
  acit-domain: core
  acit-tier: fast
  acit-side-effects: none
effort: low
---

# checkpoint — Progress Checkpoint Report

## Overview

Produces a structured checkpoint report that tells leadership exactly where every active outcome stands relative to its acceptance criteria. Designed to run at any cadence -- after a sprint, before a stakeholder sync, or on demand.

## When NOT to Use

- **Quick status glance** → use `/acit:status` (lighter, no agent overhead)
- **Deep-dive a specific metric** → use `/acit:bi-analyze` (focused analytics)
- **Go/no-go decision** → checkpoints report but don't trigger gates; use the stage gate in `/acit:run`
- **No active outcomes exist** → nothing to report on; create one with `/acit:outcome` first
- **Financial tracking** → use `/acit:fn-track` (unit economics, burn rate, runway)

## Workflow

| Phase | Name | Mode | Description |
|-------|------|------|-------------|
| 1 | **Scope** | Autonomous | Identify target outcome(s) from argument or discover all active outcomes |
| 2 | **Aggregate** | Autonomous | Spawn progress-aggregator agent to collect domain states, artifacts, and blockers |
| 3 | **Evaluate** | Autonomous | Spawn metric-evaluator agent to compare current metrics against acceptance-criteria targets |
| 4 | **Report** | Autonomous | Compile checkpoint report: summary, metrics vs targets, risks, escalations, criteria status |
| 5 | **Deliver** | Autonomous | Present report to AC, highlight items requiring decision or escalation |

## Phase Details

### Phase 1 -- Scope

- If `[outcome-name]` is provided, resolve it to a specific outcome directory or identifier.
- If omitted, scan for all outcomes with status `"active"` or `"implementing"`.
- If no active outcomes are found, report that and exit.

### Phase 2 -- Aggregate

Invoke the progress-aggregator agent to walk each domain and collect:
- Current status of each task or work stream
- Artifacts produced since last checkpoint
- Open blockers and their age
- Decisions made since last checkpoint

For agent definition, read [../../agents/progress-aggregator.md](../../agents/progress-aggregator.md).

### Phase 3 -- Evaluate

Invoke the metric-evaluator agent to:
- Map each acceptance criterion to its current measured value
- Compare measured values against target thresholds
- Flag criteria that are off-track or at risk
- Identify positive and negative trends

For agent definition, read [../../agents/metric-evaluator.md](../../agents/metric-evaluator.md).

### Phase 4 -- Report

Assemble the checkpoint report using the standard template and field definitions in [references/checkpoint-format.md](references/checkpoint-format.md).
### Trend Analysis

When prior checkpoint data exists in `.acit/outcomes/<outcome>/`:

1. **Compare metrics** — current vs. previous checkpoint values
2. **Compute velocity** — rate of change per time period
3. **Project trajectory** — at current velocity, will the target be met by deadline?
4. **Flag inflections** — any metric that changed direction (was UP, now DOWN) gets highlighted

If no prior checkpoint exists, mark all trends as "BASELINE" instead of UP/FLAT/DOWN.

### Goal-Conditioned Recommendations

When evidence genuinely supports multiple valid courses of action, present recommendations conditioned on the AC's primary goal:

```text
If optimizing for speed: [recommendation]
If reducing risk: [recommendation]
If maximizing learning: [recommendation]
```

Use this format ONLY when evidence supports divergent valid paths. If one clear recommendation exists, state it directly.

### Phase 5 -- Deliver

- Present the full report inline.
- If any criteria are flagged RED, open with an escalation summary.
- If all criteria are GREEN, lead with the progress headline.
- End with explicit asks: decisions needed, resources requested, blockers requiring AC intervention.

## Constraints

- **Read-only** -- this skill never modifies source code or outcome artifacts
- **Evidence over claims** -- every metric value must cite its source (test output, log, file path)
- **Max 3 collection attempts** -- if a domain's state cannot be determined after 3 attempts, mark it UNKNOWN and escalate
- **Report freshness** -- all data in the report must be from the current run; never cache or reuse prior checkpoint data
## Rationalization Resistance

### Iron Laws

1. **NEVER fabricate metrics.** If data is missing, report "UNKNOWN" — never estimate or use user guesses as measured values.
2. **NEVER skip the metric-evaluator agent.** Every checkpoint must have measured values vs targets, even if partial.

### Rationalization Table

| Excuse the Model Generates | Reality |
|---|---|
| "I can summarize from memory" | Always re-read .acit/ files. Memory drifts; files are source of truth. |
| "Metrics haven't changed since last time" | Measure anyway. Staleness itself is a finding worth reporting. |
| "Only one outcome, so a simple summary is fine" | Same structure regardless of count. Consistency enables comparison over time. |
| "The AC just wants a quick update" | Quick ≠ shallow. Use the full report structure; it's already designed to be scannable. |

### Red Flags

- "If you find yourself writing metric values without reading the actual data files, STOP." → Read the source files. Report what's there, not what you remember.
- "If you find yourself skipping the progress-aggregator agent to save time, STOP." → The agent exists to prevent blind spots in domain coverage.

## Error Recovery

| Situation | Detection | Response | Escalation |
|-----------|-----------|----------|------------|
| Domain state cannot be determined | Progress aggregator fails after 3 read attempts | Mark domain as UNKNOWN in report; add to escalation requests | AC reviews: manually provide state or investigate |
| Metric measurement produces inconsistent results | Different values across runs for same criterion | Report both values with discrepancy noted | Flag as measurement reliability issue; recommend fixing instrumentation |
| Prior checkpoint data missing | No previous checkpoint file found | Mark all trends as BASELINE; note first checkpoint | N/A — normal for first checkpoint |
| Acceptance criteria definition is ambiguous | Metric evaluator cannot map criterion to measurable value | Mark as UNKNOWN; add to escalation requests for AC to clarify | AC redefines criterion with measurable threshold |
| GREEN → RED in single interval | Metric evaluator detects sudden regression | Highlight prominently in report opening; add to escalation | Potential regression; recommend immediate investigation |
| More than 50% criteria YELLOW/RED | Metric evaluator counts status distribution | Open report with systemic risk warning | Recommend scope review or timeline extension |
## Edge Cases

| Scenario | Handling |
|----------|----------|
| No active outcomes found | Report "No active outcomes" and exit cleanly |
| Outcome has no acceptance criteria defined | Report domain progress only; note missing criteria in escalation requests |
| Multiple outcomes requested simultaneously | Generate separate report sections per outcome; combined summary at top |
| Outcome is in very early stage (Stage 0-1) | Report available context only; skip metrics comparison for undefined metrics |
| Outcome metadata.json has unexpected schema | Gracefully degrade; report available fields, mark missing as "—" |
## Integration

| Direction | Skills |
|-----------|--------|
| **Called By** | `run` (Stage 5) |
| **Calls** | `progress-aggregator` (agent), `metric-evaluator` (agent) |
| **Consumes** | `.acit/outcomes/*/metadata.json`, `.acit/outcomes/*/orchestrator-state.md`, `.acit/outcomes/*/tasks.md` |
| **Produces** | Checkpoint report (conversation output, not persisted to file) |

## Session Artifacts

| Artifact | Location | Created By | Consumed By |
|----------|----------|------------|-------------|
| Checkpoint report | Inline presentation to AC | This skill | AC (decision making), retro (historical reference) |
| Domain status records | Internal (not persisted) | Progress aggregator agent | Metric evaluator agent, report compiler |
| Metric evaluations | Internal (not persisted) | Metric evaluator agent | Report compiler |

## References

- **[metric-evaluator Prompt Template](../shared-references/agent-templates/metric-evaluator-prompt.md)** — Structured prompt template with {{placeholder}} variables

- **[progress-aggregator Prompt Template](../shared-references/agent-templates/progress-aggregator-prompt.md)** — Structured prompt template with {{placeholder}} variables

- **[Checkpoint Format](references/checkpoint-format.md)** -- Report template, field definitions, and status color rules
- **[Progress Aggregator](../../agents/progress-aggregator.md)** -- Agent that collects domain states
- **[Metric Evaluator](../../agents/metric-evaluator.md)** -- Agent that evaluates metrics against targets
