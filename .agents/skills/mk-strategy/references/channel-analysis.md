# Channel Analysis Framework

## Evaluation Criteria

Score every candidate channel 1-5 on each dimension:

| Criterion | What it measures |
|-----------|-----------------|
| **ICP Reach** | How concentrated is the ICP on this channel? |
| **Cost Efficiency** | Expected CAC relative to LTV |
| **Time to Result** | Days/weeks until first meaningful signal |
| **Scalability** | Can spend/effort increase without diminishing returns? |
| **Defensibility** | Does early investment compound into a moat? |
| **Measurability** | Can you attribute revenue to this channel? |

### Scoring Guide

- **5** — Best-in-class for this business model
- **4** — Strong fit, minor limitations
- **3** — Viable, needs testing
- **2** — Marginal, only with excess budget
- **1** — Poor fit, skip unless evidence suggests otherwise

---

## Channel Catalog

### Organic Channels

#### 1. SEO / Organic Search

- **Best for:** B2B SaaS, info products, marketplaces
- **Time to result:** 3-6 months
- **ICP signal:** Buyer searches for solutions actively
- **Key metric:** Organic traffic -> signups, keyword rankings
- **Moat:** Compounding — content ranks longer over time

#### 2. Content Marketing (Blog, Guides, Reports)

- **Best for:** B2B, developer tools, thought-leadership plays
- **Time to result:** 2-4 months for traction
- **ICP signal:** Buyer consumes long-form content before purchasing
- **Key metric:** Engaged readers -> email signups -> pipeline
- **Moat:** Authority and backlink profile

#### 3. Social Media (Organic)

- **Best for:** B2C, community-driven B2B, creator economy
- **Time to result:** 1-3 months
- **ICP signal:** Buyer follows industry accounts, engages in discussions
- **Key metric:** Engagement rate, follower-to-lead ratio
- **Platforms:** LinkedIn (B2B), Twitter/X (tech, finance), Instagram (DTC), TikTok (consumer)

#### 4. Community Building

- **Best for:** Developer tools, niche B2B, hobbyist products
- **Time to result:** 3-6 months
- **ICP signal:** Buyer values peer recommendations and shared learning
- **Key metric:** Active members, question-to-answer ratio, referral rate
- **Moat:** Network effects — community value grows with size

#### 5. Email / Newsletter

- **Best for:** Any model with a nurture cycle
- **Time to result:** 1-2 months (list building is the bottleneck)
- **ICP signal:** Buyer subscribes to industry newsletters
- **Key metric:** Open rate, click rate, list-to-customer conversion
- **Moat:** Owned audience — no algorithm dependency

#### 6. Referral / Word of Mouth

- **Best for:** Products with high NPS, network effects
- **Time to result:** Ongoing, amplifies other channels
- **ICP signal:** Buyer trusts peer recommendations over ads
- **Key metric:** Referral rate, viral coefficient (k-factor)
- **Moat:** Trust-based — hard for competitors to replicate

#### 7. Product-Led Growth (PLG)

- **Best for:** SaaS with self-serve onboarding, freemium models
- **Time to result:** 2-4 months
- **ICP signal:** Buyer prefers try-before-buy
- **Key metric:** Free-to-paid conversion, activation rate, time-to-value
- **Moat:** Usage data and switching costs

### Paid Channels

#### 8. Paid Search (Google Ads, Bing)

- **Best for:** High-intent B2B, local services, e-commerce
- **Time to result:** Days to weeks
- **ICP signal:** Buyer searches with commercial intent keywords
- **Key metric:** CPC, conversion rate, ROAS
- **Risk:** Cost escalation in competitive verticals

#### 9. Paid Social (LinkedIn, Meta, Twitter/X)

- **Best for:** B2B (LinkedIn), B2C (Meta), tech audience (X)
- **Time to result:** 1-4 weeks
- **ICP signal:** Buyer's demographic/firmographic data is targetable
- **Key metric:** CPL, CTR, lead-to-opportunity rate
- **Risk:** Creative fatigue, rising CPMs

#### 10. Sponsorships & Partnerships

- **Best for:** Niche B2B, podcasts, newsletters, events
- **Time to result:** 2-6 weeks
- **ICP signal:** Buyer trusts specific creators or publications
- **Key metric:** CPL from sponsored placement, brand lift
- **Risk:** Hard to scale, dependent on partner audience

#### 11. Influencer / Creator Marketing

