# Data Visualization for Product Analytics

Techniques for presenting product analytics findings in text-based formats suitable for terminal output, markdown documents, and chat interfaces. Covers ASCII charts, markdown tables, sparklines, chart type selection, dashboard layout, and annotation patterns.

## Text-Based Visualization Techniques

### ASCII Bar Charts

Horizontal bar charts using block characters. Effective for comparisons and funnel visualizations.

**Simple horizontal bar:**

```
Active Users by Plan
━━━━━━━━━━━━━━━━━━━

Free       ████████████████████████████████████████  12,450  (62%)
Starter    ██████████████                             4,320  (22%)
Pro        ████████                                   2,580  (13%)
Enterprise ██                                           650   (3%)
```

**Funnel visualization:**

```
Signup Funnel (Feb 2026)
━━━━━━━━━━━━━━━━━━━━━━━

Visited pricing   ████████████████████████████████████████  8,200  100.0%
Clicked trial     ██████████████████████████                5,330   65.0%  ↓35.0%
Started trial     ████████████████████                      4,100   50.0%  ↓23.1%
Completed setup   ██████████████                            2,870   35.0%  ↓30.0%
First value action████████                                  1,640   20.0%  ↓42.9%
Converted to paid ████                                        820   10.0%  ↓50.0%
```

**Construction rules:**
- Maximum bar width: 40 characters (fits in standard terminal)
- Use full-block character (U+2588) for bars
- Right-align numbers for scannability
- Include percentage and drop-off rate for funnels
- Sort by value (descending) unless the order is meaningful (e.g., funnel steps)

### ASCII Line Charts (Sparklines)

Compact trend indicators using Unicode block elements.

**Sparkline characters** (from lowest to highest):
`▁ ▂ ▃ ▄ ▅ ▆ ▇ █`

**Example — weekly active users trend:**

```
WAU (12 weeks):  ▂▃▃▄▅▅▆▆▅▇▇█  Trend: +38%  Current: 14,200
```

**Multi-metric sparkline dashboard:**

```
KPI Trends (12 weeks)
━━━━━━━━━━━━━━━━━━━━━

WAU           ▂▃▃▄▅▅▆▆▅▇▇█  +38%   14,200
Activation    ▅▅▆▅▆▆▇▆▇▇█▇  +12%     42.5%
Trial→Paid    ▆▇▆▅▅▄▄▃▃▃▂▂  -18%     10.2%  ⚠ declining
Avg Sessions  ▃▃▄▄▅▅▅▆▆▆▇▇  +25%      4.8/wk
ARPU          ▅▅▅▅▆▆▆▆▆▇▇▇   +8%    $24.50
```

**Construction:**
1. Map values to 8 levels (▁ through █) using min-max normalization across the period
2. Append trend indicator (percentage change from first to last value)
3. Append current value
4. Flag concerning trends with warning symbol

### Markdown Tables

The workhorse of text-based analytics presentation. Use for structured comparisons, cohort tables, and metric breakdowns.

**Cohort retention table:**

```markdown
| Cohort   | Size  | M0    | M1    | M2    | M3    | M4    | M5    |
|----------|-------|-------|-------|-------|-------|-------|-------|
| 2025-07  | 1,200 | 100%  | 42.1% | 31.4% | 27.0% | 24.2% | 22.1% |
| 2025-08  | 1,350 | 100%  | 44.8% | 33.1% | 28.5% | 25.0% |       |
| 2025-09  | 1,500 | 100%  | 47.5% | 35.8% | 30.2% |       |       |
| 2025-10  | 1,420 | 100%  | 50.3% | 37.9% |       |       |       |
| 2025-11  | 1,600 | 100%  | 52.8% |       |       |       |       |
| 2025-12  | 1,750 | 100%  |       |       |       |       |       |
```

**Segment comparison table:**

