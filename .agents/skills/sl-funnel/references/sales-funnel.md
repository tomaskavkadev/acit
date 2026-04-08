# Sales Funnel Reference

## AIDA Framework

The core funnel follows Awareness-Interest-Decision-Action, extended with Retention for recurring revenue models.

### Stage Definitions

| Stage | Goal | Prospect Mindset | Key Question |
|-------|------|-------------------|--------------|
| **Awareness** | Capture attention | "I have a problem" | How do prospects discover us? |
| **Interest** | Build engagement | "This might solve my problem" | What makes them want to learn more? |
| **Decision** | Drive evaluation | "Should I choose this solution?" | What proof do they need? |
| **Action** | Close the deal | "I'm ready to buy" | What removes the last friction? |
| **Retention** | Sustain value | "Was this worth it?" | What keeps them coming back? |

### Stage Metrics

| Stage | Primary Metric | Secondary Metrics |
|-------|---------------|-------------------|
| Awareness | Reach / Impressions | CPM, brand recall, traffic volume |
| Interest | Engagement rate | Time on site, content downloads, email opens |
| Decision | Marketing Qualified Leads (MQLs) | Demo requests, trial signups, proposal requests |
| Action | Conversion rate | Close rate, average deal size, sales cycle length |
| Retention | Churn rate / NRR | NPS, expansion revenue, referral rate |

## B2B vs B2C Variations

### B2B Funnel Characteristics

- **Longer sales cycle** — weeks to months, sometimes quarters
- **Multiple decision-makers** — champion, economic buyer, technical evaluator, legal
- **Higher deal values** — justifies dedicated sales resources
- **Relationship-driven** — trust and credibility matter more than impulse
- **Common stages**: Lead > MQL > SQL > Opportunity > Proposal > Negotiation > Closed

### B2C Funnel Characteristics

- **Shorter sales cycle** — minutes to days
- **Single decision-maker** — individual or household
- **Lower deal values** — volume compensates for price
- **Emotion-driven** — urgency, social proof, and convenience matter
- **Common stages**: Visitor > Lead > Prospect > Customer > Advocate

### Hybrid Models

Some businesses (e.g., SaaS with self-serve and enterprise tiers) need both. Design parallel funnels with a shared awareness stage and divergence at the interest/decision boundary.

## PQL (Product Qualified Lead) Scoring

### Behavioral Signals

PQLs are leads who have demonstrated buying intent through product usage, not just marketing engagement. Use PQL scoring for product-led growth funnels.

| Signal | Score | Rationale |
|--------|-------|-----------|
| Activated core feature (completed setup) | +20 | Demonstrated commitment to product |
| Used advanced/premium feature | +15 | Exploring value beyond basics |
| Created integration or API connection | +15 | Deep product investment |
| Invited team member | +25 | Collaboration = expansion potential |
| Hit usage limit (storage, API calls, seats) | +30 | Natural upgrade trigger |
| Attempted to access gated premium feature | +20 | Explicit interest in paid tier |
| Daily active usage for 3+ consecutive days | +10 | Habit forming |
| Returned after 7+ day dormancy | +5 | Re-engagement signal |
| Exported data | -10 | Potential churn signal |

### Engagement Thresholds

| PQL Score | Classification | Recommended Action |
|-----------|---------------|-------------------|
| 0-30 | Exploring | Continue product-led nurture, in-app guidance |
| 31-60 | Engaged | Trigger contextual upgrade prompts, feature education |
| 61-80 | Product Qualified | Sales-assist outreach (CSM or SDR), personalized offer |
| 81-100 | High-intent PQL | Priority outreach within 24 hours, concierge onboarding offer |
| 100+ | Urgent PQL | Immediate outreach, executive sponsor engagement if enterprise |

### Feature Usage Scoring Matrix