- **Best for:** B2C, DTC, developer tools
- **Time to result:** 1-4 weeks per campaign
- **ICP signal:** Buyer follows niche creators
- **Key metric:** Engagement, attributed signups, cost per acquisition
- **Risk:** Authenticity — forced endorsements backfire

#### 12. Display / Programmatic Ads

- **Best for:** Retargeting, brand awareness at scale
- **Time to result:** Days
- **ICP signal:** Buyer visits industry sites that serve display inventory
- **Key metric:** View-through conversions, frequency, CPM
- **Risk:** Low intent, banner blindness — best as retargeting layer

### Emerging Channels

#### 13. AI Search Optimization

- **Best for:** B2B SaaS, developer tools, knowledge-intensive products
- **Time to result:** 1-3 months
- **ICP signal:** Buyer uses AI assistants (ChatGPT, Perplexity, Claude) for research
- **Key metric:** Brand mentions in AI responses, referral traffic from AI platforms
- **Moat:** Early authority-building in AI training and retrieval data

#### 14. Conversational Commerce

- **Best for:** E-commerce, local services, high-touch B2C
- **Time to result:** 1-2 months
- **ICP signal:** Buyer prefers messaging over forms (WhatsApp, Messenger)
- **Key metric:** Conversation-to-conversion rate, response time
- **Risk:** Requires real-time response infrastructure

---

## Channel Attribution Modeling

### Attribution Models

| Model | How It Works | Best For | Limitation |
|-------|-------------|----------|------------|
| **First-touch** | 100% credit to the channel that drove initial awareness | Understanding top-of-funnel effectiveness | Ignores conversion-driving channels |
| **Last-touch** | 100% credit to the last touchpoint before conversion | Simple measurement, short sales cycles | Ignores awareness and nurture |
| **Linear** | Equal credit across all touchpoints | Fair distribution, early-stage measurement | Oversimplifies varying contributions |
| **Time-decay** | More credit to touchpoints closer to conversion | Long B2B sales cycles | Needs multi-touch tracking |
| **Position-based (U-shaped)** | 40% first touch, 40% last touch, 20% distributed to middle | Balanced view of acquisition and conversion | Arbitrary weighting |
| **Data-driven** | ML model assigns credit based on actual conversion patterns | Mature marketing orgs with high data volume | Needs 300+ monthly conversions |

### Attribution Implementation Checklist

- [ ] UTM parameters standardized across all channels and campaigns
- [ ] Cross-device tracking configured (if applicable)
- [ ] Conversion events defined and instrumented in analytics
- [ ] CRM integration captures first-touch and last-touch sources
- [ ] Attribution window defined (7-day, 30-day, 90-day)
- [ ] Regular attribution model review cadence set (quarterly)

---

## B2B vs B2C Channel Selection

| Factor | B2B Preference | B2C Preference |
|--------|---------------|----------------|
| **Decision cycle** | Long (weeks-months) -> nurture channels | Short (minutes-days) -> direct response |
| **Buyer count** | Multiple stakeholders -> content + sales enablement | Individual -> emotional triggers |
| **ACV** | High -> can afford higher CAC channels | Low -> must optimize for volume |
| **Top channels** | SEO, LinkedIn, content, partnerships, events | Social, paid social, influencer, PLG |
| **Content tone** | Educational, ROI-driven | Aspirational, entertaining |

## Channel Mix Recommendation Template

After scoring, recommend:

1. **Primary channel** (highest composite score) — allocate 40-50% of effort
2. **Secondary channels** (2 channels, scores 3.5+) — allocate 20-25% each
3. **Experimental channel** (1 channel, untested hypothesis) — allocate 5-10%

Include a "channels we are NOT pursuing and why" section to show strategic discipline.

## Channel Saturation Assessment

For each recommended channel, assess saturation:

| Signal | How to Detect | Impact |
|--------|--------------|--------|
| **Rising costs** | YoY CPC/CPM trend data from platform benchmarks | Higher CAC, lower ROI |
| **Declining organic reach** | Platform-reported algorithm changes, reach rate trends | More effort for same result |
| **Competitor density** | Count direct competitors active on the channel | Harder to differentiate |
| **Content volume** | Search volume vs. content competing for same keywords | Diminishing marginal returns |
| **Audience fatigue** | Industry-wide engagement rate declines | Lower response rates |

When saturation is detected, recommend:

- Niche down within the channel (target sub-segments competitors ignore)
- Invest in differentiated creative/content formats
- Shift budget to less saturated alternatives
- Build owned audience (email, community) to reduce channel dependency