```markdown
| Segment     | Users | Purchase Rate | Avg Order | Revenue/User | 30d Retention |
|-------------|------:|-------------:|----------:|-------------:|--------------:|
| Power       |   650 |        78.2% |    $45.20 |       $35.33 |         89.1% |
| Regular     | 3,200 |        34.5% |    $28.90 |        $9.97 |         62.4% |
| Casual      | 8,400 |         8.1% |    $19.50 |        $1.58 |         23.7% |
| **Overall** | **12,250** | **19.4%** | **$28.50** | **$5.53** | **38.2%** |
```

**Table design rules:**
- Right-align numeric columns
- Bold the summary/total row
- Include unit indicators ($, %, /user) in column headers
- Limit to 7-8 columns; split into multiple tables if more dimensions are needed
- Empty cells for incomplete data (cohort tables) rather than "N/A"

### KPI Callout Blocks

Highlight key numbers in a scannable format for executive summaries.

```
┌─────────────────┬─────────────────┬─────────────────┬─────────────────┐
│   Active Users  │   Activation    │  Trial → Paid   │      ARPU       │
│                 │                 │                  │                 │
│    14,200       │     42.5%       │     10.2%        │    $24.50       │
│    ▲ +38% MoM   │    ▲ +3.2pp MoM │    ▼ -1.8pp MoM  │    ▲ +$2.10 MoM │
└─────────────────┴─────────────────┴─────────────────┴─────────────────┘
```

**Construction:**
- 3-5 KPIs maximum per row
- Show the current value prominently
- Include period-over-period change with directional arrow
- Use percentage points (pp) for changes in rates, not percentage of percentage

### Comparison Indicators

Symbols for inline metric comparisons:

| Symbol | Meaning |
|--------|---------|
| ▲ | Increase (positive direction) |
| ▼ | Decrease (negative direction) |
| ► | No meaningful change (within noise) |
| ⚠ | Warning — metric outside expected range |
| ✓ | Target met |
| ✗ | Target missed |

**Color-free signaling:** Since text output cannot rely on color, use directional arrows and symbols to convey whether a change is good or bad. Pair the symbol with context: `▼ -18% (target: stable)` makes it clear the decline is concerning.

<analytics_domain>

## Chart Type Selection Guide

Choose the visualization type based on the analytical question, not aesthetics.

### Product Analytics Chart Selection

| Question Type | Best Text Format | Example |
|--------------|-----------------|---------|
| How many / how much? | KPI callout | "14,200 active users" |
| How does it compare? | Horizontal bar chart | Plan distribution |
| What's the trend? | Sparkline or time-series table | WAU over 12 weeks |
| Where do users drop off? | Funnel bar chart | Signup-to-activation funnel |
| How do cohorts perform? | Retention table | Monthly cohort retention matrix |
| How do segments differ? | Comparison table | Power vs. casual user metrics |
| What's the distribution? | Histogram or percentile table | Order value distribution |
| What happened when? | Annotated timeline | Feature launches overlaid on metrics |

### When to Use Each Format

**KPI callouts** — for the 3-5 most important numbers. Use in executive summaries and report headers. Do not use for detailed breakdowns.

**Horizontal bar charts** — for ranking, comparison, and part-to-whole. Up to 10-12 items. Beyond that, show top 10 and summarize the rest as "Other."

**Sparklines** — for compact trend indication when the exact values matter less than the direction. Best in dashboards where many metrics need to be visible simultaneously.

**Markdown tables** — for structured data with multiple dimensions. The most versatile format. Prefer tables when precision matters more than visual impact.

**Funnel charts** — exclusively for sequential conversion flows. Always show both absolute numbers and percentages. Include step-to-step drop-off rates.

**Annotated timelines** — for explaining metric movements. Overlay key events (deployments, campaigns, outages) on the metric timeline to explain inflection points.

</analytics_domain>

<analytics_domain>

## Dashboard Layout Principles

### Structure for Product Analytics Dashboards

