---
name: fn-track
description: >
  Use when the user wants to compare financial actuals against projections, needs
  burn rate analysis, or wants runway updates. Also use when the user says "how's
  the budget", "are we on track financially", or "update financial tracking".
  Triggers on /acit:fn-track <period>.
disable-model-invocation: true
allowed-tools: Read, Grep, Glob
argument-hint: "<period>"
license: MIT
compatibility: Claude Code, Codex CLI, Antigravity CLI. Optional tools are used when installed.
metadata:
  acit-domain: fn
  acit-tier: balanced
  acit-side-effects: none
effort: medium
---

# fn-track — Financial Model Tracking


## Overview

Reads financial model outputs and actuals, compares them side-by-side, flags
significant variances with root cause categorization, and reports current burn
rate, burn multiple, and runway status across multiple scenarios.

---

## Constraints

- **Read-only** — this skill never writes or modifies any file.
- **No agents** — runs entirely in the main context.
- **No references** — all logic is self-contained in this file.
- **Graceful degradation** — missing files or fields produce `--`, never errors.
- **Fast** — no heavy analysis; just read, compute, and render.
- **No forecasting** — reports what the model already projected vs what actually happened. Does not create new projections or modify the model.
- **Variance depth** — every flagged variance must include a root cause category.
- **Multi-scenario runway** — runway is always reported for best, base, and worst case.
## When NOT to Use

- **Building the financial model** → use `/acit:fn-model`
- **Business metrics** → use `/acit:bp-metrics`
- **Product analytics** → use `/acit:bi-analyze`
- **Progress checkpoint** → use `/acit:checkpoint`

## Workflow

| Step | Action | Description |
|------|--------|-------------|
| 1 | **Discover** | Locate financial model files and actuals data |
| 2 | **Load Model** | Read projected figures from the financial model |
| 3 | **Load Actuals** | Read actual figures from actuals data sources |
| 4 | **Compare** | Build actuals vs projections table and compute variances |
| 5 | **Analyze** | Root cause categorization of significant variances |
| 6 | **Burn Rate** | Compute current burn rate and burn multiple from actuals |
| 7 | **Runway** | Calculate best/base/worst case runway scenarios |
| 8 | **Render** | Print the full tracking report with investor update summary |

---

## Step 1 — Discover Financial Files

Search for financial model and actuals data:

```
Glob .fn/model/**/*.{json,csv,md}
Glob .fn/actuals/**/*.{json,csv,md}
```

If no model files exist, report:

> No financial model found in `.fn/model/`. Create one with `/acit:fn-model`.

Then stop.

If no actuals files exist, report:

> No actuals data found in `.fn/actuals/`. Add actuals before tracking.

Then stop.

---

## Step 2 — Load Model Projections

Read the financial model output files. Extract projected figures for the
current and recent periods:

| Field | Description |
|-------|-------------|
| **Period** | Month or quarter identifier (e.g., `2026-Q1`, `2026-03`) |
| **Revenue** | Projected revenue for the period |
| **Expenses** | Projected total expenses (broken down by category if available) |
| **Net** | Projected net income / burn |
| **Cash** | Projected ending cash position |
| **Headcount** | Projected team size if modeled |
| **New ARR** | Projected new ARR added (for burn multiple calculation) |

Read the most recent model version. If multiple versions exist, use the one
with the latest timestamp.

---

## Step 3 — Load Actuals

Read actuals data files. Extract actual figures matching the same periods as
the model projections:

| Field | Description |
|-------|-------------|
| **Period** | Same period identifiers as the model |
| **Revenue** | Actual revenue received |
| **Expenses** | Actual total expenses (broken down by category if available) |
| **Net** | Actual net income / burn |
| **Cash** | Actual ending cash position |
| **Headcount** | Actual team size |
| **New ARR** | Actual new ARR added in period |

If actuals cover fewer periods than the model, only compare overlapping
periods.

---

## Step 4 — Compare: Actuals vs Projections

