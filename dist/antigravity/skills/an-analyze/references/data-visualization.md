# Data Visualization Guide

Guidance for selecting chart types, designing dashboards, and telling stories with data.

## Chart Selection

Choose based on the relationship you want to show, not by habit or aesthetics.

### By Analytical Purpose

| Purpose | Best Chart Types | Avoid |
|---------|-----------------|-------|
| **Comparison** (A vs B) | Bar chart (horizontal for many items), grouped bar, dot plot | Pie chart for more than 5 categories |
| **Trend over time** | Line chart, area chart | Bar chart for dense time series (>20 points) |
| **Part-to-whole** | Stacked bar, treemap, pie/donut (max 5 slices) | Pie with many small slices |
| **Distribution** | Histogram, box plot, violin plot | Bar chart (implies discrete categories) |
| **Correlation** | Scatter plot, bubble chart, heatmap | Line chart (implies time ordering) |
| **Ranking** | Horizontal bar chart, lollipop chart | Vertical bar when labels are long |
| **Flow / process** | Sankey diagram, funnel chart | Pie chart |
| **Geographic** | Choropleth map, bubble map | Bar chart when geography matters |

### Quick Decision Tree

1. **How many variables?**
   - One variable: histogram, bar chart, or single number (KPI)
   - Two variables: scatter, line, or bar depending on type
   - Three+ variables: bubble, heatmap, small multiples, or faceted charts

2. **Is time involved?**
   - Yes, continuous: line chart
   - Yes, discrete periods: bar or grouped bar
   - No: see purpose table above

3. **How many data points?**
   - 1-5: number callouts or simple bar
   - 5-20: bar, pie (if part-to-whole), or line
   - 20-100: line, scatter, or heatmap
   - 100+: heatmap, density plot, or aggregated summaries

## Chart Design Principles

### Data-Ink Ratio

Every pixel should earn its place. Remove elements that do not help the reader understand the data:

- Remove gridlines unless they aid comparison (light gridlines on Y-axis are often sufficient)
- Remove borders around charts and legends
- Remove 3D effects entirely
- Use direct labeling instead of legends when practical (label each line directly)

### Axes and Labels

- Always label both axes with clear names and units
- Start Y-axis at zero for bar charts (to avoid visual exaggeration)
- Line charts may start at a non-zero baseline if the range is narrow relative to values
- Use human-readable date formats on time axes ("Jan 2025" not "2025-01-01")
- Rotate labels only as a last resort; prefer horizontal bars or abbreviations

### Color

- Use a single accent color for the main finding; gray for context/comparison
- Limit to 5-7 distinct colors per chart
- Use sequential palettes (light-to-dark) for magnitude
- Use diverging palettes (e.g., blue-white-red) for above/below a threshold
- Ensure sufficient contrast for accessibility; do not rely on color alone

### Annotation

- Annotate notable events directly on the chart (product launches, outages, seasonality)
- Call out the key takeaway in a subtitle or annotation, not just the chart title
- Use reference lines for targets, averages, or benchmarks

## Dashboard Design

### Layout Principles

1. **Top-down narrative**: Place the most important metric or summary at the top-left; details flow downward and to the right
2. **Consistent grid**: Align charts to a grid (2-3 columns). Irregular sizes create visual noise.
3. **Group by theme**: Cluster related charts under section headers (e.g., "Acquisition", "Engagement", "Revenue")
4. **KPI row first**: Start with a row of 3-5 single-number KPIs before any charts
5. **Filter bar at top**: If the dashboard supports filtering (date range, segment), place controls at the top so they affect everything below

### Dashboard Sizing

| Dashboard Type | Charts | Recommended Layout |
|----------------|--------|--------------------|
| Executive summary | 4-6 | KPI row + 2x2 grid |
| Operational | 8-12 | KPI row + 3-column grid, scrollable |
| Deep dive | 12-20 | Tabbed sections, each with 4-6 charts |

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
| Warning | 1-2 standard deviations from baseline | Yellow highlight or warning symbol |
| Critical | >2 standard deviations from baseline | Red highlight or alert symbol |

Set thresholds per metric. Avoid false alarms by using moving baselines (28-day rolling average) rather than fixed values.

### Common Mistakes

- Too many charts crammed on one screen (prefer drilling down over density)
- Inconsistent date ranges between charts on the same dashboard
- Using different color palettes for the same dimension across charts
- Missing "last updated" timestamp

## Storytelling with Data

### Narrative Structure

An analytical story follows a pattern similar to journalism: lead with the conclusion, then support it.

1. **Headline**: State the finding ("Trial-to-paid conversion dropped 12% in Q3")
2. **Context**: Why this matters ("This reversed a 6-quarter growth trend")
3. **Evidence**: Show the chart or table that proves it
4. **Cause**: What explains it, if known ("New onboarding flow launched August 1")
5. **Action**: What to do about it ("Recommend A/B testing the original onboarding against the new flow")

### Presentation Order

- Lead with the answer, not the methodology
- Show the big picture first, then drill into details
- Compare to a meaningful baseline (prior period, target, benchmark)
- End with clear recommendations, not just observations

### Annotation as Narrative Device

Annotations on charts do double duty: they explain the data and advance the story.

- Mark inflection points: "Campaign launched here"
- Highlight anomalies: "Server outage, data incomplete"
- Show targets: dotted line at the goal
- Separate time periods: shaded regions for before/after a change

### Audience Adaptation

| Audience | Emphasis | Level of Detail |
|----------|----------|-----------------|
| Executives | Business impact, decisions needed | KPIs + 1-2 charts, one-page summary |
| Managers | Trends, team performance, action items | 4-6 charts, 2-3 page report |
| Analysts | Methodology, edge cases, raw data | Full detail, appendices, query documentation |
| Engineering | System metrics, root causes | Time-series detail, log-level evidence |

Adapt the report depth to the audience. An executive report with 20 charts and raw SQL is as ineffective as an analyst brief that omits the methodology.

## Statistical Visualization

### Presenting Significance

When visualizing comparisons with statistical tests:

- Always show confidence intervals as error bars or ranges, not just point estimates
- Annotate p-values and effect sizes directly on comparison charts
- Use overlapping CI visualization: if two CIs overlap substantially, the difference is likely not significant
- For multiple comparisons, clearly indicate which comparisons were pre-planned (primary) and which are exploratory

### Distribution Visualization

When presenting distributions (not just averages):

- Show box plots or violin plots alongside means to reveal the shape
- Annotate key percentiles (p10, p25, median, p75, p90) rather than just the average
- Highlight when the mean and median diverge significantly (indicates skew)
- Use log scale for highly skewed distributions (revenue, latency) to make patterns visible
