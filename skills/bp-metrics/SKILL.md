---
name: bp-metrics
description: >
  Use when the user needs to define KPIs and success metrics for a business outcome,
  wants benchmarks and tracking plans, or needs to establish how success will be
  measured. Also use when the user says "how do we measure success", "what KPIs",
  or "define metrics". Triggers on /acit:bp-metrics <outcome>.
argument-hint: "<outcome>"
license: MIT
compatibility: Claude Code, Codex CLI, Antigravity CLI. Optional tools are used when installed.
metadata:
  acit-domain: bp
  acit-tier: balanced
  acit-side-effects: none
effort: medium
---

# bp-metrics -- KPI Definition and Tracking Framework

## Overview

Translates a business outcome into concrete, measurable KPIs backed by industry benchmarks. The skill produces a tracking framework the team can implement immediately -- dashboards, review cadence, alert thresholds, and ownership assignments.

---

## Constraints

- **3-5 KPIs maximum** -- more dilutes focus; fewer may miss important dimensions
- **Every KPI must have a formula** -- no unmeasurable metrics
- **Benchmarks required** -- at least one external benchmark per KPI (or explicit justification for why none exists)
- **AC approval gate** -- Phase 2 criteria must be approved before research begins
- **Max 3 revision rounds** in Phase 6 before finalizing
- **No implementation** -- this skill defines what to measure, not how to build the data pipeline
- **Counter-metrics required** -- every primary KPI must have a counter-metric to guard against Goodhart's Law
- **Metric hierarchy** -- all KPIs must ladder up to a North Star metric; orphan metrics are not allowed
- **Length follows the reader** -- no filler sections and no repeated summaries; the document is as long as the AC needs to act on it.
## Rationalization Resistance

### Core rules

1. **Give every metric a benchmark or baseline**, because numbers without context mislead.
2. **Pair every KPI with a counter-metric**, because a KPI without a guardrail invites gaming.

### Rationalization Table

| Excuse the Model Generates | Reality |
|---|---|
| "Industry benchmarks aren't available" | Research harder or use proxy benchmarks. Numbers without context mislead. |
| "One KPI is enough" | Minimum 3 KPIs with leading/lagging pairing. |
| "Counter-metrics are overkill" | Without guardrails, optimizing one metric degrades others. |

### Red Flags

- Defining metrics without baselines → find a starting point for each.
- Skipping the research phase → do the research; benchmarks depend on it.


## Integration

| Direction | Skills |
|-----------|--------|
| **Called By** | `run` (Step 1.3) |
| **Calls** | — |
| **Consumes** | `.acit/outcomes/<slug>/outcome.md` |
| **Produces** | KPI cards, tracking framework, dashboard spec |

## Error Recovery

| Situation | Detection | Response | Escalation |
|-----------|-----------|----------|------------|
| Outcome too vague to measure | Cannot identify business domain or metric category | Ask one clarifying question; if still vague, propose 2-3 interpretations for AC to choose | Present interpretations to AC for selection |
| No benchmark data available | Phase 3 search returns no relevant benchmarks | Use proxy metrics or internal baselines; document the gap | Note in final framework: "No industry benchmark; target based on [alternative method]" |
| Conflicting benchmarks | Two sources report benchmarks that differ by >2x | Present both with source credibility assessment | Let AC choose which benchmark to anchor on |
| KPI not computable | Data source does not exist or is inaccessible | Propose alternative formulation using available data | If no alternative exists, flag as "aspirational metric" requiring data pipeline investment |
| AC rejects all proposed KPIs | Phase 6 revision loop exceeds 3 rounds | Summarize disagreements and propose a minimal 2-KPI set | Suggest a separate discovery session to align on what matters |
| Metric gaming risk identified | A proposed KPI is easily gamed or already being gamed | Add a counter-metric and alert threshold for gaming patterns | Recommend structural changes if gaming is systemic |
## Edge Cases

