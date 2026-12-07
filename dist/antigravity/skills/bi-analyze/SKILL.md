---
name: bi-analyze
description: >
  Use when the user wants post-launch product analytics, needs to understand user
  behavior patterns, or wants to investigate a product question with data. Also use
  when the user says "how are users behaving", "what's our conversion rate", or
  "analyze product metrics". Triggers on /acit:bi-analyze <question>.
argument-hint: "<question>"
license: MIT
compatibility: Claude Code, Codex CLI, Antigravity CLI. Optional tools are used when installed.
metadata:
  acit-domain: bi
  acit-tier: balanced
  acit-side-effects: none
effort: medium
---

# bi-analyze — Product Analytics & Post-Launch Learning


## Overview

Investigates product questions through a structured analytics workflow: frame the question against the product's event taxonomy, agree on analysis criteria with the AC, assess data availability, compute KPIs and behavioral metrics, extract insights, produce prioritized recommendations, and deliver a report with text-based visualizations.

> **How this differs from `an-analyze`:** `an-analyze` is a general-purpose data analysis skill for any question against any dataset. `bi-analyze` is product-specific — it operates against the event taxonomy defined by `bi-instrumentation`, focuses on product KPIs (activation, retention, engagement, monetization), and feeds findings back into the product development loop via `checkpoint`, `retro`, `bp-pivot`, and `de-brainstorm`.


## When NOT to Use

- **Pre-launch instrumentation** → use `/acit:bi-instrumentation`
- **General data analysis** → use `/acit:an-analyze`
- **Financial tracking** → use `/acit:fn-track`
- **Progress checkpoint** → use `/acit:checkpoint`

## Workflow

| Phase | Name | Mode | Description |
|-------|------|------|-------------|
| 1 | **Question Framing** | Interactive | Clarify the product question, link to KPIs and instrumentation |
| 2 | **Analysis Criteria** | Interactive | Propose acceptance criteria (metrics, periods, segments); AC approves |
| 3 | **Data Assessment** | Autonomous | Check data availability against event taxonomy, identify gaps |
| 4 | **Analysis** | Autonomous | Compute KPIs, run funnel/cohort/segment analysis |
| 5 | **Insight Extraction** | Autonomous | Identify patterns, anomalies, and form hypotheses |
| 6 | **Recommendations** | Autonomous | Prioritize actions, link to roadmap and product strategy |
| 7 | **Report** | Interactive | Present analysis with text-based visualizations; AC reviews |

## Phase Details

<analytics_domain>

### Phase 1 — Question Framing

Turn the user's raw product question into a precise, measurable question tied to the product's event taxonomy and KPI framework.

A well-framed product question has:

- **Product context**: which feature, flow, or user segment is involved
- **KPI linkage**: which product KPI does this question relate to (activation, retention, engagement, monetization, satisfaction)
- **Event mapping**: which events from the instrumentation taxonomy provide the signal
- **Time boundary**: the observation period and any comparison periods
- **Expected output shape**: "a conversion rate", "a retention curve", "a segment comparison", "a trend with anomaly detection"

Steps:

1. Identify the product area and relevant KPIs
2. Map the question to specific events in the taxonomy (look for instrumentation definitions, event schemas, tracking plans)
3. Clarify the user population (all users, a cohort, a segment, a test group)
4. Define the time window and any comparison baselines (prior period, control group, target)
5. Confirm the framed question with the AC before proceeding

</analytics_domain>

### Phase 2 — Analysis Criteria

Before touching any data, propose acceptance criteria that define what a complete, trustworthy analysis looks like.

For acceptance criteria format, see [../shared-references/acceptance-criteria-pattern.md](../shared-references/acceptance-criteria-pattern.md).

Product analytics criteria typically include:

**Must Have:**
- Metrics computed with clearly stated definitions and formulas
- Time period coverage with no gaps in the observation window
- Segment breakdowns for the populations specified in Phase 1
- Statistical confidence noted for any comparisons (sample sizes, significance levels)
- At least one text-based visualization showing the key finding

**Should Have:**
- Comparison to prior period or baseline
- Anomaly detection with flagged outliers explained
- Hypotheses for observed patterns with supporting evidence

**Won't Do:**
- Scope boundaries (features, segments, or time periods excluded)

Present criteria to the AC. Do not proceed until approved.

<analytics_domain>

### Phase 3 — Data Assessment

See [references/phase-3-data-assessment.md](references/phase-3-data-assessment.md) for data quality checks and assessment procedures.

### Phase 4 — Analysis

Execute the analytical queries and computations. Read [references/sql-patterns.md](references/sql-patterns.md) for product analytics SQL patterns and [references/product-analytics.md](references/product-analytics.md) for methodology guidance on all analysis types (feature adoption curves, power user analysis, time-to-value, funnel analysis, cohort analysis, segment analysis, time-series analysis, and KPI computation).

Run the analysis types relevant to the framed question, selecting from the methodologies in the product analytics reference.

</analytics_domain>

<analytics_domain>

### Phase 5 — Insight Extraction

Move from computed numbers to actionable understanding. This phase transforms analysis outputs into findings that can drive product decisions.

