# Growth Loops

## Why Loops, Not Funnels

Funnels are linear: top -> middle -> bottom -> done. Loops are circular: each output feeds back into the input. A well-designed loop compounds over time, reducing marginal cost of acquisition.

```
Trigger -> Action -> Output -> Re-Trigger
   ^                              |
   +------------------------------+
```

---

## Growth Loops Taxonomy

Growth loops fall into four macro categories. Each category has distinct economics and suits different business models.

| Category | Mechanism | Capital Intensity | Time to Compound |
|----------|-----------|-------------------|-----------------|
| **Content loops** | Content attracts users, users generate content | Low | 3-6 months |
| **Viral loops** | Users invite users through product usage | Low | 1-3 months |
| **Paid loops** | Revenue funds acquisition at positive ROI | High | Weeks |
| **Sales loops** | Customer success generates references and case studies | Medium | 3-6 months |

---

## Loop Archetypes

### 1. Viral Loop

**How it works:** Existing users invite new users as a natural part of using the product.

```
User signs up
  -> Uses product (creates shareable output)
  -> Shares with colleagues/friends
  -> Recipients see value, sign up
  -> Cycle repeats
```

**Best for:** Collaboration tools, social platforms, document sharing, communication apps.

**Examples:**
- Dropbox: shared folder invites non-users
- Figma: design file links pull in reviewers
- Calendly: meeting links expose new contacts to the product

**Key Metrics:**

| Metric | Definition | Healthy Range |
|--------|-----------|---------------|
| Viral coefficient (k) | Invites sent x conversion rate | k > 0.5 is good; k > 1.0 is viral |
| Cycle time | Days from signup to first invite sent | Shorter = faster compounding |
| Invite conversion | % of invitees who activate | > 20% is strong |

**Design Checklist:**
- [ ] Sharing is embedded in core workflow (not bolted on)
- [ ] Shared artifact has standalone value to recipient
- [ ] Recipient gets clear CTA to sign up
- [ ] Minimal friction from invite to activation

---

### 2. Content Loop

**How it works:** Content attracts visitors, some convert, customers generate data/stories that become new content.

```
Publish content
  -> Ranks in search / shared socially
  -> Attracts visitors
  -> Some convert to users
  -> Users generate data, reviews, case studies
  -> New content created from user data
  -> Cycle repeats
```

**Best for:** Marketplaces, review platforms, SaaS with usage data, community-driven products.

**Examples:**
- HubSpot: blog content -> leads -> customers -> customer data fuels new reports
- G2: vendor reviews attract buyers, buyers leave reviews
- Notion: template gallery created by users attracts new users

**Key Metrics:**

| Metric | Definition | Healthy Range |
|--------|-----------|---------------|
| Organic traffic growth | MoM increase in search-driven visits | > 5% MoM |
| Content-to-signup rate | Visitors who read content -> sign up | > 2% |
| User-generated content rate | % of users who create public content | > 5% of active users |
| SEO compounding rate | New pages indexed per month | Growing, not flat |

**Design Checklist:**
- [ ] Clear path from content consumption to signup
- [ ] Users naturally produce content as byproduct of usage
- [ ] UGC is indexable and discoverable
- [ ] Editorial flywheel: user data -> insights -> new authoritative content

---

### 3. Paid Loop

**How it works:** Revenue from acquired customers funds acquisition of new customers at positive ROI.

```
Spend on ads
  -> Acquire customers
  -> Customers generate revenue
  -> Portion of revenue reinvested in ads
  -> Acquire more customers
  -> Cycle repeats
```

**Best for:** E-commerce, subscription products with predictable LTV, products with fast payback.

**Examples:**
- DTC brands: Meta ads -> purchase -> repeat purchase funds more ads
- SaaS: Google Ads -> trial -> paid plan -> reinvest margin
- Mobile apps: App Store ads -> in-app purchases -> fund more installs

**Key Metrics:**

| Metric | Definition | Healthy Range |
|--------|-----------|---------------|
| CAC payback period | Months to recover acquisition cost | < 6 months (SaaS), < 1 month (e-comm) |
| LTV:CAC ratio | Lifetime value / acquisition cost | > 3:1 |
| ROAS | Revenue / ad spend | > 3x for profitability |
| Reinvestment rate | % of revenue recycled into acquisition | 20-40% at scale |