- **Empty input**: If `<outcome>` is blank, ask for a one-sentence description of the business result to measure
- **Multiple outcomes**: If the user provides several outcomes, pick the primary one and note the others as candidates for separate metrics packages
- **Pre-existing metrics**: If the user already tracks KPIs, incorporate them rather than starting from scratch; assess whether they are well-defined
- **No data infrastructure**: If the team has no analytics tooling, include a "Phase 0" recommendation for minimal instrumentation
- **Vanity metric request**: If the user explicitly requests a vanity metric (total signups, page views), include it but pair it with a health metric and note the limitation
---

## Quick Start

```
/acit:bp-metrics <outcome>
```

Where `<outcome>` is the business result you want to measure (e.g., "reduce churn by 20%", "increase trial-to-paid conversion", "improve marketplace liquidity").


## When NOT to Use

- **Financial modeling** → use `/acit:fn-model`
- **Post-launch tracking** → use `/acit:fn-track` or `/acit:bi-analyze`
- **Outcome definition** → use `/acit:outcome`
- **Event taxonomy** → use `/acit:bi-instrumentation`

## Workflow

| Phase | Name | Mode | Description |
|-------|------|------|-------------|
| 1 | **Parse Outcome** | Autonomous | Read the outcome statement, identify business domain, classify metric category |
| 2 | **Propose Criteria** | Interactive | Present draft acceptance criteria for what "good metrics" look like; AC approves or adjusts |
| 3 | **Research Benchmarks** | Autonomous | Look up industry benchmarks relevant to the outcome; load reference data |
| 4 | **Define KPIs** | Autonomous | Select 3-5 KPIs with definitions, formulas, targets, and benchmark context |
| 5 | **Build Framework** | Autonomous | Assemble tracking framework: data sources, dashboards, review cadence, alerts, ownership |
| 6 | **Review** | Interactive | Present complete framework to AC for final approval; iterate if needed |

---

## Phase 1: Parse Outcome

Read the user-supplied `<outcome>` and determine:

- **Business domain** -- SaaS, marketplace, e-commerce, content platform, fintech, or other
- **Metric category** -- growth, engagement, monetization, retention, efficiency, or quality
- **Scope** -- company-wide, product-level, feature-level, or team-level
- **Time horizon** -- immediate (weeks), near-term (quarters), strategic (annual+)

If the outcome is ambiguous, ask one clarifying question before proceeding.

## Phase 2: Propose Criteria

Present the AC with draft acceptance criteria for the metrics package:

1. Number of KPIs (recommend 3-5)
2. Whether each KPI needs a benchmark comparison
3. Required components (formula, target, data source, owner, review cadence)
4. Any constraints (existing tooling, data availability, reporting frequency)

Wait for AC approval before continuing. Accept adjustments.

## Phase 3: Research Benchmarks

Load benchmark data relevant to the identified domain and metric category.

For benchmark sources and coverage, read [references/benchmark-sources.md](references/benchmark-sources.md).

Actions:
- Identify 2-3 benchmark sources most relevant to the domain
- Extract benchmark ranges (median, top-quartile, bottom-quartile where available)
- Note benchmark freshness and sample characteristics
- Flag any benchmarks that may not apply due to company stage or geography

<metric_definition>

## Phase 4: Define KPIs

### 4.1 Metric Hierarchy

Every metrics package follows a strict hierarchy: North Star (1) -> L1 drivers (2-3) -> L2 actionable inputs (3-5). Define the tree before selecting individual KPIs.

For hierarchy structure, rules, and domain-specific examples, read [references/kpi-frameworks.md](references/kpi-frameworks.md).

### 4.2 KPI Cards

For each KPI (3-5 total), produce:

