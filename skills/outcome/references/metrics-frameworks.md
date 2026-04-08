# Metrics Frameworks

## Metric Types

### Quantitative Metrics

Numeric values that can be counted, measured, or calculated.

| Type | Description | Example |
|---|---|---|
| **Count** | Raw number of occurrences | 150 active users, 23 bugs |
| **Rate** | Occurrences per time period | 5 deploys/day, 12 support tickets/week |
| **Ratio** | Relationship between two quantities | 3:1 customer-to-support ratio |
| **Percentage** | Proportion of a whole | 85% test coverage, 4% churn rate |
| **Duration** | Time to complete something | 3.2s page load, 48h ticket resolution |
| **Currency** | Financial value | $50K MRR, $12 CAC |

### Qualitative Metrics (Scored)

| Type | Description | Example |
|---|---|---|
| **NPS** | Net Promoter Score (-100 to 100) | NPS 42 |
| **Satisfaction score** | Likert scale average | 4.2/5 CSAT |
| **Effort score** | How hard was this task? | CES 2.1/7 |

---

## Leading vs Lagging Indicators

### Lagging Indicators

What happened. Measure the outcome after the fact.

- Revenue, churn rate, customer lifetime value
- Confirm whether the outcome was achieved
- Cannot be influenced directly — they are results
- Measured less frequently (monthly, quarterly)

### Leading Indicators

What predicts. Measure activities or early signals that drive the lagging indicator.

- Feature adoption rate, support ticket volume, code review turnaround
- Can be influenced directly through actions
- Provide early warning if the outcome is off-track
- Measured more frequently (daily, weekly)

### Pairing Leading and Lagging

Every outcome should define both:

| Lagging (Outcome) | Leading (Predictive) |
|---|---|
| Revenue growth | Pipeline velocity, trial-to-paid conversion |
| Customer retention | Product usage frequency, support satisfaction |
| Developer productivity | PR merge time, build success rate |
| User adoption | Activation rate, feature discovery rate |
| System reliability | Deployment frequency, change failure rate |

**Rule:** If your leading indicators are moving in the right direction but your lagging indicator is not, your model of causation is wrong. Revisit.

---

## North Star Metric

The single metric that best captures the core value your product delivers to customers.

A good North Star reflects customer value (not revenue), is understandable by every team member, and is actionable.

### Examples by Business Type

| Business Type | North Star Metric |
|---|---|
| SaaS | Weekly active users performing core action |
| Marketplace | Transactions completed per week |
| E-commerce | Purchase frequency per customer per quarter |
| Media | Total engaged reading/viewing time per day |
| Developer tools | Deployments per developer per week |
| Community platform | Weekly active contributors |

### Decomposition

Break the North Star into input metrics that teams can directly influence:

```
North Star: Weekly active users completing a workflow
  ├── New user activation rate
  ├── Feature adoption breadth
  ├── Session frequency
  └── Error-free completion rate
```

---

## Domain-Specific Metric Examples

### Software Development

| Metric | What It Measures | Good Target |
|---|---|---|
| Deployment frequency | How often code ships | Multiple times per day |
| Lead time for changes | Code commit to production | Less than 1 day |
| Change failure rate | % of deployments causing failure | Less than 5% |
| MTTR | Time to restore service | Less than 1 hour |
| Test coverage | Code exercised by tests | 80%+ for critical paths |
| PR review cycle time | Time from PR open to merge | Less than 24 hours |

### Marketing & Sales

| Metric | What It Measures | Typical Target |
|---|---|---|
| CAC | Cost to acquire a customer | Varies by industry |
| Win rate | % of opportunities closed | 20-30% B2B |
| Sales cycle length | Days from opportunity to close | Industry dependent |
| Pipeline coverage | Pipeline value vs quota | 3-4x coverage |
| Organic traffic growth | Non-paid website visitors | 10-20% MoM for growth stage |

### Customer Success & Operations

| Metric | What It Measures | Good Target |
|---|---|---|
| Churn rate | % of customers lost per period | Less than 5% annually |
| NPS | Customer loyalty score | 50+ is excellent |
| Time to value | Duration to first meaningful use | Days not weeks |
| System uptime | Availability percentage | 99.9%+ |
| Feature adoption | % using key features | 60%+ for core features |

---

## Choosing the Right Metric

### Selection Criteria

1. **Measurable now** — data source exists or can be created quickly
2. **Sensitive** — changes detectably when the outcome is progressing
3. **Not gameable** — difficult to improve the metric without improving the outcome
4. **Timely** — updates frequently enough to course-correct
5. **Comparable** — can be benchmarked against past performance or industry standards

### Counter-Metrics

Always pair a primary metric with a counter-metric to prevent gaming:

| Primary Metric | Risk Without Counter | Counter-Metric |
|---|---|---|
| Deployment frequency | Ship broken code faster | Change failure rate |
| Response time | Sacrifice thoroughness | Resolution quality score |
| Code velocity | Accumulate tech debt | Defect rate, review quality |
| Lead generation | Low-quality leads | Lead-to-customer conversion |
| Cost reduction | Degrade service quality | Customer satisfaction |
