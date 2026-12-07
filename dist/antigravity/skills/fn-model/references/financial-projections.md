# Financial Projections Reference

Revenue modeling approaches, scenario frameworks, cash flow projections, and break-even analysis.

---

## Revenue Modeling

### Bottom-Up Model

Start from unit economics and build upward:

```
Monthly Revenue = Active Customers x ARPU
Active Customers = Previous Customers + New Customers - Churned Customers
New Customers = Leads x Conversion Rate
```

**Steps:**
1. Define acquisition channels and expected lead volumes
2. Apply conversion rates per channel
3. Apply churn rate to existing customer base
4. Add expansion revenue (upsells, seat growth)
5. Sum to monthly recurring revenue (MRR) or gross merchandise value (GMV)

**When to use:** Early-stage companies with some traction data. More credible for investors because it's grounded in observable metrics.

### Top-Down Model

Start from market size and work down:

```
Addressable Revenue = TAM x Realistic Capture Rate
Annual Revenue = Addressable Revenue x Penetration Timeline
```

**Steps:**
1. Define TAM (Total Addressable Market) with credible source
2. Narrow to SAM (Serviceable Addressable Market) — your geography, segment, price point
3. Narrow to SOM (Serviceable Obtainable Market) — realistic year 1-3 capture
4. Apply a penetration curve (not linear — typically S-curve)

**When to use:** Pre-revenue or very early stage. Useful as a sanity check against the bottom-up model. Investors expect both.

### Reconciliation

The bottom-up and top-down models should converge within 2x of each other. If they diverge significantly:

- Bottom-up >> Top-down: growth assumptions are too aggressive
- Top-down >> Bottom-up: may be under-investing in growth or market is larger than capture ability

---

## 3-Scenario Framework

Every projection set includes three scenarios with explicitly stated variable changes.

### Scenario Definitions

| Scenario | Description | Key Variable Adjustments |
|----------|-------------|--------------------------|
| **Base** | Most likely outcome given current trajectory | Use current metrics as-is |
| **Bull** | Things go well — product-market fit accelerates | Growth +30-50%, churn -20-30%, conversion +20% |
| **Bear** | Headwinds — slower adoption, higher costs | Growth -30-50%, churn +30-50%, CAC +20-30% |

### Variable Toggle Table

For each scenario, create an explicit toggle table:

| Variable | Bear | Base | Bull |
|----------|------|------|------|
| Monthly growth rate | X% | Y% | Z% |
| Churn rate | X% | Y% | Z% |
| CAC | $X | $Y | $Z |
| Conversion rate | X% | Y% | Z% |
| ARPU | $X | $Y | $Z |

This makes the model auditable — every number traces to a toggle.

---

## Cash Flow Projections

### Monthly Cash Flow Statement

Structure each month as:

```
Operating Cash Flow
  + Revenue collected (not just recognized)
  - COGS (direct costs)
  - Salaries & benefits
  - Marketing spend
  - Tools & infrastructure
  - Other operating expenses
  = Net Operating Cash Flow

Investing Cash Flow
  - Equipment / hardware
  - Capitalized development (if applicable)
  = Net Investing Cash Flow

Financing Cash Flow
  + Fundraising proceeds
  + Debt drawn
  - Debt repayments
  - Interest payments
  = Net Financing Cash Flow

Net Cash Flow = Operating + Investing + Financing
Ending Cash = Beginning Cash + Net Cash Flow
```

### Rolling Cash Flow Forecast

Maintain a rolling 12-month cash flow forecast that updates monthly:

1. **Actuals** — replace projections with actuals as each month closes
2. **Reforecast** — adjust future months based on latest actuals trend
3. **Variance tracking** — compare original projection vs. reforecast vs. actuals
4. **Cash position chart** — plot ending cash by month across all 3 scenarios

This rolling forecast feeds directly into the `fn-track` skill for ongoing monitoring.

### Key Considerations

- **Revenue recognition vs. cash collection:** SaaS annual prepay creates timing differences
- **Payment terms:** B2B often has 30-60 day payment terms; D2C collects immediately
- **Seasonal patterns:** E-commerce has Q4 spikes; B2B has Q4 budget flush
- **Hiring step functions:** Headcount increases in steps, not continuously

---

## Break-Even Analysis

### Unit-Level Break-Even

**Question:** At what volume does each unit become profitable?

```
Unit Break-Even = Fixed Costs per Unit / (Price - Variable Cost per Unit)
```

For SaaS: typically achieved quickly since marginal cost of serving one more customer is low.

### Company-Level Break-Even

**Question:** At what revenue does the company stop burning cash?

```
Break-Even Revenue = Total Fixed Costs / Gross Margin %
Break-Even Customers = Break-Even Revenue / ARPU
```

### Break-Even Timeline

Map break-even against the 3 scenarios:

| Scenario | Break-Even Month | Revenue at Break-Even | Customers at Break-Even |
|----------|------------------|-----------------------|-------------------------|
| Bear | Month X | $Y | Z |
| Base | Month X | $Y | Z |
| Bull | Month X | $Y | Z |

---

## Projection Output Format

Present projections as a month-by-month table:

| Month | New Cust | Total Cust | MRR | COGS | Gross Profit | OpEx | Net Burn | Cash |
|-------|----------|------------|-----|------|-------------|------|----------|------|
| 1 | X | X | $X | $X | $X | $X | $X | $X |
| 2 | X | X | $X | $X | $X | $X | $X | $X |
| ... | | | | | | | | |

Include a separate table for each scenario. Highlight the break-even month in each.