1. **Pattern identification**
   - What trends are present in the data? (growing, declining, stable, cyclical)
   - Are there correlations between metrics? (e.g., users who complete feature X have 2x retention)
   - Do segments behave differently in ways that suggest different needs?

2. **Anomaly detection**
   - Flag values that deviate significantly from the trend or baseline
   - Investigate each anomaly: is it a data issue, an external event, or a genuine product signal?
   - Cross-reference anomalies with known events (deployments, campaigns, outages, seasonality)

3. **Hypothesis formation**
   - For each significant finding, propose a hypothesis explaining why
   - Distinguish between findings the data confirms, findings the data suggests, and findings that require further investigation
   - Rate confidence: high (data directly shows), medium (data is consistent with), low (plausible but unverified)

4. **Opportunity sizing**
   - Estimate the impact of addressing the findings (e.g., "Fixing the step-3 drop-off could recover ~400 users/month based on current volumes")
   - Use conservative estimates and state assumptions clearly

</analytics_domain>

### Phase 6 — Recommendations

Convert insights into prioritized actions that feed back into the product development loop.

Structure recommendations as:

1. **Prioritized action list** — ordered by expected impact and feasibility:
   - Each recommendation includes: what to do, why (linked to a specific finding), expected impact, effort estimate, and confidence level
   - Use a simple priority matrix: high-impact/low-effort first, then high-impact/high-effort, then low-impact/low-effort

2. **Roadmap linkage** — connect recommendations to existing product plans:
   - Which recommendations align with current priorities?
   - Which require new initiatives?
   - Which contradict current plans and may warrant a pivot discussion?

3. **Follow-up analysis** — identify questions this analysis raised but cannot answer:
   - What additional data would strengthen the findings?
   - What experiments (A/B tests) would validate the hypotheses?
   - What deeper dives are warranted?

4. **Iteration inputs** — package findings for downstream skills:
   - `checkpoint` — progress metrics against goals
   - `retro` — learnings for retrospective discussions
   - `bp-pivot` — signals that may warrant strategic pivots
   - `de-brainstorm` — feature ideas derived from findings

### Phase 7 — Report

Deliver the analysis to the AC as a structured report with text-based visualizations. Read [references/data-visualization.md](references/data-visualization.md) for visualization techniques.

Report structure:

1. **Executive summary** — the answer in 2-3 sentences, with the single most important number highlighted
2. **Key findings** — numbered list, most important first, each linked to supporting data
3. **Visualizations** — text-based charts (ASCII bar charts, markdown tables, sparklines) showing core metrics and trends
4. **Detailed analysis** — methodology, formulas, segment breakdowns, cohort tables
5. **Recommendations** — prioritized action list from Phase 6
6. **Data quality notes** — gaps, caveats, confidence levels, and limitations
7. **Next steps** — follow-up analyses, experiments to run, questions to investigate
#### Dashboard Design Principles

When producing multi-metric reports or dashboards:

- **Information hierarchy**: Place the most important metric or summary at the top-left; details flow downward and to the right
- **Drill-down patterns**: Start with aggregate KPIs, then provide segment breakdowns, then cohort-level detail. The reader should be able to stop at any level with a complete understanding
- **Alert thresholds**: Flag metrics that have crossed a warning threshold with annotation symbols. Define thresholds based on historical variance (baseline +/- 2 standard deviations)
- **Grouping by theme**: Cluster metrics by AARRR stage (Acquisition, Activation, Retention, Revenue, Referral) rather than by visualization type

#### Self-Serve Analytics Guidance

When findings suggest recurring questions, recommend self-serve assets:

- **Metric definitions**: Document each metric's formula, data source, and update cadence so stakeholders can interpret dashboards independently
- **Dimension tables**: Identify the key dimensions (user segment, geography, plan tier, acquisition channel) that stakeholders frequently want to slice by
- **Pre-built reports**: Suggest standard reports that could be automated — weekly KPI summary, monthly cohort retention table, feature adoption tracker

Walk the AC through the report:
- Lead with the answer, not the methodology
- Highlight surprises or counterintuitive findings
- Ask if the acceptance criteria from Phase 2 are met
- Offer to drill deeper into specific areas

If the AC requests refinements, loop back to the relevant phase (typically Phase 4 or 5).

## Constraints

- **Event taxonomy grounded** — all metrics must trace to defined events in the product's instrumentation; no ad-hoc event names
- **Formulas stated explicitly** — every computed metric includes its formula so the AC can verify the definition matches their intent
- **Acceptance criteria gate** — Phase 2 criteria must be approved before data work begins
- **Evidence over claims** — every finding must be backed by data; distinguish between "the data shows" and "the data suggests"
- **Statistical rigor** — report sample sizes, confidence intervals, and significance levels for any comparisons; flag when samples are too small
- **Honest uncertainty** — report confidence levels; acknowledge limitations in data quality or coverage
- **Max 3 attempts** per query or analysis step before escalating to AC with what was tried
- **Text-based output** — all visualizations use text-based formats (ASCII charts, markdown tables, sparklines) suitable for terminal and markdown rendering
## Rationalization Resistance

### Core rules

