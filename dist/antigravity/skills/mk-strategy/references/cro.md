# Conversion Rate Optimization (CRO)

## Landing Page Anatomy

A high-converting landing page follows a predictable structure. Order matters — visitors scroll in sequence.

### Above the Fold

| Element | Purpose | Guidelines |
|---------|---------|------------|
| **Headline** | Communicate the core value proposition | One sentence. Outcome-oriented, not feature-oriented. |
| **Subheadline** | Expand on headline with specifics | How the product delivers the outcome. 1-2 sentences. |
| **Hero visual** | Show the product in action or the end result | Screenshot, demo GIF, or outcome illustration. No stock photos. |
| **Primary CTA** | Drive the single most important action | One button. High contrast. Action verb + outcome ("Start free trial", not "Submit"). |
| **Social proof snippet** | Reduce anxiety immediately | Logo bar, "Trusted by X companies", or a short testimonial. |

### Below the Fold

| Section | Purpose |
|---------|---------|
| **Pain / Problem** | Agitate the problem the visitor has |
| **Solution overview** | How the product solves it (3-4 bullet points) |
| **Feature blocks** | 3-5 features with benefit-oriented copy + visuals |
| **Social proof (expanded)** | Testimonials, case studies, metrics ("40% reduction in...") |
| **Objection handling** | FAQ or "Why not us?" section addressing common hesitations |
| **Secondary CTA** | Repeat the primary CTA. Same button, same copy. |
| **Footer** | Trust signals: security badges, compliance logos, legal links |

### Landing Page Rules

- One page = one goal. Remove all navigation that leads away from the CTA.
- Every element earns its place by moving the visitor toward the CTA.
- Mobile-first — over 50% of traffic is mobile. Test on real devices.
- Load time < 3 seconds. Every second above 3s costs ~7% conversion.

---

## CTA Design

### Anatomy of a High-Converting CTA

| Attribute | Guidance |
|-----------|----------|
| **Copy** | Verb + outcome. "Get my free report", not "Download". |
| **Color** | High contrast against the page. Consistent across the page. |
| **Size** | Large enough to tap on mobile. Minimum 44px touch target. |
| **Position** | Above the fold AND repeated at logical scroll points. |
| **Urgency** | Optional: time-limited offers, scarcity signals. Use honestly. |
| **Friction** | Minimize form fields. Every field reduces conversion 5-10%. |

### CTA Copy Formulas

| Formula | Example |
|---------|---------|
| Verb + Benefit | "Start saving 10 hours/week" |
| Verb + Object | "Get the playbook" |
| Verb + Time | "Launch in 5 minutes" |
| Verb + Free | "Try free for 14 days" |

### CTA Anti-Patterns

- "Submit" — vague, no value
- "Learn more" as primary CTA — defers the decision
- Multiple competing CTAs above the fold
- CTA color that blends into the page

---

## A/B Testing Framework

### What to Test (Priority Order)

1. **Headlines** — highest leverage; test first
2. **CTA copy and color** — direct impact on click-through
3. **Social proof placement** — above fold vs below fold
4. **Page length** — long-form vs short-form
5. **Form fields** — fewer fields = more conversions (but lower quality?)
6. **Pricing display** — monthly vs annual, anchoring, tiers

### Test Execution

| Step | Details |
|------|---------|
| **Hypothesis** | "Changing X to Y will improve Z because [reason]" |
| **Metric** | One primary metric per test. Usually conversion rate. |
| **Sample size** | Calculate required sample before starting. Use a significance calculator. |
| **Duration** | Run for at least 1 full business cycle (typically 2-4 weeks). |
| **Split** | 50/50 unless testing multiple variants (then equal split). |
| **Analysis** | Wait for statistical significance (p < 0.05). Do not peek. |

### A/B Testing Integration with CRO

| Phase | Action | Tool/Method |
|-------|--------|------------|
| **Identify** | Use heatmaps and session recordings to find friction points | Hotjar, FullStory, Microsoft Clarity |
| **Hypothesize** | Formulate a specific, measurable hypothesis | Hypothesis template (see Test Execution) |
| **Prioritize** | Score tests by impact x confidence x ease (ICE framework) | Spreadsheet ranking |
| **Execute** | Run test with proper sample size and duration | Optimizely, VWO, Google Optimize successor |
| **Analyze** | Wait for significance; check segments (mobile vs desktop) | Statistical significance calculator |
| **Document** | Record result, learning, and next action regardless of outcome | Test log/wiki |

