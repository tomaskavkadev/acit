# Business-Type Templates

Assumption templates and key metrics for specific business types. Select the template matching the `<business-type>` argument in `/acit:fn-model`.

---

## SaaS

### Key Metrics

| Metric | Definition | Healthy Range |
|--------|-----------|---------------|
| **MRR** | Monthly Recurring Revenue | Growth metric, not a target |
| **ARR** | Annual Recurring Revenue (MRR x 12) | Growth metric, not a target |
| **Net Revenue Retention (NRR)** | (Starting MRR + Expansion - Contraction - Churn) / Starting MRR | > 110% for enterprise, > 100% for SMB |
| **Gross Revenue Retention (GRR)** | (Starting MRR - Contraction - Churn) / Starting MRR | > 90% enterprise, > 80% SMB |
| **Logo Churn** | % of customers lost per month | < 2% monthly for SMB, < 1% for enterprise |
| **Revenue Churn** | % of MRR lost per month (before expansion) | < 2% monthly |
| **Expansion Revenue** | Additional revenue from existing customers | Track as % of new MRR |
| **CAC Payback** | Months to recover acquisition cost | < 12 months SMB, < 18 months enterprise |

### Assumption Checklist

1. **Pricing model** — per-seat, per-usage, flat tier, hybrid
2. **Average contract value (ACV)** — annual price x expected seat count
3. **Monthly churn rate** — logo and revenue churn separately
4. **Expansion rate** — monthly NRR from upsells and seat growth
5. **Sales cycle length** — days from lead to close
6. **Conversion funnel** — visitor > trial > paid conversion rates
7. **Gross margin** — hosting, support, API costs per customer
8. **Headcount plan** — engineering, sales, support ratios

### Revenue Formula

```
MRR(t) = MRR(t-1) + New MRR + Expansion MRR - Contraction MRR - Churned MRR
ARR = MRR x 12
```

### SaaS-Specific Outputs

- MRR waterfall chart (new, expansion, contraction, churn)
- Cohort retention curves by signup month
- NRR trend over time
- ARR growth rate (month-over-month and year-over-year)
- Quick ratio: (New MRR + Expansion MRR) / (Contraction MRR + Churned MRR) — target > 4

---

## Marketplace

### Key Metrics

| Metric | Definition | Healthy Range |
|--------|-----------|---------------|
| **GMV** | Gross Merchandise Value (total transaction volume) | Growth metric |
| **Take Rate** | Revenue / GMV (platform fee percentage) | 5-30% depending on category |
| **Net Revenue** | GMV x Take Rate | Growth metric |
| **Supply Liquidity** | % of listings that transact within X days | > 30% for healthy marketplace |
| **Demand Fill Rate** | % of buyer searches that result in a transaction | > 20% |
| **Supply-Side CAC** | Cost to acquire each supplier/seller | Track separately from demand |
| **Demand-Side CAC** | Cost to acquire each buyer | Track separately from supply |
| **Repeat Rate** | % of buyers who transact again within 90 days | > 30% |

### Assumption Checklist

1. **Take rate** — percentage of GMV retained as revenue
2. **Average order value (AOV)** — average transaction size
3. **Supply acquisition cost** — cost to onboard each seller/provider
4. **Demand acquisition cost** — cost to acquire each buyer
5. **Supply churn** — % of active suppliers who stop listing per month
6. **Demand churn** — % of active buyers who stop purchasing per month
7. **Transaction frequency** — average transactions per buyer per month
8. **Liquidity metrics** — match rate, fill rate, time to first transaction
9. **COGS** — payment processing, insurance, logistics (if applicable)

### Revenue Formula

```
GMV(t) = Active Buyers(t) x Transactions per Buyer x AOV
Net Revenue(t) = GMV(t) x Take Rate
Active Buyers(t) = Active Buyers(t-1) + New Buyers - Churned Buyers
```

### Marketplace-Specific Outputs

- GMV growth alongside net revenue growth
- Supply/demand ratio over time (chicken-and-egg tracking)
- Unit economics per transaction (not just per customer)
- Liquidity score trend
- Take rate sensitivity analysis (higher take rate vs. growth trade-off)

---

## API-as-a-Service

### Key Metrics

| Metric | Definition | Healthy Range |
|--------|-----------|---------------|
| **API Calls** | Total API requests per period | Growth metric |
| **Revenue per Call** | Average revenue per API call | Depends on tier |
| **Usage Growth** | MoM growth in API calls from existing customers | > 10% MoM |
| **Net Revenue Retention** | Revenue from same customers over time | > 120% (usage naturally grows) |
| **Infrastructure Cost per Call** | Server + bandwidth + processing cost per request | Should decrease with scale |
| **Gross Margin per Call** | (Revenue per Call - Cost per Call) / Revenue per Call | > 60% |
| **Developer Activation Rate** | % of signups that make first API call | > 30% |
| **Time to First Call** | Hours/days from signup to first API request | < 1 hour ideal |

### Assumption Checklist

1. **Pricing tiers** — free tier limits, paid tier pricing, overage rates
2. **Usage unit** — what is metered (API calls, compute time, data volume, etc.)
3. **Average usage per customer** — calls per month by tier
4. **Usage growth curve** — how usage ramps after integration
5. **Free-to-paid conversion** — % of free tier users who upgrade
6. **Integration stickiness** — churn is low once integrated (typical: < 2% monthly)
7. **Infrastructure scaling** — cost per call at different volume levels
8. **Support cost** — developer support is a significant cost center
9. **Metering granularity** — per-call, per-second, per-MB

### Revenue Formula

```
Revenue(t) = Sum over tiers of: (Customers in Tier x Tier Base Price) + Overage Revenue
Overage Revenue = Max(0, Actual Usage - Tier Included Usage) x Overage Rate
```

### API-Specific Outputs

- Revenue by tier breakdown over time
- Usage growth curves by customer cohort
- Infrastructure cost scaling analysis (cost per call at 10x, 100x volume)
- Free tier cost (investment in developer acquisition)
- Gross margin by usage tier (higher tiers often have better margins)

---

## Template Selection Logic

When the AC provides a `<business-type>`:

1. **Exact match** — use the matching template above
2. **Partial match** — e.g., "b2b-saas" maps to SaaS; "two-sided marketplace" maps to Marketplace
3. **Hybrid** — e.g., "saas-marketplace" — combine relevant metrics from both templates
4. **No match** — use general assumptions from the SKILL.md workflow and ask the AC to confirm which metrics matter most

For business types not covered (D2C, fintech, hardware, etc.), adapt the closest template and add domain-specific metrics during Phase 1 assumptions gathering.