| Feature Category | Free Tier | Paid Trigger | Score Weight |
|-----------------|-----------|--------------|-------------|
| Core workflow | Available | N/A (table stakes) | Low (+5 per use) |
| Collaboration | Limited (1-2 users) | Team invite attempt | High (+25) |
| Reporting/analytics | Basic | Advanced report attempt | Medium (+15) |
| Integrations | 1-2 native | API access or 3rd party | High (+20) |
| Storage/volume | Capped | Limit approach (80%+) | Very High (+30) |
| Support | Community only | Priority support request | Medium (+10) |

## Trial-to-Paid Conversion Patterns

### Pattern Comparison

| Pattern | Mechanics | Conversion Rate | Best For |
|---------|----------|----------------|----------|
| **Time-limited trial** | Full access for 7-30 days, then paywall | 15-25% | Products with quick time-to-value (< 7 days to "aha") |
| **Feature-limited (freemium)** | Core free forever, premium features gated | 2-5% | Products where free tier drives viral growth or data network effects |
| **Usage-limited** | Free up to N units, then pay per use or upgrade | 5-15% | Infrastructure, APIs, platforms with variable consumption |
| **Reverse trial** | Start with premium, auto-downgrade after trial | 40-60% | Products where premium experience is clearly superior |

### Trial Length Optimization

| Trial Length | Pros | Cons | Best For |
|-------------|------|------|----------|
| 7 days | Creates urgency, faster feedback loop | May not be enough time for complex products | Simple tools, individual users |
| 14 days | Balance of urgency and exploration | Most common, moderate conversion | Most SaaS products |
| 30 days | Allows deep evaluation, enterprise procurement | Low urgency, higher free-rider rate | Complex B2B, multi-stakeholder evaluation |
| No time limit (freemium) | Maximum adoption, viral potential | Very low conversion, requires clear upgrade path | Products with network effects, marketplace dynamics |

## Self-Serve vs Sales-Assisted Decision Framework

| Factor | Self-Serve | Sales-Assisted | Hybrid |
|--------|-----------|----------------|--------|
| **Annual deal size** | < $5K ACV | > $25K ACV | $5K-$25K ACV |
| **Product complexity** | Low — intuitive onboarding | High — requires customization | Medium — guided setup |
| **Customer segment** | SMB, individual users | Enterprise, mid-market | Mixed segments |
| **Sales cycle** | Minutes to days | Weeks to months | Days to weeks |
| **CAC tolerance** | Low (< $500) | High ($5K-$50K+) | Medium ($500-$5K) |
| **Touchpoints** | Automated (email, in-app) | Human (calls, demos, proposals) | Automated + human at key moments |
| **Funnel design** | Product-led with PQL triggers | Relationship-led with MQL/SQL stages | Product entry → sales handoff at threshold |

### Handoff Triggers (Hybrid Model)

When running a hybrid model, define clear triggers for when a self-serve user gets routed to sales:

- PQL score exceeds threshold (e.g., 80+)
- User requests a demo or "talk to sales"
- Team size exceeds self-serve limit (e.g., 10+ seats)
- Usage approaches enterprise tier threshold
- User matches enterprise ICP firmographics

## Expansion Revenue Patterns

### Upsell Triggers and Execution

| Trigger | Detection Method | Outreach Approach |
|---------|-----------------|-------------------|
| Hit plan limits | In-app usage tracking | In-app prompt + email notification + CSM outreach (enterprise) |
| Exploring premium features | Feature flag tracking | Contextual in-app CTA, not interruptive |
| Growing team | Seat count or invite activity | Proactive CSM: "I see your team is growing — let's make sure you're on the right plan" |
| Heavy usage of specific module | Module analytics | Feature-specific upgrade path, not generic "upgrade" |

### Cross-Sell Signals

| Signal | Indicates | Action |
|--------|----------|--------|
| Using product A at scale, mentioning pain B | Adjacent need | CSM introduces product B with bundled pricing |
| Requests integration with category Y tool | Workflow gap | Offer internal solution if available, or partner integration |
| Multiple teams using same product | Organizational adoption | Platform or enterprise license discussion |

### Usage-Based Pricing Expansion

