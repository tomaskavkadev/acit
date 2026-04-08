# KPI Frameworks

Selection guide for choosing the right metrics framework based on business type, stage, and outcome category.

---

## North Star Metric

A single metric that best captures the core value your product delivers to customers. All other KPIs should ladder up to it.

**When to use:** Always. Every metrics package should identify the North Star even if the outcome targets a narrower slice.

**Examples by domain:**

| Domain | North Star | Why |
|--------|-----------|-----|
| SaaS | Weekly Active Users performing core action | Captures engagement + retention in one number |
| Marketplace | Transactions completed per week | Reflects both supply and demand health |
| E-commerce | Revenue per visitor (RPV) | Combines traffic quality, conversion, and AOV |
| Content | Time spent consuming content per DAU | Measures genuine engagement, not vanity visits |
| Fintech | Monthly transacting users | Shows real adoption beyond signup |

**Structure:** North Star + 3-4 supporting input metrics that influence it.

---

## AARRR (Pirate Metrics)

Five-stage funnel framework. Best for growth-oriented outcomes.

| Stage | Measures | Key Metrics |
|-------|----------|-------------|
| **Acquisition** | How users find you | Visitors, signups, CAC, channel mix |
| **Activation** | First value moment | Onboarding completion, time-to-value, setup rate |
| **Retention** | Users coming back | D1/D7/D30 retention, WAU/MAU ratio, churn rate |
| **Revenue** | Users paying | Conversion rate, ARPU, LTV, expansion revenue |
| **Referral** | Users inviting others | Viral coefficient, NPS, referral rate |

**When to use:** Early-to-mid stage products optimizing the full funnel. Choose the stage that matches the outcome, then pick 1-2 metrics from that stage plus 1 from an adjacent stage.

---

## Domain-Specific Frameworks

### SaaS Metrics

**Core metrics:**

- **MRR / ARR** -- Monthly/Annual Recurring Revenue. The heartbeat metric.
- **Net Revenue Retention (NRR)** -- (Starting MRR + Expansion - Contraction - Churn) / Starting MRR. Target: >100% means growth without new customers.
- **CAC Payback Period** -- Months to recover customer acquisition cost. Healthy: <12 months.
- **LTV:CAC Ratio** -- Lifetime value divided by acquisition cost. Healthy: >3:1.
- **Logo Churn Rate** -- Customers lost / Starting customers per period. Healthy: <5% annual for enterprise, <7% for SMB.
- **Revenue Churn Rate** -- MRR lost / Starting MRR per period. More important than logo churn because it weights by value.
- **DAU/MAU Ratio** -- Daily active / Monthly active users. Measures stickiness. >25% is strong for B2B SaaS.
- **Expansion Revenue %** -- Upsell + cross-sell as % of new MRR. Healthy: >30%.

**Cohort analysis:** Track retention and revenue by signup cohort (monthly). Look for improving curves over time.

### Marketplace Metrics

**Core metrics:**

- **GMV (Gross Merchandise Value)** -- Total transaction volume. Top-line health.
- **Take Rate** -- Revenue / GMV. Pricing power indicator.
- **Liquidity** -- % of listings that transact within a time window. The marketplace health metric.
- **Supply/Demand Ratio** -- Sellers per buyer or listings per search. Balance indicator.
- **Repeat Transaction Rate** -- % of buyers/sellers who transact again within 90 days.
- **Time to First Transaction** -- For new users on both sides. Activation metric.
- **CAC by Side** -- Acquisition cost for supply vs. demand. Often asymmetric.
- **Cross-Side Network Effects** -- Does adding supply increase demand engagement (and vice versa)?

**Key insight:** Marketplaces must track both sides independently. A metric that looks healthy in aggregate may hide a supply-side or demand-side problem.

### E-Commerce Metrics

**Core metrics:**

- **Conversion Rate** -- Orders / Sessions. Segment by traffic source, device, new vs. returning.
- **Average Order Value (AOV)** -- Revenue / Orders. Track alongside conversion (they often trade off).
- **Revenue Per Visitor (RPV)** -- Revenue / Sessions. Combines conversion and AOV.
- **Cart Abandonment Rate** -- Carts created but not purchased / Carts created. Benchmark: 60-80%.
- **Customer Lifetime Value (LTV)** -- Projected total revenue from a customer. Use 12-month or 24-month windows.
- **Repeat Purchase Rate** -- % of customers who buy again within 90/180/365 days.
- **Return Rate** -- Units returned / Units sold. Critical for apparel (15-30% typical).
- **Inventory Turnover** -- COGS / Average inventory. Higher is better (but not at the cost of stockouts).

