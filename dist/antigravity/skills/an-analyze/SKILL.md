---
name: an-analyze
description: >
  Use when the user wants to analyze data, answer business questions through SQL
  or analytical workflows, build visualizations, or produce insight reports. Also use
  when the user says "analyze this data", "what does the data show", or "build me
  a dashboard". Triggers on /acit:an-analyze <question>.
argument-hint: "<question>"
license: MIT
compatibility: Claude Code, Codex CLI, Antigravity CLI. Optional tools are used when installed.
metadata:
  acit-domain: an
  acit-tier: balanced
  acit-side-effects: none
effort: medium
---

# an-analyze — Structured Data Analysis


## Overview

Investigates a question through a disciplined analytical workflow: define the question precisely, agree on success criteria with the AC, identify data sources, write queries, analyze results, visualize findings, and deliver an insight report.


## When NOT to Use

- **Product analytics post-launch** → use `/acit:bi-analyze`
- **Experiment analysis** → use `/acit:an-experiment`
- **Financial metrics** → use `/acit:fn-track`
- **Market research** → use `/acit:bp-validate`

## Workflow

| Phase | Name | Mode | Description |
|-------|------|------|-------------|
| 1 | **Define** | Interactive | Clarify the analysis question into a precise, answerable form |
| 2 | **Criteria** | Interactive | Propose acceptance criteria for what a good answer looks like; AC approves |
| 3 | **Sources** | Autonomous | Identify relevant data sources, tables, schemas, APIs |
| 4 | **Query** | Autonomous | Write analytical queries (SQL, scripts, API calls) to extract data |
| 5 | **Analyze** | Autonomous | Run queries, clean results, perform statistical or exploratory analysis |
| 6 | **Visualize** | Autonomous | Select appropriate charts, build visualizations, assemble dashboards |
| 7 | **Report** | Autonomous | Synthesize findings into an insight report with recommendations |
| 8 | **Review** | Interactive | Walk through findings with AC; refine or drill deeper if needed |

## Phase Details

### Phase 1 — Define the Question

Turn the user's raw question into a precise analytical question. A good analytical question has:

- **Specificity**: measurable metric, defined population, time range
- **Scope boundary**: what is explicitly excluded
- **Expected output shape**: "a number", "a trend over time", "a ranked list", "a comparison between groups"

Ask clarifying questions one at a time until the question is sharp enough to query against data.

### Phase 2 — Propose Acceptance Criteria

Before touching any data, propose 3-5 acceptance criteria that define what a complete, trustworthy answer looks like. Examples:

- "Results cover the full date range Jan-Dec 2025 with no gaps"
- "Cohort sizes are large enough for statistical significance (n > 30 per group)"
- "The report includes at least one visualization showing the trend"
- "Methodology is documented so the analysis is reproducible"

Present criteria to the AC. Do not proceed until approved.

### Phase 3 — Identify Data Sources

Explore the codebase and available databases to find relevant data:

1. Search for schema definitions, migration files, ORM models
2. Identify the tables, columns, and joins needed
3. Document data quality concerns (nulls, duplicates, timezone issues)
4. Note any data that is missing and would need proxies or assumptions

### Phase 4 — Write Queries

Write the analytical queries needed to answer the question. For SQL-heavy analysis, read [references/sql-patterns.md](references/sql-patterns.md) for proven patterns covering cohorts, funnels, retention, window functions, and pivots.

Guidelines for query construction:
- Use CTEs to keep queries readable and composable
- Add comments explaining the business logic behind each step
- Include data quality checks (row counts, null rates, date range coverage)
- Write queries incrementally — validate intermediate results before building on them
### Phase 5 — Analyze Results

With raw data in hand, apply the appropriate analysis methodologies:

1. Check for anomalies, outliers, and data quality issues
2. Compute summary statistics (counts, averages, medians, percentiles)
3. Segment the data by relevant dimensions
4. Look for patterns, trends, correlations
5. Test hypotheses formed during Phase 1
6. Document any surprises or findings that challenge initial assumptions

For detailed methodology on significance testing, cohort analysis, funnel analysis, retention analysis, segmentation, and causal inference, read [references/analysis-methods.md](references/analysis-methods.md).

### Phase 6 — Visualize

Select visualizations that make the findings clear and honest. Read [references/data-visualization.md](references/data-visualization.md) for chart selection guidance, dashboard layout principles, and storytelling techniques.

Core principles:
- Choose chart types based on what relationship the data shows (comparison, composition, distribution, relationship, or trend)
- Label axes, include units, and add context (benchmarks, targets, prior periods)
- Avoid chart junk — maximize the data-to-ink ratio
- If multiple charts are needed, arrange them in a logical narrative flow

### Phase 7 — Report

Produce an insight report structured as:

1. **Executive summary** — the answer in 2-3 sentences
2. **Key findings** — numbered list, most important first
3. **Methodology** — data sources, date ranges, filters, assumptions
4. **Detailed analysis** — supporting charts, tables, and commentary
5. **Recommendations** — actionable next steps based on findings
6. **Limitations** — known gaps, caveats, confidence levels
### Phase 8 — Review with AC

Walk the AC through findings:
- Present the executive summary first
- Show key visualizations
- Highlight any surprises or counterintuitive findings
- Ask if the acceptance criteria from Phase 2 are met
- Offer to drill deeper into specific areas