Text-based dashboards follow the same principles as graphical ones, adapted for terminal/markdown width constraints.

**Recommended layout:**

```
1. TITLE + DATE RANGE
2. KPI ROW (3-5 callouts)
3. TREND SECTION (sparklines or time-series table)
4. FUNNEL SECTION (if applicable)
5. SEGMENT BREAKDOWN (comparison table)
6. COHORT TABLE (if applicable)
7. ANNOTATIONS + NOTES
```

### Information Hierarchy and Drill-Down

Structure dashboards for progressive disclosure:

1. **Level 1 — KPI callouts**: The 3-5 most important numbers with trend arrows
2. **Level 2 — Trend charts**: Time-series views of the KPIs showing recent trajectory
3. **Level 3 — Segment breakdowns**: The same metrics sliced by key dimensions (plan, geography, device)
4. **Level 4 — Cohort/funnel detail**: Detailed tables and funnels for deep investigation

Each level should be independently useful — the reader can stop at any level with a complete (if less detailed) understanding.

### Alert Thresholds

Define visual alert thresholds based on historical data:

| Alert Level | Trigger | Visual Indicator |
|-------------|---------|------------------|
| Normal | Within 1 standard deviation of baseline | No special treatment |
| Warning | 1-2 standard deviations from baseline | ⚠ symbol, annotation note |
| Critical | >2 standard deviations from baseline | ⚠⚠ double symbol, dedicated callout box |

Set thresholds per metric using 28-day rolling averages as baselines. Avoid false alarms by requiring 2+ consecutive periods above threshold before alerting.

### Width Management

- Standard terminal: 80 characters wide
- Wide terminal / markdown: 120 characters
- Design for 80 characters; allow graceful expansion to 120

For dashboards wider than the display:
- Split into sections separated by horizontal rules (`---`)
- Use multiple narrow tables rather than one wide table
- Abbreviate column headers and use a legend below the table

### Grouping Principles

Group metrics by theme, not by visualization type:

```
## Acquisition
[KPI: new signups]  [Sparkline: signup trend]  [Table: signup sources]

## Activation
[KPI: activation rate]  [Funnel: onboarding funnel]  [Table: activation by cohort]

## Retention
[KPI: D7/D30 retention]  [Sparkline: retention trend]  [Table: cohort retention matrix]

## Revenue
[KPI: MRR]  [Sparkline: MRR trend]  [Table: revenue by plan]
```

### Refresh Cadence

Include a timestamp so the reader knows the data currency:

```
Product Analytics Dashboard
Data through: 2026-03-10 23:59 UTC | Generated: 2026-03-11 06:15 UTC
```

</analytics_domain>

## Metric Presentation Best Practices

### Number Formatting

| Value Range | Format | Example |
|------------|--------|---------|
| < 1,000 | Exact | 847 |
| 1,000 - 999,999 | Comma-separated | 14,200 |
| 1M+ | Abbreviated with 1 decimal | 2.3M |
| Percentages | 1 decimal place | 42.5% |
| Currency | 2 decimal places with symbol | $24.50 |
| Large currency | Abbreviated | $1.2M |
| Rate changes | Percentage points (pp) | +3.2pp |

### Comparison Context

Never present a number in isolation. Always pair with context:

**Bad:** "Activation rate: 42.5%"

**Good:** "Activation rate: 42.5% (▲ +3.2pp MoM, target: 45%)"

**Context to include:**
- Period-over-period change (WoW, MoM, QoQ, YoY)
- Target or benchmark
- Historical range (e.g., "12-month range: 35-48%")
- Sample size (especially for rates based on small populations)

### Statistical Annotations

When presenting comparisons or test results, include confidence information:

```
Trial-to-paid conversion:
  Variant A: 12.4% (n=2,450)
  Variant B: 14.1% (n=2,380)
  Difference: +1.7pp (95% CI: +0.3pp to +3.1pp, p=0.018)
  Verdict: Statistically significant improvement ✓
```