| Field | Description |
|-------|-------------|
| **Name** | Clear, unambiguous metric name |
| **Definition** | Plain-language explanation of what it measures |
| **Formula** | Precise calculation (numerator / denominator, time window, cohort rules) |
| **Type** | Leading or lagging indicator |
| **Hierarchy Level** | North Star / L1 / L2 |
| **Target** | Specific numeric target with timeframe |
| **Benchmark** | Industry benchmark range with source citation |
| **Counter-Metric** | What to watch to ensure this KPI is not gamed (see Goodhart's Law below) |
| **Data Source** | Where the raw data lives (database table, analytics tool, API) |
| **Owner** | Role or team accountable for this metric |

For KPI framework selection guidance, read [references/kpi-frameworks.md](references/kpi-frameworks.md).

### 4.3 Leading/Lagging Pairing

Every lagging KPI must be paired with at least one leading indicator. For pairing patterns, lead times, and rules, read [references/kpi-frameworks.md](references/kpi-frameworks.md).

### 4.4 Counter-Metrics and Goodhart's Law

For every primary KPI, define a counter-metric that guards against perverse incentives. For common gaming patterns, counter-metric selection, and examples, read [references/kpi-frameworks.md](references/kpi-frameworks.md).

### 4.5 Metric Decomposition Trees

For each L1 metric, show the decomposition into actionable components (e.g., Revenue = Users x Conversion Rate x ARPU). For decomposition methodology and examples, read [references/kpi-frameworks.md](references/kpi-frameworks.md).

### 4.6 KPI Selection Rules

- Include at least one leading indicator and one lagging indicator
- Every KPI must have a computable formula -- no subjective scores
- Prefer ratios and rates over absolute numbers (they normalize for growth)
- Each KPI must be independently actionable -- if it moves, the team knows what lever to pull
- Avoid vanity metrics (total signups, page views) unless explicitly requested
- Every KPI must have a counter-metric
- All KPIs must connect to the North Star through the metric hierarchy

</metric_definition>

## Phase 5: Build Framework

Assemble the tracking framework document:

### Dashboard Specification
- Recommended visualization per KPI (line chart, gauge, cohort table)
- Suggested tool (Metabase, Looker, Amplitude, custom) based on stated constraints

### Review Cadence
Daily (operational alerts), weekly (trend review), monthly (cohort deep-dive + benchmark comparison), quarterly (strategic review + target recalibration).

### Alert Thresholds
For each KPI: Yellow (>1 std dev or warning line crossed), Red (>2 std dev or critical floor/ceiling breached), with escalation path and expected response time.

### Ownership Matrix
Map each KPI to: Accountable (owns the number), Responsible (moves the lever), Informed (receives the report).

## Phase 6: Review

Present the complete framework to the AC:

1. Summary table of all KPIs with targets and benchmarks
2. Dashboard mockup description
3. Review cadence calendar
4. Alert configuration
5. Ownership matrix

Iterate based on feedback. Max 3 revision rounds before finalizing.

## Output Format

Deliver the final framework as a structured markdown document with sections: Context (domain, scope, time horizon), KPIs (cards with all Phase 4 fields), Benchmarks (comparison table with sources), Tracking Framework (dashboard spec, review cadence, alerts, ownership), and Next Steps (implementation checklist).

<session_artifacts>

## Session Artifacts

| Artifact | Created In | Location | Consumed By |
|----------|-----------|----------|-------------|
| Outcome analysis (domain, category, scope) | Phase 1 | Session output | Phases 2-5 |
| Approved acceptance criteria | Phase 2 | Session output | Phases 3-6 |
| Benchmark research data | Phase 3 | Session output | Phase 4 KPI definition |
| Metric hierarchy (North Star + L1 + L2) | Phase 4 | Session output | Phase 5 framework |
| KPI cards (3-5 complete definitions) | Phase 4 | Session output | Phase 5 framework, Phase 6 review |
| Tracking framework document | Phase 5 | Session output (final deliverable) | AC implementation; downstream `bp-pivot` for metric-based pivot analysis |

</session_artifacts>

## References

- **[KPI Frameworks](references/kpi-frameworks.md)** -- Framework selection guide: North Star, AARRR, and domain-specific KPI patterns
- **[Benchmark Sources](references/benchmark-sources.md)** -- Industry benchmark databases, reports, and coverage maps