### ICE Prioritization for Tests

| Factor | Score 1-10 | Question |
|--------|-----------|----------|
| **Impact** | How much will this move the primary metric? | High traffic pages = higher impact |
| **Confidence** | How sure are you this will work? | Data-backed > gut feel |
| **Ease** | How easy is this to implement? | Copy change > redesign |

### Common A/B Testing Mistakes

- Ending tests early when results "look good"
- Testing too many variables at once (test one change per experiment)
- Ignoring segmented results (test might win overall but lose for mobile)
- Not accounting for seasonality or external events
- Running tests with insufficient traffic (underpowered tests produce noise)

---

## Funnel Optimization

### Standard Funnel Stages

```
Visitor -> Lead -> MQL -> SQL -> Opportunity -> Customer
```

### Diagnosing Funnel Leaks

For each stage transition, measure the conversion rate. Then:

| Conversion Rate | Diagnosis | Action |
|----------------|-----------|--------|
| **Above benchmark** | Healthy — protect it | Monitor, don't tinker |
| **At benchmark** | Room to improve | A/B test the weakest element |
| **Below benchmark** | Leak detected | Deep-dive: heatmaps, session recordings, user interviews |
| **Way below benchmark** | Structural problem | Redesign the stage, not just optimize |

### Benchmark Conversion Rates

| Transition | B2B SaaS | B2C / E-commerce |
|-----------|----------|-----------------|
| Visitor -> Lead | 2-5% | 1-3% |
| Lead -> MQL | 15-30% | N/A |
| MQL -> SQL | 30-50% | N/A |
| SQL -> Customer | 20-30% | N/A |
| Visitor -> Purchase | N/A | 1-4% |
| Cart -> Purchase | N/A | 30-70% |

### Optimization Tactics by Stage

| Stage | Tactics |
|-------|---------|
| **Visitor -> Lead** | Improve headline, add exit-intent popup, simplify form, add social proof |
| **Lead -> MQL** | Email nurture sequence, retargeting, content scoring |
| **MQL -> SQL** | SDR outreach timing, personalization, relevant case studies |
| **SQL -> Customer** | Demo quality, objection handling, pricing clarity, references |
| **Cart -> Purchase** | Reduce checkout steps, add trust badges, offer guest checkout |

---

## Social Proof Tactics

### Types of Social Proof (by strength)

| Type | Strength | Best For |
|------|----------|----------|
| **Specific metrics** | Strongest | "Reduced churn by 34% in 90 days" |
| **Named testimonials** | Strong | Quote + name + role + company + photo |
| **Case studies** | Strong | Detailed story with before/after |
| **Logo bars** | Medium | "Trusted by [recognizable brands]" |
| **User counts** | Medium | "Join 10,000+ teams" |
| **Ratings/Reviews** | Medium | Star ratings from third-party platforms |
| **Media mentions** | Moderate | "As seen in [publication]" |
| **Generic testimonials** | Weak | Anonymous quotes — avoid if possible |

### Placement Rules

- At least one social proof element above the fold
- Place testimonials near the CTA they support
- Match testimonial persona to page visitor persona
- Rotate testimonials to prevent staleness
- Video testimonials outperform text 2:1

---

## Quick Wins Checklist

Before running A/B tests, check these fundamentals:

- [ ] Page loads in < 3 seconds on mobile
- [ ] Primary CTA is visible above the fold without scrolling
- [ ] CTA button text is action-oriented (not "Submit" or "Learn More")
- [ ] Form has the minimum required fields (name + email at most for top-of-funnel)
- [ ] At least one social proof element above the fold
- [ ] No broken links, images, or layout issues on mobile
- [ ] Exit-intent or scroll-triggered secondary CTA exists
- [ ] Thank-you / confirmation page has a clear next step
- [ ] Analytics and conversion tracking are firing correctly
- [ ] Page has no competing navigation (remove nav bar for landing pages)
