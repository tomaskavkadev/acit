# Market Research Reference

## Market Sizing Framework

### TAM (Total Addressable Market)

The total revenue opportunity if 100% market share were achieved.

**Top-down approach:**
1. Start with industry reports (Statista, IBISWorld, Grand View Research)
2. Identify the broadest category the idea fits
3. Apply geographic and segment filters

**Bottom-up approach:**
1. Estimate number of potential customers in the target segment
2. Multiply by average revenue per customer (ARPU)
3. Cross-validate with top-down figure

Always use both approaches. If they diverge by more than 3x, investigate the gap.

### SAM (Serviceable Addressable Market)

The portion of TAM reachable with the current business model.

Filters to apply:
- Geographic reach (where can you actually sell?)
- Customer segment (who can you actually serve?)
- Distribution channels (how will you reach them?)
- Pricing tier (which part of the market can you price into?)

SAM is typically 10-40% of TAM for most startups.

### SOM (Serviceable Obtainable Market)

Realistic capture in the first 2-3 years.

Estimation methods:
- Comparable company early revenue benchmarks
- Market share of newest entrant in the space
- Bottleneck analysis: what limits growth? (sales capacity, production, etc.)

SOM is typically 1-5% of SAM for new entrants.

---

## Data Sources

### Free / Freemium

| Source | Best For | Limitations |
|--------|----------|-------------|
| Google Trends | Trend direction, seasonality | No absolute volume |
| Statista (free tier) | High-level industry stats | Limited detail |
| Census Bureau / BLS | Demographics, employment | US-centric, lagging |
| Crunchbase (free) | Funding rounds, competitors | Limited API |
| SimilarWeb (free) | Web traffic estimates | Rough estimates |
| Reddit / HN / X | Sentiment, pain points | Anecdotal, biased |

### Paid / Premium

| Source | Best For |
|--------|----------|
| Statista Premium | Detailed market forecasts |
| IBISWorld | Industry reports with revenue data |
| PitchBook | Private company financials |
| SEMrush / Ahrefs | Search demand, keyword volume |

### Proxy Metrics

When direct market data is unavailable:
- **Search volume** — monthly searches for related terms (Google Keyword Planner)
- **Job postings** — hiring in the space signals growth (LinkedIn, Indeed)
- **Funding activity** — VC investment in adjacent companies (Crunchbase)
- **Patent filings** — innovation velocity in the domain
- **Community size** — subreddit subscribers, Discord members, GitHub stars

---

## Trend Identification

### What Qualifies as a Trend

A trend is a sustained directional shift, not a spike. Require:
- Duration: visible over >= 12 months
- Multiple signals: appears in >= 2 independent data sources
- Causal driver: identifiable force behind the shift (regulation, technology, demographics)

### Trend Categories

| Category | Examples | Signal Sources |
|----------|----------|---------------|
| **Technology** | AI adoption, no-code tools | Gartner, GitHub trends, HN |
| **Regulatory** | GDPR, AI regulation | Government sites, legal blogs |
| **Demographic** | Remote work, aging population | Census, BLS, surveys |
| **Economic** | Inflation impact, budget shifts | Fed data, earnings calls |
| **Behavioral** | Creator economy, subscription fatigue | Social media, surveys |

### Trend Scoring

For each identified trend, score:

| Dimension | 1 (Weak) | 5 (Strong) |
|-----------|----------|------------|
| **Relevance** | Tangential to the idea | Directly enables/drives demand |
| **Momentum** | Flattening or early | Accelerating, mainstream adoption |
| **Duration** | < 1 year signal | 3+ year sustained shift |

Report >= 3 trends with citations. Each citation must include a URL or specific source name with date.

---

## Market Timing Assessment

### Signals of Good Timing

- Adjacent solutions getting funded (market is hot, not yet saturated)
- Customer complaints about existing solutions visible in forums
- Technology enabler just became accessible (cost dropped, API released)
- Regulation creating new requirements

### Signals of Bad Timing

- Market leader just launched the same feature
- VC funding in the space has peaked and is declining
- Technology is still too expensive or immature
- Customer awareness of the problem is near zero

### The "Why Now?" Test

Answer: "Why couldn't this have been built 2 years ago, and why will it be too late in 2 years?"

If the answer is weak, timing risk is high.

---

## Confidence Scoring Methodology

Every finding must carry a confidence level. Use this framework:

| Confidence Level | Criteria | How to Report |
|-----------------|----------|---------------|
| **High** | 3+ independent sources agree; at least one is quantitative with disclosed methodology | State as fact with citations |
| **Medium** | 2 sources agree, or 1 strong quantitative source with good methodology | State with "data suggests" language; note limitation |
| **Low** | Single source, qualitative only, anecdotal, or contradictory across sources | State as hypothesis; recommend validation experiment |

### Signal vs Noise in Early Validation Data

Early-stage market research is inherently noisy. Apply these filters:

| Signal | Noise | How to Tell |
|--------|-------|-------------|
| Consistent pain across 3+ unrelated sources | One viral complaint thread | Check if sources are truly independent |
| Sustained trend over 12+ months | Single data point spike | Look at trend duration, not amplitude |
| Funding activity across multiple companies | One large raise in the space | Count unique companies, not total dollars |
| Organic community growth (subreddit, Discord) | Paid promotion or PR burst | Check growth rate consistency, not absolute size |
| Job posting volume increasing steadily | Seasonal hiring spike | Compare year-over-year, not month-over-month |

When confidence is Low, recommend a lean validation experiment rather than treating the data as actionable.

---

## Lean Validation Methods for Market Research

When secondary research is insufficient, recommend one of these methods to the AC:

| Method | What It Validates | Time | Cost | How |
|--------|------------------|------|------|-----|
| **Google Ads Smoke Test** | Demand for the problem statement | 3-7 days | $200-500 | Run ads targeting problem keywords; measure CTR and signup intent |
| **Landing Page Test** | Market interest and positioning | 1-2 days | $100-300 | Single page describing the solution; measure signups or waitlist joins |
| **Search Volume Analysis** | Problem awareness level | 1 day | Free | Compare search volumes for problem terms vs solution terms |
| **Community Poll** | Segment-level pain severity | 1-3 days | Free | Post a structured question in relevant communities |
| **Expert Interview** | Market structure and timing | 1-2 hours | Free-$200 | Talk to 2-3 people who work in the space |

---

## Output Template

```markdown
## Market Research Report

### Market Sizing

| Metric | Value | Method | Sources | Confidence |
|--------|-------|--------|---------|------------|
| TAM | $X | Top-down / Bottom-up | [source] | H/M/L |
| SAM | $X | Filtered TAM | [source] | H/M/L |
| SOM | $X | Comparable / Bottleneck | [source] | H/M/L |

### Key Trends

1. **[Trend Name]** — [description]. [Score: X/5 relevance, X/5 momentum]. Confidence: H/M/L. Source: [citation]
2. ...
3. ...

### Market Timing

- Why now: [answer]
- Timing risk: Low / Medium / High
- Evidence: [specific signals]

### Pre-Mortem Hypothesis Check

| Hypothesis | Result | Evidence |
|-----------|--------|---------|
| [hypothesis 1] | Confirmed / Refuted / Untested | [evidence or gap] |

### Confidence Assessment

- Overall confidence: High / Medium / Low
- Strongest data point: [what]
- Biggest gap: [what we couldn't find]
- Recommended validation: [lean experiment if confidence is Low]
```
