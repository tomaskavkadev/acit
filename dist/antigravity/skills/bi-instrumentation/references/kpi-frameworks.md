# KPI Frameworks Reference

Frameworks for defining, classifying, and mapping KPIs to analytics events.

## Table of Contents

1. [AARRR (Pirate Metrics)](#aarrr-pirate-metrics)
2. [North Star Metric](#north-star-metric)
3. [Input vs. Output Metrics](#input-vs-output-metrics)
4. [Leading vs. Lagging Indicators](#leading-vs-lagging-indicators)
5. [KPI Definition Template](#kpi-definition-template)
6. [KPI-to-Event Mapping Methodology](#kpi-to-event-mapping-methodology)

---

## AARRR (Pirate Metrics)

The AARRR framework organizes metrics by lifecycle stage. Every feature should map its KPIs to at least one AARRR stage to ensure instrumentation covers the full user journey.

### Framework

| Stage | Question | Example Metrics | Typical Events |
|-------|----------|----------------|----------------|
| **Acquisition** | How do users find us? | Signup rate, landing page conversion, traffic sources | `page_viewed`, `signup_started`, `signup_completed` |
| **Activation** | Do users have a great first experience? | Onboarding completion, time-to-value, first key action | `onboarding_completed`, `feature_activated`, `first_action_completed` |
| **Retention** | Do users come back? | DAU/MAU, return visit rate, feature stickiness | `session_started`, `feature_used`, `app_opened` |
| **Revenue** | Do users pay? | Conversion to paid, ARPU, LTV, transaction value | `checkout_completed`, `subscription_started`, `upgrade_completed` |
| **Referral** | Do users tell others? | Invite rate, referral conversion, NPS | `invite_sent`, `referral_converted`, `content_shared` |

### How to Use in Instrumentation

1. For each feature, identify which AARRR stage(s) it primarily serves
2. Ensure events exist to measure the primary stage metric
3. Check for "stage handoff" events — the event that marks transition from one stage to the next (e.g., `signup_completed` marks the handoff from Acquisition to Activation)
4. If a feature spans multiple stages, define events for each stage boundary

### AARRR Mapping Table

Use this format in the instrumentation spec:

```markdown
| AARRR Stage | Feature KPI | Events | Gap? |
|-------------|-------------|--------|------|
| Activation | Onboarding completion rate | `onboarding_started`, `onboarding_step_completed`, `onboarding_completed` | No |
| Retention | Weekly active usage | `feature_used`, `session_started` | No |
| Revenue | Upgrade rate | — | YES — need `upgrade_prompt_viewed`, `upgrade_started` |
```

---

## North Star Metric

### Concept

The North Star Metric (NSM) is the single metric that best captures the core value a product delivers to customers. All feature-level KPIs should connect to the NSM, even indirectly.

### Properties of a Good NSM

| Property | Description | Example |
|----------|-------------|---------|
| **Value reflection** | Measures value delivered to users, not just company revenue | "Weekly active projects" not "MRR" |
| **Leading indicator** | Predicts long-term success, not just current state | "Users who complete onboarding in < 5 min" |
| **Actionable** | Teams can influence it through product changes | "Messages sent per user per week" |
| **Understandable** | Entire organization can understand and rally around it | "Hosts who receive a booking within 7 days" |

### NSM Examples by Business Type

| Business Type | North Star Metric | Why |
|---------------|------------------|-----|
| Marketplace | Bookings per month | Captures both supply and demand activity |
| SaaS | Weekly active users performing core action | Measures engagement with core value |
| E-commerce | Purchase frequency per customer | Combines activation and retention |
| Content/Media | Time spent consuming content | Measures engagement depth |
| Collaboration | Messages/items shared per team per week | Measures collaborative value |

### Connecting Feature KPIs to NSM

Every feature's KPIs should trace to the NSM through an input tree:

```
North Star: Weekly Active Projects
├── Input: New projects created
│   ├── Feature KPI: Template selection rate
│   └── Feature KPI: Onboarding completion rate
├── Input: Projects revisited
│   ├── Feature KPI: Notification click-through rate
│   └── Feature KPI: Search result relevance
└── Input: Projects shared
    ├── Feature KPI: Share button usage
    └── Feature KPI: Collaborator invite acceptance rate
```

In the instrumentation spec, include a brief "NSM Connection" note for each feature KPI showing how it feeds the North Star.

---

## Input vs. Output Metrics

### Definitions

| Type | Definition | Characteristics | Example |
|------|-----------|-----------------|---------|
| **Input metric** | Measures an action the team directly controls | Actionable, leading, responsive to changes | Feature releases per month, emails sent, onboarding steps added |
| **Output metric** | Measures a result that emerges from inputs | Lagging, influenced by many factors, harder to move directly | Revenue, NPS, churn rate |

### Why This Matters for Instrumentation

- **Input metrics require action events** — Track the actions teams take (feature usage, content published, campaigns sent)
- **Output metrics require outcome events** — Track results (conversion, retention, revenue)
- A healthy instrumentation plan includes both: inputs (to understand levers) and outputs (to measure results)

### Input-Output Pairing

For each output metric, identify 2-3 input metrics and ensure events exist for both:

```markdown
| Output Metric | Input Metric 1 | Input Metric 2 | Input Metric 3 |
|---------------|----------------|----------------|----------------|
| Conversion rate (output) | CTA clicks (input) | Pricing page views (input) | Trial activations (input) |
| Retention rate (output) | Feature usage frequency (input) | Notification engagement (input) | Support tickets resolved (input) |
```

### Instrumentation Implications

| Metric Type | What to Track | Event Pattern |
|-------------|--------------|---------------|
| Input | Actions under team control | `feature_used`, `email_sent`, `experiment_started` |
| Output | Downstream results | `subscription_started`, `user_churned`, `revenue_recorded` |
| Ratio | Relationship between input and output | Computed from pairs: `completed / started` |

---

## Leading vs. Lagging Indicators

### Definitions

| Type | Definition | Time Frame | Example |
|------|-----------|------------|---------|
| **Leading** | Predicts future outcomes | Current / near-term activity | Daily active users, trial activations, feature adoption rate |
| **Lagging** | Confirms past outcomes | Historical, retrospective | Monthly revenue, annual churn, lifetime value |

### Why Both Matter for Instrumentation

- **Leading indicators** need real-time or near-real-time event tracking — they inform daily decisions
- **Lagging indicators** can tolerate batch processing — they inform strategic reviews
- Instrument leading indicators first; they provide faster feedback loops

### Identifying Leading Indicators for a Feature

For each lagging KPI, ask: "What behavior, if it increased today, would improve this lagging metric in 30 days?"

```markdown
| Lagging Metric | Leading Indicator | Event to Track |
|----------------|-------------------|----------------|
| Monthly churn rate | Support ticket volume | `support_ticket_created` |
| Revenue growth | Trial-to-paid conversion in first week | `trial_started`, `subscription_started` |
| User satisfaction (NPS) | Feature adoption within 7 days | `feature_activated`, `feature_used` |
| Retention at 30 days | Actions completed in first session | `first_session_action_completed` |
```

### Classification Matrix

Use this matrix to classify each KPI in the instrumentation spec:

```markdown
| KPI | Leading/Lagging | Input/Output | AARRR Stage |
|-----|----------------|--------------|-------------|
| Onboarding completion | Leading | Input | Activation |
| Monthly revenue | Lagging | Output | Revenue |
| Feature adoption rate | Leading | Input | Activation |
| Churn rate | Lagging | Output | Retention |
```

---

## KPI Definition Template

Use this template for every KPI in the instrumentation spec. A well-defined KPI leaves no ambiguity about what is being measured or how.

### Template

```markdown
### KPI: <Name>

**Definition:** <One-sentence plain-language description>

**Formula:** `<mathematical formula using event names>`

**Data Source:**
- Primary events: `event_1`, `event_2`
- Supplementary: <database table, API, external source if needed>

**Target:** <specific numeric target with timeframe>

**Measurement Frequency:** <real-time | daily | weekly | monthly>

**Segmentation:**
- By: <property_1>, <property_2>
- Breakdowns available: <list of meaningful segments>

**Owner:** <team or role responsible>

**Classification:**
- AARRR: <stage>
- Leading/Lagging: <type>
- Input/Output: <type>

**NSM Connection:** <How this KPI feeds the North Star Metric>
```

### Filled Example

```markdown
### KPI: Checkout Conversion Rate

**Definition:** Percentage of users who start checkout and complete a purchase.

**Formula:** `checkout_completed / checkout_started * 100`

**Data Source:**
- Primary events: `checkout_started`, `checkout_completed`
- Supplementary: None

**Target:** >= 65% (current baseline: 58%)

**Measurement Frequency:** Daily

**Segmentation:**
- By: `device_type`, `payment_method`, `user_tier`
- Breakdowns available: New vs. returning users, geographic region

**Owner:** Growth team

**Classification:**
- AARRR: Revenue
- Leading/Lagging: Leading (predicts monthly revenue)
- Input/Output: Output (result of checkout UX quality)

**NSM Connection:** Checkout conversion feeds "Monthly Purchases" which is an input to the North Star "Monthly Active Buyers."
```

---

## KPI-to-Event Mapping Methodology

### Step-by-Step Process

Follow these steps during Phase 4 (KPI Mapping) of the `bi-instrumentation` workflow.

#### Step 1: List All KPIs

Gather KPIs from:
- Feature spec (`pm-spec` output or `07-requirements.md`)
- Product brief or OKRs
- Stakeholder interviews (from Phase 2 criteria discussion)
- Inferred from feature purpose if none are stated

For each KPI, fill in the definition template above.

#### Step 2: Map Denominator and Numerator Events

Most KPIs are ratios. Identify the events that form the numerator and denominator:

```markdown
| KPI | Numerator Event | Denominator Event | Formula |
|-----|----------------|-------------------|---------|
| Conversion rate | `checkout_completed` | `checkout_started` | num / denom * 100 |
| Activation rate | `onboarding_completed` | `signup_completed` | num / denom * 100 |
| Feature adoption | `feature_used` (unique users) | `page_viewed` (feature page, unique users) | num / denom * 100 |
```

For count-based KPIs (not ratios), identify the single source event:

```markdown
| KPI | Source Event | Aggregation |
|-----|-------------|-------------|
| Total revenue | `order_completed` | SUM(total) |
| Support tickets | `support_ticket_created` | COUNT per period |
```

#### Step 3: Identify Required Properties

For each KPI, determine which event properties are needed for:
- **Computation** — Properties that appear in the formula (e.g., `total` for revenue)
- **Segmentation** — Properties needed for breakdowns (e.g., `device_type`, `plan_tier`)
- **Filtering** — Properties needed to scope the KPI (e.g., `country = "US"` for US-specific metrics)

Cross-reference with the event taxonomy from Phase 3 to ensure these properties exist.

#### Step 4: Check Coverage

Build a coverage matrix:

```markdown
| KPI | Required Events | All Events Exist? | Missing Events | Missing Properties |
|-----|----------------|-------------------|----------------|-------------------|
| Conversion rate | `checkout_started`, `checkout_completed` | Yes | — | — |
| Retention rate | `session_started` (returning users) | No | Need `user_returned` or filter on `session_started` | Need `is_returning` property |
```

#### Step 5: Resolve Gaps

For each gap:
- **Missing event** — Add it to the event taxonomy (Phase 3 output)
- **Missing property** — Add it to the event's property schema
- **Cross-feature dependency** — Note the dependency and which other feature/skill must provide the event
- **Infeasible KPI** — If a KPI cannot be measured with client-side events alone, note the limitation and suggest server-side alternatives

#### Step 6: Document Computation Logic

For complex KPIs, provide explicit computation logic:

```markdown
### Checkout Conversion Rate

**Events:** `checkout_started`, `checkout_completed`

**Computation:**
1. Count unique `user_id` values in `checkout_started` within the time window
2. Count unique `user_id` values in `checkout_completed` within the time window
3. Rate = (Step 2 / Step 1) * 100

**Caveats:**
- A user may start checkout multiple times — count unique users, not total events
- Attribute completion to the most recent start event (session-based)
- Exclude test/internal users via `user_tier != 'internal'`
```

### Output Format

The complete KPI mapping section in `10-bi-instrumentation.md` should follow this structure:

```markdown
## KPI-to-Event Mapping

### KPI Definitions
<!-- One KPI definition block per KPI using the template above -->

### Mapping Table
| KPI | Formula | Source Events | Properties Needed | Classification |
|-----|---------|---------------|-------------------|----------------|

### Computation Logic
<!-- Per-KPI computation details for anything beyond a simple ratio -->

### Coverage Summary
- KPIs defined: N
- Fully covered: M
- Gaps identified: P (with resolution plan)
- Cross-feature dependencies: Q
```