---

## Metric Types

### Leading vs. Lagging

| Type | Definition | Example |
|------|-----------|---------|
| **Leading** | Predicts future outcomes; actionable now | Feature adoption rate, trial activation, NPS |
| **Lagging** | Confirms past outcomes; harder to influence directly | Revenue, churn rate, LTV |

**Rule:** Every metrics package needs at least one of each. Leading indicators let you course-correct before lagging indicators deteriorate.

### Input vs. Output

| Type | Definition | Example |
|------|-----------|---------|
| **Input** | Activities you control | Emails sent, features shipped, support response time |
| **Output** | Results from those activities | Conversion rate, retention, revenue |

**Rule:** Pair each output KPI with 1-2 input metrics the team can directly influence.

### Rates vs. Absolutes

Prefer **rates and ratios** over absolute numbers:

- Absolute: "We had 500 signups this week" -- is that good?
- Rate: "Our visitor-to-signup conversion is 4.2%, up from 3.8%" -- clearly improving

Absolutes are useful for capacity planning. Rates are useful for performance assessment. Use both, but KPI targets should be expressed as rates when possible.

---

## Framework Selection Guide

| Outcome Category | Primary Framework | Supporting Framework |
|-----------------|-------------------|---------------------|
| Growth / acquisition | AARRR (Acquisition + Activation stages) | North Star |
| Engagement / stickiness | DAU/MAU + North Star | AARRR (Retention stage) |
| Monetization / revenue | Domain-specific (SaaS/Marketplace/E-com) | North Star |
| Retention / churn | Cohort analysis + AARRR (Retention stage) | Domain-specific |
| Efficiency / unit economics | Domain-specific (LTV:CAC, payback) | North Star |
| Quality / satisfaction | NPS/CSAT + leading indicators | AARRR (Referral stage) |

---

## Metric Hierarchy Pattern

Every metrics package should follow a strict hierarchy that connects tactical metrics to strategic outcomes.

### Structure

```
North Star Metric (1)
  |
  +-- L1 Metrics (2-3) -- direct drivers of the North Star
  |     |
  |     +-- L2 Metrics (3-5) -- actionable inputs the team controls
  |           |
  |           +-- L3 Metrics (optional) -- diagnostic metrics for debugging
```

### Rules

- **North Star**: One metric that captures the core value delivered to customers. Must be measurable weekly.
- **L1**: Direct drivers of the North Star. If you improve an L1 metric, the North Star should predictably improve.
- **L2**: Operational levers. These are what teams own and optimize daily/weekly.
- **L3**: Diagnostic only. Used to debug when L2 metrics move unexpectedly. Not tracked in dashboards.

### Examples

**SaaS Product:**
```
North Star: Weekly Active Users performing core action
  +-- L1: Activation rate (new users reaching "aha" moment)
  |     +-- L2: Onboarding completion rate
  |     +-- L2: Time to first value
  +-- L1: Retention rate (D30)
  |     +-- L2: Feature adoption depth
  |     +-- L2: Session frequency
  +-- L1: Expansion rate
        +-- L2: Upgrade conversion rate
        +-- L2: Feature discovery rate
```

**Marketplace:**
```
North Star: Transactions completed per week
  +-- L1: Liquidity (% listings that transact)
  |     +-- L2: Supply quality score
  |     +-- L2: Search-to-transaction rate
  +-- L1: Repeat transaction rate
  |     +-- L2: Buyer satisfaction (CSAT)
  |     +-- L2: Seller response time
  +-- L1: New user activation
        +-- L2: Time to first transaction (both sides)
        +-- L2: Onboarding completion rate
```

---

## Counter-Metrics and Goodhart's Law

> "When a measure becomes a target, it ceases to be a good measure." -- Charles Goodhart

Every KPI creates an incentive. Without counter-metrics, teams optimize the metric at the expense of the underlying goal.

### Common Gaming Patterns