1. Check data quality before reporting metrics, because bad data produces confident but wrong conclusions.
2. Present correlations as relationships, not causes, because analytics data alone can't establish causation.

### Rationalization Table

| Excuse the Model Generates | Reality |
|---|---|
| "The data looks clean enough" | Always validate data quality. Bad data → bad conclusions. |
| "Users are doing X because of Y" | Correlation ≠ causation. State relationships, not causes. |
| "One metric tells the whole story" | Triangulate with multiple signals. |

### Red Flags

- "If you find yourself reporting metrics without source verification, stop." → Verify every data point.
- "If you find yourself recommending changes based on one data point, stop." → Look for patterns.


## Integration

| Direction | Skills |
|-----------|--------|
| **Called By** | `run` (Step 5.2), user directly |
| **Calls** | — |
| **Consumes** | Event data, `bi-instrumentation` taxonomy |
| **Produces** | Analytics report, recommendations |

## Error Recovery

| Situation | Detection | Response | Escalation |
|-----------|-----------|----------|------------|
| Event taxonomy not found or incomplete | Search for tracking plans/event schemas returns no results | Check for raw analytics calls in codebase (e.g., `analytics.track`, `gtag`); infer taxonomy from code; document inferred event names | Report to AC that no formal taxonomy exists; propose running `bi-instrumentation` first |
| Required events not being collected | Data assessment query returns zero events for expected event names | Check for alternative event names, typos, or recent renames; query raw event stream for similar names | Present gap to AC with options: proceed with proxy metrics or instrument missing events first |
| Metric formula ambiguity (AC and analyst disagree on definition) | Phase 2 criteria discussion reveals conflicting interpretations | Propose 2-3 alternative definitions with example calculations showing how results differ | Present all definitions with computed results to AC; let AC choose the canonical definition |
| Segment sizes too small for reliable analysis | Any segment has <30 users for basic stats or <1000 for funnel analysis | Merge small segments, widen time window, or use broader segment definitions; note reduced granularity | If no segment combination yields reliable sizes, report to AC and recommend alternative analysis approach |
| Data quality issues discovered mid-analysis | Volume anomalies, high null rates, or duplicate events detected in Phase 3 checks | Document issues, quantify impact, apply cleaning rules; recompute affected metrics with and without cleaning | If >20% of data is affected, pause and report to AC before presenting any findings |
| Conflicting signals across metrics (e.g., engagement up but retention down) | Primary and secondary metrics move in opposite directions | Investigate the divergence — segment by user type, time period, and feature; look for composition effects | Present both metrics with the divergence analysis to AC; do not suppress the conflicting signal |
## Edge Cases

| Scenario | Handling |
|----------|----------|
| Product recently launched with <4 weeks of data | Use daily granularity instead of weekly/monthly; note that trends are preliminary; compare against first-week benchmarks for the product category rather than historical data |
| Free-to-paid conversion with long sales cycles (>30 days) | Extend observation window; use leading indicators (pricing page views, feature limit hits) as proxy until conversion data matures; note incomplete conversion windows in recent periods |
| Multi-platform product (web + mobile) where events have different schemas | Normalize event names and properties across platforms before analysis; report platform-specific and combined metrics; flag any platform-specific anomalies |
| A/B test running during the analysis period | Segment by experiment group; report metrics for each group and for the combined population; note that combined metrics may mask treatment effects |
| Vanity metrics requested (e.g., total pageviews without context) | Compute the requested metric but pair it with a more actionable alternative (e.g., unique visitors, sessions per user); explain why the alternative is more useful for decision-making |
| Seasonality makes period-over-period comparison misleading | Use year-over-year comparison instead; or apply seasonal adjustment; annotate any seasonal events in the report |
## Session Artifacts

| Artifact | Location | Created By | Consumed By |
|----------|----------|------------|-------------|
| Framed product question | Section in report | Phase 1 (Question Framing) | All subsequent phases |
| Analysis criteria | Section in report | Phase 2 (Analysis Criteria) | Phase 7 (Report), AC review |
| Data quality assessment | Section in report | Phase 3 (Data Assessment) | Phase 4 (Analysis), Phase 7 (Report) |
| Analytical queries (SQL) | Embedded in report or appendix | Phase 4 (Analysis) | Reproducibility, downstream analysis |
| Insight report with recommendations | `.acit/outcomes/<session>/product-analysis.md` | Phases 5-7 | AC review, `checkpoint`, `retro`, `bp-pivot`, `de-brainstorm` |
| Self-serve metric definitions | Section in report (if applicable) | Phase 7 (Report) | Stakeholder self-serve analytics |

## References

- **[Product Analytics](references/product-analytics.md)** — Funnel methodology, cohort analysis, retention curves, segmentation, activation metrics, engagement scoring, churn signals, feature adoption, A/B test interpretation
- **[SQL Patterns](references/sql-patterns.md)** — Product analytics SQL: funnel queries, cohort queries, retention, conversion rates, time-series, window functions, session stitching, event sequences
- **[Data Visualization](references/data-visualization.md)** — Text-based visualization techniques, chart type selection, dashboard layout, metric presentation, annotation patterns