**Design Checklist:**
- [ ] LTV is measurable and predictable
- [ ] CAC payback is fast enough to fund reinvestment
- [ ] Attribution is reliable (can tie revenue to ad spend)
- [ ] Creative testing cadence prevents fatigue

---

### 4. Sales-Assisted Loop

**How it works:** Sales closes deals, successful customers produce references and case studies that attract new prospects.

```
Prospect enters pipeline
  -> Sales closes deal
  -> Customer achieves success
  -> Customer becomes reference / case study
  -> Case study attracts new prospects
  -> Cycle repeats
```

**Best for:** Enterprise B2B, high-ACV products, complex sales cycles.

**Examples:**
- Salesforce: customer success stories drive enterprise FOMO
- Snowflake: data-sharing customers bring their partners onto the platform
- Consulting firms: published case studies generate inbound leads

**Key Metrics:**

| Metric | Definition | Healthy Range |
|--------|-----------|---------------|
| Reference rate | % of customers willing to be a reference | > 30% |
| Case study pipeline | New case studies published per quarter | 2-4 per quarter |
| Inbound from references | Leads attributed to references/case studies | Growing quarter over quarter |
| Deal cycle with reference | Close rate when prospect talks to reference | 2-3x higher than without |

**Design Checklist:**
- [ ] Customer success program identifies referenceable accounts early
- [ ] Case study production is systematized (template, interview, publish)
- [ ] References are available at the right stage of the sales cycle
- [ ] Win stories are segmented by industry/use-case for relevance

---

### 5. Platform / Network Loop

**How it works:** Each new participant (buyer, seller, creator) increases value for all other participants.

```
New participant joins
  -> Increases supply or demand
  -> Platform becomes more valuable
  -> Attracts more participants
  -> Cycle repeats
```

**Best for:** Marketplaces, platforms, ecosystems.

**Key Metrics:**

| Metric | Definition | Healthy Range |
|--------|-----------|---------------|
| Liquidity | % of listings that transact | > 15% |
| Cross-side conversion | Buyer -> seller or vice versa | Any non-zero is a strong signal |
| Time to first transaction | Days from signup to first value exchange | Decreasing over time |

---

### 6. Data Loop

**How it works:** More users generate more data, which improves the product, which attracts more users.

```
Users interact with product
  -> Product collects usage data
  -> Data improves algorithms / recommendations
  -> Better product attracts more users
  -> Cycle repeats
```

**Best for:** AI/ML products, recommendation engines, personalization-heavy products.

**Key Metrics:**

| Metric | Definition | Healthy Range |
|--------|-----------|---------------|
| Model accuracy over time | Quality metric trending up with data volume | Monotonically improving |
| User satisfaction vs cohort age | Newer cohorts get better experience | Positive trend |

---

## Product-Led Growth (PLG) Patterns

PLG strategies create growth through the product itself, rather than through sales or marketing alone.

### Viral Loop Design for PLG

| Pattern | Mechanism | Example |
|---------|-----------|---------|
| **Collaboration invite** | Product requires multi-user interaction | Slack, Figma, Notion |
| **Output sharing** | Users share product outputs externally | Canva designs, Loom videos, Calendly links |
| **Powered-by badge** | Free tier shows product branding | Typeform, Mailchimp |
| **Template marketplace** | Users publish templates others discover | Airtable, Notion, Webflow |
| **Embed/integrate** | Product embeds in other workflows | Stripe checkout, Intercom chat |

### Network Effects Types

| Type | Description | Strength |
|------|-------------|----------|
| **Direct** | More users = more value for each user (same side) | Strong (social networks, messaging) |
| **Cross-side** | More users on one side attracts other side | Strong (marketplaces) |
| **Data** | More usage = better product (ML/AI) | Medium-Strong (accumulates over time) |
| **Content** | More user content = more discoverable value | Medium (UGC platforms) |
| **Protocol** | Adoption creates switching cost and compatibility moat | Very Strong (standards, APIs) |

### Freemium Conversion Framework