| Metric Tracked | Expansion Mechanism | Customer Communication |
|---------------|--------------------|-----------------------|
| API calls | Auto-billing above committed tier | Proactive notification at 80% usage + CSM check-in |
| Storage | Tier upgrade or overage charges | Dashboard alerts + right-sizing recommendations |
| Seats/users | Per-seat billing | Self-serve add or CSM-assisted for volume discount |
| Transactions processed | Revenue-based pricing | Monthly reports showing value delivered vs. cost |

## Funnel Metrics with Benchmarks

### Stage-to-Stage Conversion Benchmarks

| Transition | B2B SaaS | B2C E-commerce | B2B Services |
|------------|----------|----------------|--------------|
| Visitor to Lead | 2-5% | 1-3% | 3-7% |
| Lead to MQL | 15-25% | 20-35% | 10-20% |
| MQL to SQL | 30-45% | N/A | 25-40% |
| SQL to Opportunity | 50-65% | N/A | 40-55% |
| Opportunity to Close | 20-35% | 2-5% (cart to purchase) | 25-40% |
| Overall funnel | 0.5-2% | 1-4% | 0.3-1.5% |

### Product-Led Growth Benchmarks

| Metric | Healthy Range | Red Flag |
|--------|-------------|----------|
| Free-to-paid conversion | 2-5% (freemium), 15-25% (trial) | < 1% (freemium), < 10% (trial) |
| Time to first value | < 5 minutes (simple), < 1 day (complex) | > 3 days without activation |
| Activation rate | 30-60% | < 20% |
| Net Revenue Retention | 110-130% | < 100% |
| Logo churn (monthly) | 2-5% (SMB), < 1% (enterprise) | > 7% (SMB), > 2% (enterprise) |
| Expansion revenue % of new ARR | 30-50% | < 15% |

### Red Flags

- Any stage-to-stage rate below 10% (B2B) or 1% (B2C) signals a leak
- Time-in-stage exceeding 2x the average indicates stalled deals
- Stage regression (moving backward) above 5% suggests poor qualification

## Touchpoint Design

### Channel-Stage Matrix

| Channel | Awareness | Interest | Decision | Action | Retention |
|---------|-----------|----------|----------|--------|-----------|
| Content marketing | Blog, SEO | Guides, webinars | Case studies | — | Knowledge base |
| Paid advertising | Display, social ads | Retargeting | Competitor comparison | Promo offers | Win-back campaigns |
| Email | Newsletter signup | Drip sequences | Personalized demos | Cart abandonment | Onboarding, check-ins |
| Social media | Organic posts | Community engagement | Testimonials | Limited-time offers | User spotlights |
| Sales outreach | — | Cold outreach (B2B) | Discovery calls | Proposals, negotiation | QBRs, renewals |
| Events | Conferences, meetups | Workshops | Private demos | Signing events | User groups |

### Touchpoint Design Principles

1. **Match content depth to stage** — top-of-funnel is broad; bottom-of-funnel is specific
2. **Multi-channel reinforcement** — prospects should encounter consistent messaging across channels
3. **Progressive disclosure** — reveal more detail as commitment increases
4. **Personalization gradient** — move from segment-based to individual-based messaging down-funnel
5. **Friction reduction** — each stage transition should require less effort than the value it promises

## Conversion Benchmarks

### Industry Averages (approximate)

| Transition | B2B SaaS | B2C E-commerce | B2B Services |
|------------|----------|----------------|--------------|
| Visitor to Lead | 2-5% | 1-3% | 3-7% |
| Lead to MQL | 15-25% | 20-35% | 10-20% |
| MQL to SQL | 30-45% | N/A | 25-40% |
| SQL to Opportunity | 50-65% | N/A | 40-55% |
| Opportunity to Close | 20-35% | 2-5% (cart to purchase) | 25-40% |
| Overall funnel | 0.5-2% | 1-4% | 0.3-1.5% |

### Red Flags

- Any stage-to-stage rate below 10% (B2B) or 1% (B2C) signals a leak
- Time-in-stage exceeding 2x the average indicates stalled deals
- Stage regression (moving backward) above 5% suggests poor qualification