Build a comparison table for each overlapping period with columns: Period, Metric, Projected, Actual, Variance, Variance %. One row per metric per period.

**Variance calculation:**

- Variance = Actual - Projected
- Variance % = (Actual - Projected) / |Projected| * 100
- For revenue: positive variance is favorable, negative is unfavorable
- For expenses: negative variance is favorable, positive is unfavorable
- For net/cash: positive variance is favorable, negative is unfavorable

---

## Step 5 — Variance Analysis with Root Cause Categorization

<financial_layer type="variance_analysis">

Flag variances that exceed significance thresholds:

| Threshold | Classification |
|-----------|---------------|
| Within 5% | On track |
| 5% to 15% | Watch — note in report |
| Over 15% | Alert — highlight prominently |

### Root Cause Categories

See [references/root-cause-categories.md](references/root-cause-categories.md) for details.
### Variance Alert Format

For each flagged variance, report: metric and period, direction (favorable/unfavorable), magnitude (absolute and percentage), root cause category (from the six above), and category breakdown if expense categories are available. Present as a table with columns: Metric, Period, Variance %, Direction, Root Cause, Category Driver.

### Cumulative Variance Tracking

When multiple periods of actuals exist, also show cumulative YTD variance with columns: Metric, Projected YTD, Actual YTD, Cumulative Variance, Cumulative %. This reveals whether one-period variances are correcting over time or compounding.

</financial_layer>

---

## Step 6 — Burn Rate Status

<financial_layer type="burn_rate">

Compute the current monthly burn rate from actuals:

- **Gross Burn** = total monthly expenses (most recent period with actuals)
- **Net Burn** = expenses - revenue (most recent period with actuals)
- **Burn Trend** = compare last 3 months of net burn if available:
  increasing, decreasing, or stable

For burn multiple analysis, see [references/burn-multiple.md](references/burn-multiple.md).

## Step 7 — Runway Update

<financial_layer type="runway">

Calculate updated runway based on actual burn and cash position across three scenarios:

### Scenario Definitions

| Scenario | Burn Assumption | Revenue Assumption |
|----------|----------------|-------------------|
| **Best case** | Current burn, no new spending | Revenue continues at current MoM growth |
| **Base case** | Burn grows at 3-month trend rate | Revenue grows at 50% of recent MoM rate |
| **Worst case** | Burn grows at trend + 20% buffer | Revenue flat at current level |

### Runway Calculation

For each scenario:

- **Current Cash** = most recent actual cash position
- **Monthly Net Burn** = scenario-specific burn rate
- **Projected Runway** = current cash / net burn (months)
- **Model Runway** = what the model projected for runway at this point
- **Runway Delta** = projected runway - model runway (in months)

Present as a table with columns: Scenario, Monthly Net Burn, Runway (months), Model Projected, Delta. Include Current Cash below the table.

See [references/runway-calculation.md](references/runway-calculation.md) for additional calculation details.

When 3+ months of actuals exist, show how base-case runway has trended. Present as a table with columns: Month, Cash, Net Burn, Runway, Status. Include a Trend row summarizing the direction.

</financial_layer>

---

## Step 8 — Render Full Report

Print the complete tracking report combining all sections:

1. **Report Header** — date, period covered, data sources used
2. **Actuals vs Projections Table** (Step 4)
3. **Variance Alerts with Root Causes** (Step 5)
4. **Cumulative Variance** (Step 5, if multiple periods)
5. **Burn Rate Status and Burn Multiple** (Step 6)
6. **Runway Scenarios** (Step 7)
7. **Runway Trend** (Step 7, if 3+ months available)
8. **One-line Summary** — e.g., "Net burn is 21% above plan (Scope: unplanned hire). Base-case runway at 11.4 months (caution). Burn multiple 2.0x (moderate). 2 variance alerts flagged."
9. **Investor Update Summary** (see below)

### Investor Update Summary

When the report is complete, append a condensed investor update block with fields: Period, Cash Position, Runway (base case), Burn Multiple, Revenue vs Plan, Key Variance (one-sentence root cause), Outlook (one sentence). This block can be copied directly into investor update emails.