| Element | Guidance |
|---------|----------|
| **Free tier value** | Must be genuinely useful — not crippled. Users should love the free product. |
| **Upgrade triggers** | Identify natural moments when users hit limits (storage, seats, features) |
| **Conversion rate benchmarks** | Freemium-to-paid: 2-5% is typical; 5-10% is excellent |
| **Time-to-upgrade** | Track median days from signup to first payment; optimize onboarding to accelerate |
| **Feature gating** | Gate collaboration, analytics, and advanced features — not core utility |
| **Usage-based expansion** | Design pricing that grows with usage (seats, API calls, storage) |

---

## Community-Led Growth Framework

### Community Types

| Type | Purpose | Examples |
|------|---------|---------|
| **Support community** | Users help users; reduces support costs | Stack Overflow, Discourse forums |
| **Practice community** | Shared learning and skill development | dbt community, Figma community |
| **Advocacy community** | Super-users who evangelize the product | Salesforce Trailblazers, HubSpot community |
| **Co-creation community** | Users contribute to the product (plugins, templates, integrations) | WordPress, Shopify app ecosystem |

### Community Engagement Metrics

| Metric | Definition | Healthy Range |
|--------|-----------|---------------|
| Monthly active contributors | Members who post, comment, or react | > 10% of total members |
| Question response time | Median time to first useful answer | < 4 hours |
| Content creation rate | New threads / articles per week | Growing MoM |
| Member retention (90-day) | % of new members still active after 90 days | > 30% |
| Community-influenced pipeline | Deals where community was a touchpoint | Tracking trend, not absolute |

### Community-to-Pipeline Connection

```
New member joins community
  -> Engages with peers and content
  -> Discovers product through community context
  -> Tries free tier or requests demo
  -> Converts to customer
  -> Becomes community contributor (reference, case study)
  -> Attracts new members
```

---

## Influencer / Creator Marketing Framework

### Creator Tier Classification

| Tier | Follower Range | Typical Cost | Best For |
|------|---------------|-------------|----------|
| **Nano** | 1K - 10K | $50-500 per post | Niche validation, authentic testimonials |
| **Micro** | 10K - 100K | $500-5K per post | Targeted reach, high engagement rates |
| **Mid-tier** | 100K - 500K | $5K-25K per post | Broader awareness with retained authenticity |
| **Macro** | 500K - 1M | $25K-100K per post | Scale reach, brand association |
| **Mega** | 1M+ | $100K+ per post | Mass awareness, cultural moments |

### ROI Measurement for Creator Partnerships

| Metric | How to Measure |
|--------|---------------|
| **Attributed signups** | Unique referral links or promo codes per creator |
| **Cost per acquisition** | Total creator cost / attributed conversions |
| **Engagement rate** | Interactions / reach on sponsored content |
| **Content longevity** | Views/engagement 30, 60, 90 days after posting |
| **Brand sentiment** | Comment sentiment analysis on sponsored content |
| **Earned media value** | Organic reshares and mentions generated by the partnership |

### Partnership Models

| Model | Structure | Best For |
|-------|-----------|----------|
| **One-off sponsored post** | Fixed fee for a single piece of content | Testing a new creator; short campaigns |
| **Ambassador program** | Ongoing relationship with recurring content | Long-term brand building; B2C |
| **Affiliate / revenue share** | Commission on attributed sales | Performance-aligned; low upfront risk |
| **Co-creation** | Creator helps build product features or content | Developer tools, creator economy products |
| **Product seeding** | Free product in exchange for honest review | Early-stage products, high-NPS products |

---

## Selecting Loops for a Strategy

1. **Start with the business model** — what naturally creates a feedback cycle?
2. **Pick 1 primary loop** — the one that will drive the majority of growth
3. **Add 1-2 supporting loops** — amplifiers that feed into the primary loop
4. **Identify the bottleneck** in each loop — the step most likely to break
5. **Instrument the metrics** before launching the loop

## Loop Health Dashboard

Track each active loop with:

| Indicator | Meaning |
|-----------|---------|
| Cycle time trending down | Loop is accelerating |
| Conversion at each step stable or increasing | No leaks |
| Output volume growing | Loop is compounding |
| Bottleneck metric improving | Active optimization working |