| KPI | How It Gets Gamed | Counter-Metric |
|-----|-------------------|---------------|
| Support ticket resolution time | Closing tickets without solving | CSAT per ticket |
| Feature adoption rate | Forcing users through features | Task completion rate, voluntary return rate |
| Signup conversion rate | Lowering quality bar, dark patterns | Day-7 retention of converted users |
| Revenue growth | Unsustainable discounting | Gross margin, discount rate, NRR |
| NPS | Selective surveying (only happy users) | Response rate, survey coverage |
| Code deployment frequency | Smaller, riskier deploys | Rollback rate, incident count |
| DAU | Notification spam | Session duration, voluntary opens |

### How to Choose Counter-Metrics

1. Ask: "If the team optimized only this KPI, what bad behavior could emerge?"
2. The counter-metric should detect that bad behavior
3. Counter-metrics do not need targets -- they need alert thresholds
4. Review counter-metrics quarterly; gaming patterns evolve

---

## Leading/Lagging Indicator Pairing

### Why Pair

Lagging indicators confirm what happened. Leading indicators predict what will happen. Pairing them gives the team both accountability (lagging) and agency (leading).

### Pairing Patterns

| Lagging Indicator | Leading Pair(s) | Lead Time |
|-------------------|----------------|-----------|
| Revenue churn | NPS trend, support ticket volume, feature usage decline | 30-60 days |
| LTV | Feature adoption depth, engagement frequency, expansion triggers | 60-90 days |
| Conversion rate | Trial activation rate, time-to-value, demo completion rate | 7-30 days |
| Revenue growth | Pipeline volume, qualified lead count, activation rate | 30-90 days |
| Customer satisfaction | Response time trend, first-contact resolution rate | 7-14 days |

### Rules

- Every lagging KPI in the package must have at least one leading pair
- Leading indicators should be actionable within 1-2 weeks
- Alert on leading indicator movements before lagging indicators confirm the trend
- If a leading indicator moves but the lagging indicator does not follow within the expected lead time, re-evaluate the relationship

---

## Metric Decomposition Trees

Decomposition trees break a high-level metric into its mathematical components, revealing which levers are available and where optimization effort should focus.

### How to Build

1. Start with the target metric
2. Express it as a formula (multiplication, addition, or ratio)
3. Break each component into its own formula
4. Stop when you reach a metric the team can directly influence

### Example: Revenue Decomposition

```
Revenue = Users x Conversion Rate x ARPU
  |
  +-- Users = Organic Traffic + Paid Traffic + Referral Traffic
  |     +-- Organic = SEO Impressions x CTR
  |     +-- Paid = Ad Spend / CPC
  |     +-- Referral = Active Users x Referral Rate x Acceptance Rate
  |
  +-- Conversion Rate = Activation Rate x Trial-to-Paid Rate
  |     +-- Activation = Signups x Onboarding Completion x Aha-Moment Rate
  |     +-- Trial-to-Paid = Qualified Trials x Close Rate
  |
  +-- ARPU = Base Price x (1 + Upsell Rate) x (1 - Discount Rate)
        +-- Base Price = Plan Mix x Plan Prices
        +-- Upsell Rate = Expansion Triggers x Upgrade Conversion
```

### Using Decomposition Trees

- **Identify leverage**: Which component has the most room for improvement?
- **Spot bottlenecks**: Which component limits the others?
- **Assign ownership**: Each leaf node should have a clear team or person responsible
- **Prioritize**: Improving a component early in the tree (close to the top) has multiplicative effects

---

## Anti-Patterns

1. **Vanity metrics** -- Total users, total page views, total downloads. They only go up and tell you nothing about health.
2. **Too many KPIs** -- More than 5 KPIs means no one remembers them. Prioritize ruthlessly.
3. **All lagging indicators** -- By the time you see the problem, it is too late to fix cheaply.
4. **Unmeasurable targets** -- "Improve user satisfaction" without a number is a wish, not a KPI.
5. **Misaligned incentives** -- A metric that rewards one team at the expense of another (e.g., support ticket closure speed without satisfaction).
6. **Ignoring segmentation** -- Aggregate metrics hide segment-level problems. Always ask "for whom?" and "in which cohort?"
7. **No counter-metrics** -- Every KPI without a counter-metric will eventually be gamed (Goodhart's Law).
8. **Orphan metrics** -- KPIs that do not connect to the North Star through the hierarchy are distractions.
9. **All output, no input** -- If the team cannot identify which input lever drives an output KPI, the KPI is not actionable.
10. **Static targets** -- Targets set once and never recalibrated become either too easy (sandbagging) or impossible (demotivating).
