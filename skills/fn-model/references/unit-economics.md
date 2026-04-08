# Unit Economics Reference

Formulas, benchmarks, and frameworks for building the unit economics layer of a financial model.

---

## Customer Acquisition Cost (CAC)

**Formula:** `CAC = Total Sales & Marketing Spend / New Customers Acquired`

### Blended vs. Channel CAC

- **Blended CAC** — total spend across all channels divided by total new customers
- **Channel CAC** — spend per channel (paid search, content, outbound, partnerships) divided by customers from that channel

### Fully-Loaded CAC

Include: ad spend, sales team salaries, sales tools, onboarding costs, attribution overhead.
Exclude: product development, general admin, customer success (post-acquisition).

### Benchmarks by Business Type

| Business Type | Typical CAC Range | Notes |
|---------------|-------------------|-------|
| B2B SaaS (SMB) | $200 - $2,000 | Self-serve lowers CAC |
| B2B SaaS (Enterprise) | $5,000 - $50,000+ | Long sales cycles |
| D2C E-commerce | $20 - $200 | Highly channel-dependent |
| Marketplace (demand side) | $50 - $500 | Both sides need acquisition |
| Marketplace (supply side) | $100 - $1,000 | Often higher due to onboarding |
| API-as-a-Service | $500 - $5,000 | Developer marketing + sales engineering |
| Fintech | $100 - $1,000 | Regulatory costs add up |

---

## Lifetime Value (LTV)

**Simple formula:** `LTV = ARPU x Gross Margin % x Average Customer Lifetime`

**With churn:** `LTV = (ARPU x Gross Margin %) / Monthly Churn Rate`

### Components

- **ARPU** (Average Revenue Per User) — monthly or annual
- **Gross Margin %** — revenue minus direct costs of serving the customer
- **Churn Rate** — percentage of customers lost per period
- **Expansion Revenue** — upsells, cross-sells, seat expansion (net revenue retention)

### LTV with Expansion

`LTV = (ARPU x Gross Margin % x Net Revenue Retention) / (Churn Rate + Discount Rate - Net Revenue Retention + 1)`

For simplicity, the standard formula is usually sufficient for early-stage models. Use the expansion-adjusted formula when NRR > 110%.

### LTV by Business Type

| Business Type | LTV Drivers | Typical Lifetime |
|---------------|-------------|-----------------|
| SaaS (SMB) | Seat expansion, plan upgrades | 24-36 months |
| SaaS (Enterprise) | Multi-year contracts, upsells | 36-60+ months |
| Marketplace | Repeat transactions, GMV growth | Varies by category |
| API-as-a-Service | Usage growth, tier upgrades | 24-48 months |
| D2C E-commerce | Repeat purchase rate, AOV growth | 12-24 months |

---

## LTV:CAC Ratio

**Formula:** `LTV:CAC = LTV / CAC`

### Benchmarks

| Ratio | Interpretation |
|-------|---------------|
| < 1:1 | Losing money on every customer — unsustainable |
| 1:1 - 2:1 | Marginal — need to improve unit economics |
| 3:1 | Healthy benchmark for most business types |
| > 5:1 | May be under-investing in growth |

**Target:** 3:1 or higher for venture-backed businesses. Below 3:1 signals a need to reduce CAC or increase LTV before scaling spend.

---

## Payback Period

**Formula:** `Payback Period (months) = CAC / (ARPU x Gross Margin %)`

### Benchmarks

| Business Type | Target Payback |
|---------------|----------------|
| B2B SaaS (SMB) | < 12 months |
| B2B SaaS (Enterprise) | < 18 months |
| D2C E-commerce | < 3 months |
| Marketplace | < 6 months |
| API-as-a-Service | < 12 months |

**Why it matters:** Payback period determines how much working capital is needed to fund growth. Shorter payback = less cash required to scale.

---

## Gross Margin

**Formula:** `Gross Margin % = (Revenue - COGS) / Revenue`

### What Counts as COGS

| Include (COGS) | Exclude (OpEx) |
|-----------------|----------------|
| Hosting/infrastructure | Sales & marketing |
| Customer support (Tier 1) | Product development |
| Payment processing fees | General & admin |
| Third-party API costs | Customer success (strategic) |
| Data costs | Office/facilities |

### Benchmarks

| Business Type | Target Gross Margin |
|---------------|---------------------|
| SaaS | 70 - 85% |
| Marketplace | 60 - 75% (on take rate revenue) |
| API-as-a-Service | 60 - 80% (infrastructure-dependent) |
| D2C E-commerce | 40 - 65% |
| Fintech | 50 - 70% |
| Hardware + Software | 40 - 60% |

---

## Burn Rate

**Gross Burn:** `Total monthly operating expenses`

**Net Burn:** `Total monthly expenses - Total monthly revenue`

### Burn Multiple

**Formula:** `Burn Multiple = Net Burn / Net New ARR`

The burn multiple measures capital efficiency — how much cash is consumed to generate each dollar of new ARR.

| Burn Multiple | Rating |
|---------------|--------|
| < 1x | Excellent — generating more ARR than burning |
| 1x - 1.5x | Good — efficient growth |
| 1.5x - 2x | Moderate — acceptable for early stage |
| 2x - 3x | Concerning — need to improve efficiency |
| > 3x | Poor — unsustainable burn rate |

### Tracking Burn

- Calculate monthly, review quarterly trend
- Separate fixed burn (salaries, rent, tools) from variable burn (marketing, contractors)
- Flag if net burn is increasing faster than revenue growth
- Track burn multiple alongside raw burn to assess efficiency

---

## Runway

**Formula:** `Runway (months) = Cash on Hand / Net Monthly Burn Rate`

### Decision Framework

| Runway | Action |
|--------|--------|
| > 18 months | Comfortable — focus on growth |
| 12 - 18 months | Start planning next raise |
| 6 - 12 months | Actively fundraising or cutting costs |
| < 6 months | Emergency mode — cut to extend or bridge |

### Runway Scenario Modeling

Always model runway under three scenarios:

| Scenario | Burn Assumption | Revenue Assumption | Typical Impact |
|----------|----------------|-------------------|----------------|
| Best case | Current burn, no new hires | Revenue grows at current MoM rate | Longest runway |
| Base case | Planned hiring + spend | Revenue at conservative growth | Planning target |
| Worst case | Planned spend + overruns | Revenue flat or declining | Minimum viable runway |

### Adjustments

- Factor in revenue growth reducing net burn over time
- Account for one-time expenses (hiring, equipment)
- Model runway under each scenario (base, bull, bear)
- Include accounts receivable delays for B2B models

---

## Putting It Together

When building the unit economics layer, present results as a summary table:

| Metric | Value | Benchmark | Status |
|--------|-------|-----------|--------|
| Blended CAC | $X | $Y range | On track / Needs work |
| LTV | $X | — | — |
| LTV:CAC | X:1 | 3:1+ | On track / Needs work |
| Payback | X months | < Y months | On track / Needs work |
| Gross Margin | X% | Y - Z% | On track / Needs work |
| Burn Multiple | Xx | < 2x | Efficient / Concerning |
| Net Burn | $X/mo | — | — |
| Runway | X months | > 18 mo | Comfortable / At risk |

Always trace each number back to its input assumption so the AC can adjust and recompute.