**When samples are small:**

```
Power user retention: 89.1% (n=65)
Note: Small sample size — treat as directional, not conclusive
```

## Annotation and Callout Patterns

### Inline Annotations

Mark notable values directly in tables and charts:

```
| Week       | WAU    | Change  | Note                      |
|------------|--------|---------|---------------------------|
| 2026-02-10 | 12,400 | +5.2%   |                           |
| 2026-02-17 | 11,800 | -4.8%   | ⚠ Holiday week            |
| 2026-02-24 | 13,100 | +11.0%  | ★ New onboarding launched  |
| 2026-03-03 | 14,200 | +8.4%   |                           |
```

### Event Timeline

Overlay product events on metrics to explain movements:

```
WAU Trend with Events
━━━━━━━━━━━━━━━━━━━━

12,400 ─────────╮
                 │  ⚠ Holiday week
11,800 ──────────╯──╮
                     │  ★ New onboarding v2 deployed
13,100 ──────────────╯──╮
                         │
14,200 ──────────────────╯

Events:
  ⚠ 2026-02-17  Holiday week (Presidents' Day)
  ★ 2026-02-24  New onboarding flow deployed (v2.4.0)
```

### Callout Boxes

Highlight key findings or warnings:

```
╔══════════════════════════════════════════════════════════════╗
║  KEY FINDING: Onboarding completion is the #1 predictor     ║
║  of 30-day retention. Users who complete onboarding retain  ║
║  at 2.3x the rate of those who do not (68% vs 29%).         ║
╠══════════════════════════════════════════════════════════════╣
║  RECOMMENDATION: Invest in reducing onboarding drop-off     ║
║  at step 3 (profile setup), where 30% of users abandon.    ║
╚══════════════════════════════════════════════════════════════╝
```

### Annotation Symbols Reference

Use consistently throughout a report:

| Symbol | Usage |
|--------|-------|
| ★ | Product event (launch, deployment, change) |
| ⚠ | Warning or anomaly requiring attention |
| ▲▼► | Metric direction (up, down, flat) |
| ✓✗ | Target met / missed |
| → | Causal or sequential relationship |

## Report Assembly Patterns

### Executive Summary Template

```
## Executive Summary

**Question:** [The framed product question from Phase 1]

**Answer:** [2-3 sentence answer with the key number highlighted]

┌─────────────────┬─────────────────┬─────────────────┐
│  Primary KPI    │  Supporting KPI │  Context KPI    │
│  [value]        │  [value]        │  [value]        │
│  [change]       │  [change]       │  [change]       │
└─────────────────┴─────────────────┴─────────────────┘

**Key insight:** [One sentence that connects the numbers to a product decision]
```

### Finding Block Template

```
### Finding N: [Title]

[One-paragraph explanation of the finding]

[Visualization: table, chart, or sparkline showing the evidence]

**Impact:** [Quantified impact or opportunity size]
**Confidence:** High / Medium / Low
**Action:** [What to do about it]
```

### Recommendations Table Template

```
## Recommendations

| # | Action | Finding | Impact | Effort | Priority |
|---|--------|---------|--------|--------|----------|
| 1 | [What to do] | Finding 2 | High | Low | Do first |
| 2 | [What to do] | Finding 1 | High | High | Plan next |
| 3 | [What to do] | Finding 4 | Med  | Low  | Quick win |
| 4 | [What to do] | Finding 3 | Low  | Med  | Backlog |
```

### Data Quality Footer Template

```
## Data Quality Notes

- **Coverage:** [date range], [N days with complete data out of M expected]
- **Known gaps:** [list any missing days, events, or segments]
- **Sample sizes:** [smallest segment: N users — sufficient/insufficient for statistical claims]
- **Caveats:** [any assumptions, proxy metrics, or known biases]
- **Confidence:** [overall confidence in the findings: high/medium/low with explanation]
```
