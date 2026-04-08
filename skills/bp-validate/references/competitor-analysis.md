# Competitor Analysis Reference

## Competitor Identification

### Where to Find Competitors

| Method | How | Tools |
|--------|-----|-------|
| **Direct search** | Google the problem statement, not the solution | WebSearch |
| **Alternative-to sites** | AlternativeTo, G2, Capterra, Product Hunt | WebSearch |
| **Funding databases** | Search Crunchbase by category | WebSearch, Perplexity |
| **App stores** | Search iOS/Android/Chrome stores | agent-browser |
| **Social listening** | Reddit threads asking "what do you use for X?" | WebSearch |
| **Job boards** | Companies hiring for the problem domain | WebSearch |

### Competitor Categories

| Type | Definition | Example |
|------|-----------|---------|
| **Direct** | Same problem, same solution approach | Notion vs. Coda |
| **Indirect** | Same problem, different approach | Notion vs. pen-and-paper |
| **Potential** | Adjacent players who could pivot in | Slack adding project management |
| **Substitute** | Customer does nothing / DIY workaround | Spreadsheet hacks |

Identify >= 5 competitors total. At least 3 must be direct competitors.

---

## Competitor Matrix

The core deliverable. One row per competitor, columns for key dimensions.

### Standard Columns

| Column | What to Capture |
|--------|----------------|
| **Name** | Company/product name |
| **Type** | Direct / Indirect / Potential / Substitute |
| **Founded** | Year (signals maturity) |
| **Funding** | Total raised or revenue stage (bootstrapped, seed, Series A+) |
| **Pricing** | Free tier? Entry price? Enterprise pricing? |
| **Target Segment** | SMB / Mid-market / Enterprise / Consumer |
| **Key Features** | Top 3-5 differentiating features |
| **Weaknesses** | Known complaints, gaps, limitations |
| **Market Position** | Leader / Challenger / Niche / New entrant |

### Feature Comparison

For the top 5 direct competitors, build a feature comparison grid:

```markdown
| Feature | Us (Planned) | Comp A | Comp B | Comp C | Comp D | Comp E |
|---------|-------------|--------|--------|--------|--------|--------|
| Feature 1 | Y | Y | Y | N | Y | N |
| Feature 2 | Y | N | Y | Y | N | N |
| Feature 3 | Y | N | N | N | N | N |
```

Mark the proposed idea's planned features. Highlight features where the idea would be the only (or one of few) providers — these are differentiation candidates.

---

## Positioning Map

Plot competitors on a 2D map using the two most important dimensions for the target customer.

### Choosing Axes

Pick axes that:
- Matter to the ICP (validated by ICP research)
- Show meaningful spread among competitors
- Reveal a gap where the idea can position

Common axis pairs:
- Price vs. Complexity
- Breadth vs. Depth
- Self-serve vs. White-glove
- SMB-focused vs. Enterprise-focused
- General-purpose vs. Specialized

### Map Format

```
High [Axis Y]
    |
    |   CompA        CompB
    |
    |        [GAP - our position?]
    |
    |   CompC
    |              CompD    CompE
    |
    +------------------------------- High [Axis X]
Low
```

Identify the **gap** — the quadrant with few or no competitors that aligns with the ICP's priorities.

---

## Moat Analysis

For each of the top 3 direct competitors, assess their defensibility.

### Moat Types

| Moat Type | Description | Strength Signal |
|-----------|-------------|-----------------|
| **Network Effects** | Product improves as more users join | User count, marketplace liquidity |
| **Switching Costs** | Painful to leave (data lock-in, integrations) | Integration depth, data volume |
| **Scale Economies** | Unit cost drops with volume | Pricing pressure on smaller players |
| **Brand** | Trusted name, top-of-mind recall | NPS, organic search volume |
| **Data** | Proprietary dataset that improves the product | Unique data sources, ML models |
| **Regulatory** | Licenses, certifications, compliance | Barriers to entry |
| **Technology** | Patents, proprietary tech, hard-to-replicate IP | Patent count, technical complexity |

### Moat Score

For each competitor:
- List which moat types they have (0-7)
- Rate each as Weak / Moderate / Strong
- Overall: **Low** (0-1 weak), **Medium** (2-3 moderate), **High** (4+ or any strong)

### Vulnerability Assessment

Even strong competitors have weak points:
- **Stale UX** — product not redesigned in years
- **Pricing anger** — Reddit/Twitter complaints about cost
- **Feature bloat** — doing too much, poorly
- **Segment neglect** — ignoring a growing customer segment
- **Tech debt** — slow releases, known bugs, outdated stack
- **Founder departure** — leadership changes signal instability

---

## Competitive Response Prediction

| Response Type | Likelihood | Timeline | Impact |
|---------------|-----------|----------|--------|
| **Ignore** | High if niche | Indefinite | Low |
| **Copy feature** | Medium | 3-6 months | Medium |
| **Acquire** | Low unless traction | 12+ months | High (positive) |
| **Price war** | Medium if commodity | 1-3 months | High (negative) |
| **Partner** | Low | 6+ months | Medium (positive) |

---

## Confidence Scoring for Competitor Data

Not all competitor intelligence is equally reliable. Rate confidence per data point:

| Data Type | High Confidence | Medium Confidence | Low Confidence |
|-----------|----------------|-------------------|----------------|
| Pricing | Visible on website, verified firsthand | Mentioned in reviews or press | Estimated from indirect signals |
| Funding | Crunchbase/PitchBook confirmed | Press release only | Rumor or estimate |
| Features | Observed on product/docs | Listed on comparison sites | Inferred from marketing copy |
| Market share | Industry report with methodology | Analyst estimate | Self-reported or extrapolated |
| Weaknesses | Multiple independent user complaints | Single review source | Speculation based on product age |

When a critical finding (e.g., dominant player, market saturation) relies on Low confidence data, flag it explicitly and recommend verification.

---

## Output Template

```markdown
## Competitor Analysis Report

### Competitor Matrix

| Name | Type | Founded | Funding | Pricing | Segment | Key Strengths | Weaknesses | Data Confidence |
|------|------|---------|---------|---------|---------|--------------|------------|----------------|
| ... | ... | ... | ... | ... | ... | ... | ... | H/M/L |

### Feature Comparison

[Feature grid for top 5 direct competitors]

### Positioning Map

[2D map with axis labels and competitor positions]
- Gap identified: [description]
- Proposed position: [where the idea would sit]

### Moat Assessment

| Competitor | Moat Types | Overall Moat | Key Vulnerability |
|-----------|-----------|-------------|-------------------|
| ... | ... | ... | ... |

### Competitive Response

- Most likely response: [what]
- Timeline: [when]
- Recommended counter-strategy: [how to prepare]

### Pre-Mortem Hypothesis Check

| Hypothesis | Result | Evidence |
|-----------|--------|---------|
| [hypothesis 1] | Confirmed / Refuted / Untested | [evidence or gap] |

### Confidence Assessment

- Overall confidence: High / Medium / Low
- Strongest data point: [what]
- Biggest gap: [what we couldn't find]
```
