# Pricing Strategy Reference

## Pricing Models

### 1. Freemium

**How it works:** Core product is free; premium features require payment.

| Aspect | Detail |
|--------|--------|
| Best for | High-volume products with low marginal cost (SaaS, apps, platforms) |
| Conversion target | 2-5% free-to-paid is healthy; <1% signals a value gap |
| Key risk | Free tier too generous — no incentive to upgrade |
| Funnel impact | Compresses awareness-to-action; monetization happens post-activation |

**Decision criteria:** Use freemium when acquisition cost per user is low, the product improves with network effects, and the free tier creates habit formation.

### 2. Tiered Pricing

**How it works:** Multiple packages at fixed price points with escalating features.

| Aspect | Detail |
|--------|--------|
| Best for | Products serving multiple segments (startup, growth, enterprise) |
| Typical tiers | 3-4 tiers; odd numbers anchor toward the middle tier |
| Key risk | Feature overlap between tiers causes confusion |
| Funnel impact | Enables self-selection; prospects qualify themselves by tier choice |

**Decision criteria:** Use tiered pricing when customer segments have clearly different needs and willingness to pay, and features can be cleanly separated.

### 3. Usage-Based Pricing

**How it works:** Price scales with consumption (API calls, storage, seats, transactions).

| Aspect | Detail |
|--------|--------|
| Best for | Infrastructure, APIs, platforms with variable consumption |
| Conversion target | Low barrier to start; revenue grows with adoption |
| Key risk | Revenue unpredictability; customers may throttle usage |
| Funnel impact | Reduces decision-stage friction; "pay for what you use" is easy to justify |

**Decision criteria:** Use usage-based pricing when value delivered correlates directly with usage volume and customers have highly variable consumption patterns.

### 4. Enterprise / Custom Pricing

**How it works:** Negotiated contracts with custom terms, SLAs, and pricing.

| Aspect | Detail |
|--------|--------|
| Best for | High-value B2B with complex requirements and long sales cycles |
| Deal size | Typically $50K+ annually |
| Key risk | Long sales cycles, high cost of sales, procurement friction |
| Funnel impact | Requires dedicated sales funnel stages (discovery, POC, security review, legal) |

**Decision criteria:** Use enterprise pricing when deal values justify dedicated sales effort, customers require customization, and procurement processes are formal.

### 5. One-Time Purchase

**How it works:** Single payment for perpetual access.

| Aspect | Detail |
|--------|--------|
| Best for | Digital products, courses, templates, lifetime deals |
| Conversion target | Higher price tolerance since no recurring commitment |
| Key risk | No recurring revenue; must constantly acquire new customers |
| Funnel impact | Urgency and scarcity are critical at the decision/action stages |

**Decision criteria:** Use one-time pricing when the product is a discrete deliverable, the market resists subscriptions, or you want to maximize short-term cash flow.

### 6. Hybrid Models

Combine models for different segments or stages:
- **Freemium + Tiered** — free entry, paid tiers for power users
- **Tiered + Usage** — base tier fee plus metered overages
- **Enterprise + Usage** — committed spend with burst pricing

## Trial-to-Paid Conversion Patterns

### Pattern Details

| Pattern | Mechanics | Typical Conversion | Funnel Design Implications |
|---------|----------|-------------------|---------------------------|
| **Time-limited trial** | Full feature access for 7-30 days, then paywall | 15-25% | Requires fast time-to-value; activation emails are critical; urgency messaging near expiry |
| **Feature-limited (freemium)** | Core features free forever, premium gated | 2-5% | Needs clear "aha moment" tied to premium features; free tier must be genuinely useful |
| **Usage-limited** | Free up to N units (API calls, contacts, storage) | 5-15% | Natural upgrade path as usage grows; billing transparency is essential |
| **Reverse trial** | Start with premium, auto-downgrade after trial ends | 40-60% | Highest conversion but requires excellent downgrade UX; risk of churn if downgrade is jarring |

### Trial Length and Pricing Interaction

| Pricing Model | Recommended Trial | Rationale |
|--------------|-------------------|-----------|
| Low-touch SaaS (< $50/mo) | 7-14 day free trial | Quick time-to-value, urgency drives conversion |
| Mid-market SaaS ($50-500/mo) | 14-day trial or freemium | Balance of exploration and urgency |
| Enterprise SaaS (> $500/mo) | 30-day trial or custom POC | Complex evaluation, multiple stakeholders |
| Usage-based | Free tier with limits | Natural upgrade as usage grows |

## Pricing Psychology

### Anchoring

Present a high-priced option first to make the target option seem reasonable. The "decoy" tier exists to push prospects toward the desired choice.

### Price Framing

- **Per-day framing** — "$2/day" feels smaller than "$60/month"
- **Annual discount** — "Save 20% with annual billing" increases commitment and reduces churn
- **Per-user vs flat** — per-user feels fair but creates expansion resistance at scale

### Charm Pricing

Prices ending in 9 ($49, $99, $199) signal value. Round numbers ($50, $100, $200) signal premium quality. Choose based on brand positioning.

### Value Metrics

The best pricing is tied to a metric the customer already values:
- Seats (collaboration tools)
- Revenue managed (fintech)
- Contacts (CRM, email tools)
- API calls (developer platforms)
- Storage (cloud services)

When the value metric aligns with the pricing metric, price increases feel natural rather than arbitrary.

## Pricing and Funnel Alignment

| Funnel Stage | Pricing Consideration |
|--------------|----------------------|
| Awareness | Lead with value, not price — price anchoring happens later |
| Interest | Show pricing page; transparency builds trust (B2C) or qualify budget (B2B) |
| Decision | Present pricing tiers with clear differentiation; offer comparisons |
| Action | Remove friction — free trials, money-back guarantees, easy checkout |
| Retention | Reward loyalty — grandfathered pricing, volume discounts, annual incentives |

## Common Mistakes

1. **Pricing too low** — undervalues the product and attracts price-sensitive customers who churn
2. **Too many tiers** — decision paralysis; keep it to 3-4 options
3. **No free trial or guarantee** — high-friction decision stage kills conversion
4. **Ignoring willingness-to-pay research** — guessing instead of testing
5. **Flat pricing for variable value** — one-size-fits-all leaves money on the table or prices out segments