### Formatting Rules

- All currency values use `$X,XXX` format with commas
- Percentages show one decimal place
- Favorable variances are labeled as such; unfavorable variances are labeled
  as such (no color or emoji — plain text)
- If any data is missing or cannot be computed, show `--` and note the gap
- Sort variance alerts by magnitude (largest first)
- Runway always shows all three scenarios (best/base/worst)
---

## Rationalization Resistance

### Iron Laws

1. **NEVER modify financial data files. This skill is read-only tracking.**
2. **NEVER report runway without scenarios (base, optimistic, pessimistic).**

### Rationalization Table

| Excuse the Model Generates | Reality |
|---|---|
| "The projections need updating" | Read-only. Suggest /acit:fn-model for model updates. |
| "One runway scenario is enough" | Always report three scenarios. Optimism kills companies. |

### Red Flags

- "If you find yourself about to modify financial files, STOP." → Read-only. No exceptions.
- "If you find yourself reporting a single runway number, STOP." → Three scenarios minimum.


## Integration

| Direction | Skills |
|-----------|--------|
| **Called By** | `run` (Step 5.6), user directly |
| **Calls** | — |
| **Consumes** | Financial model from `fn-model`, actuals data |
| **Produces** | Variance report, burn rate status, runway update |

## Error Recovery

| Situation | Detection | Response | Escalation |
|-----------|-----------|----------|------------|
| No model files found | Glob returns empty for `.fn/model/` | Print message: "No financial model found. Create one with `/acit:fn-model`." and stop | N/A — user must create model first |
| No actuals files found | Glob returns empty for `.fn/actuals/` | Print message: "No actuals data found. Add actuals before tracking." and stop | N/A — user must add actuals |
| Model and actuals periods do not overlap | No matching period identifiers | Report available model periods and actuals periods separately; ask user to verify data | N/A |
| Missing field in model or actuals | Expected field not present in data | Show `--` for that field; note the gap at end of report | N/A |
| Multiple model versions found | More than one file with projections | Use the one with the latest timestamp; note which version was used in report header | N/A |
| Actuals appear inconsistent | Cash position does not reconcile with net burn | Flag inconsistency: "Cash delta does not match net burn. Check actuals data." | N/A |
| Division by zero in burn multiple | Net new ARR is zero or negative | Show `--` for burn multiple; note "No net new ARR in period" | N/A |
| All variances within threshold | No alerts to flag | Report "All metrics within 5% of plan — on track" | N/A |
## Edge Cases

- **Single period of actuals:** Skip burn trend, cumulative variance, and runway trend sections. Report single-period values only.
- **Revenue is zero (pre-revenue):** Gross burn equals net burn. Skip burn multiple. Runway is cash / gross burn.
- **Negative net burn (profitable month):** Report as favorable. Runway shows "Cash positive — no burn." Skip runway scenarios.
- **Actuals only partially categorized:** Show category breakdown where available; show total-only comparison where categories are missing. Note which periods lack detail.
- **Model uses quarterly periods but actuals are monthly:** Aggregate monthly actuals to quarterly for comparison. Note aggregation in report header.
- **Period argument provided:** If the user passes `<period>` (e.g., `/acit:fn-track 2026-Q1`), filter the report to that period only. If the period has no actuals, report that fact and stop.
- **Actuals exceed model horizon:** Only compare periods that exist in both. Ignore actuals beyond the model's projection end date.
## Session Artifacts

This skill is read-only and creates no artifacts. It consumes:

| Source Artifact | Location | Created By |
|----------------|----------|------------|
| Financial model projections | `.fn/model/**/*.{json,csv,md}` | `fn-model` (Phases 3-5) |
| Actuals data | `.fn/actuals/**/*.{json,csv,md}` | User or external system |

The tracking report is printed to the conversation — it is not saved to a file. If the user wants to save the report, they should copy the output or ask explicitly.