If the AC requests refinements, loop back to the relevant phase (typically Phase 4 or 5).

## Constraints

- **Evidence over claims** — every finding must be backed by data; no "it seems likely" without supporting numbers
- **Reproducibility** — document queries and methodology so anyone can re-run the analysis
- **Acceptance criteria gate** — Phase 2 criteria must be approved before data work begins
- **Max 3 attempts** per query or analysis step before escalating to AC with what was tried
- **Honest uncertainty** — report confidence levels; distinguish between "the data shows X" and "X is likely given the data"
- **Statistical rigor** — report p-values, confidence intervals, and effect sizes for all comparisons; flag when samples are too small for reliable inference
- **Causal language discipline** — use "correlates with" for observational findings, reserve "causes" for controlled experiments only
## Rationalization Resistance

### Core rules

1. Show the query or methodology alongside every conclusion, because conclusions without it can't be checked or reproduced.
2. Get AC approval of the acceptance criteria before analysing, because they define what counts as an answered question.

### Rationalization Table

| Excuse the Model Generates | Reality |
|---|---|
| "I know the answer without querying" | Show the work. Conclusions without methodology are unverifiable. |
| "The data is clean enough" | Always check data quality first. Dirty data produces wrong conclusions. |
| "A simple count is sufficient" | Match the analysis depth to the question complexity. |

### Red Flags

- "If you find yourself presenting numbers without citing data sources, stop." → Every metric needs a source.
- "If you find yourself skipping the acceptance criteria phase, stop." → AC defines what 'answered' means.


## Integration

| Direction | Skills |
|-----------|--------|
| **Called By** | User directly |
| **Calls** | — |
| **Consumes** | Data sources, `.acit/outcomes/*/` context |
| **Produces** | Analysis report, queries, visualizations |

## Error Recovery

| Situation | Detection | Response | Escalation |
|-----------|-----------|----------|------------|
| Query returns zero rows | Empty result set | Verify filters, date ranges, table names; broaden conditions incrementally | After 3 attempts, present query and empty result to AC for guidance |
| Data quality issues found (>5% nulls, duplicates) | Data quality check query flags anomalies | Document the issue, assess impact on analysis, apply cleaning rules (dedup, null imputation), note limitations | If >20% of data is affected, pause and report to AC before proceeding |
| Statistical test assumptions violated (non-normal distribution, unequal variance) | Shapiro-Wilk test, Levene's test | Switch to non-parametric alternatives (Mann-Whitney U, Kruskal-Wallis); report which test was used and why | If no suitable test exists for the data shape, present raw distributions to AC |
| Sample size too small for significance | Power analysis shows <80% power | Report effect sizes and confidence intervals; state that the result is directional, not conclusive | Suggest ways to increase sample (longer time window, broader population) |
| Conflicting findings across segments | Segment-level results contradict aggregate (Simpson's paradox) | Stratify analysis, report segment-level and aggregate separately, investigate confounders | Present both views to AC with explanation of why they differ |
| Query timeout or performance issue | Query exceeds 5 minutes | Add date filters, sample data, use approximate aggregations; optimize joins | If query cannot complete in reasonable time, propose pre-aggregation or alternative approach to AC |
## Edge Cases

| Scenario | Handling |
|----------|----------|
| Time zone mismatches between data sources | Normalize all timestamps to UTC before joining; document original timezones; flag any data where timezone is ambiguous |
| Metrics change definition mid-period (e.g., "active user" redefined) | Split analysis at the definition change point; compute metrics separately for each definition period; note the break in the report |
| Seasonality confounds comparison | Use year-over-year comparison instead of period-over-period; or apply seasonal adjustment; always note seasonal context |
| Survivorship bias in cohort analysis | Use intention-to-treat approach — include all users assigned to the cohort, not just those who completed the funnel |
| Data contains PII that should not appear in reports | Strip or hash PII before analysis; never include individual user identifiers in the report; aggregate to minimum group size of 30 |
| Single outlier dominates aggregate metrics | Report both mean and median; compute metrics with and without outliers; investigate whether outlier is a data error or genuine extreme value |
## Session Artifacts

| Artifact | Location | Created By | Consumed By |
|----------|----------|------------|-------------|
| Analytical queries (SQL/scripts) | Embedded in report or linked file | Phase 4 (Query) | Phase 5 (Analyze), downstream reproducibility |
| Data quality assessment | Section in report | Phase 3 (Sources) | Phase 5 (Analyze), Phase 7 (Report) |
| Insight report | `.acit/outcomes/<session>/analysis-report.md` | Phase 7 (Report) | AC review, downstream skills |
| Visualization assets | Embedded in report (text-based) | Phase 6 (Visualize) | Phase 7 (Report), Phase 8 (Review) |
| Acceptance criteria record | Section in report | Phase 2 (Criteria) | Phase 8 (Review) |

## References

- **[SQL Patterns](references/sql-patterns.md)** — Analytical SQL patterns: cohorts, funnels, retention, window functions, CTEs, pivots
- **[Data Visualization](references/data-visualization.md)** — Chart selection guide, dashboard design, storytelling with data
- **[Analysis Methods](references/analysis-methods.md)** — Significance testing, cohort analysis, funnel analysis, retention analysis, segmentation, causal inference
