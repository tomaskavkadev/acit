# Product Analytics Methodology

Frameworks and techniques for analyzing product behavior, measuring user engagement, and extracting actionable insights from event data.

<analytics_domain>

## Funnel Analysis

### Methodology

A funnel measures conversion through a sequence of ordered steps. Each step filters the population, and the drop-off between steps reveals where users disengage.

**Defining a funnel:**

1. **Entry event** — the action that qualifies a user for the funnel (e.g., `page_view` on `/pricing`)
2. **Ordered steps** — the sequence of events a user should complete (e.g., view pricing -> click trial -> complete signup -> activate)
3. **Completion window** — the maximum time allowed between entry and final step (e.g., 7 days)
4. **Counting method** — first-touch (only the first time a user enters) or every-touch (each entry counts separately)

**Key metrics per funnel:**

| Metric | Definition |
|--------|-----------|
| Step conversion rate | Users completing step N / users completing step N-1 |
| Overall conversion rate | Users completing final step / users entering step 1 |
| Drop-off rate | 1 - step conversion rate |
| Median time between steps | The 50th percentile of time elapsed between consecutive steps |
| Step-to-completion rate | Users completing step N / users entering step 1 |

### Diagnostic Techniques

When a funnel shows poor conversion:

1. **Segment the funnel** — break it down by user properties (plan type, signup source, device, geography) to find segments that convert better or worse than average
2. **Time the gaps** — long median times between steps suggest confusion or friction; short times with low conversion suggest a hard blocker
3. **Compare time periods** — overlay this week's funnel on last week's to detect regressions
4. **Exit analysis** — what do users do instead of completing the next step? Look at events that occur after the drop-off point
5. **Reverse funnel** — start from converted users and trace backward to find what successful users did differently

### Common Pitfalls

- **Loose step definitions** — if step events fire in contexts other than the intended flow, the funnel inflates entry counts and deflates conversion
- **Missing the completion window** — without a time bound, users who view pricing in January and subscribe in June are counted as converting, distorting the rate
- **Ignoring repeat entries** — if a user enters the funnel 5 times and converts once, is that 1/1 or 1/5? Choose a counting method and state it
- **Not accounting for eligibility** — some users may not be eligible for later steps (e.g., users on a free plan cannot reach "upgrade payment"); filter them out or note the limitation

</analytics_domain>

<analytics_domain>

## Cohort Analysis

### Methodology

A cohort is a group of users who share a defining event within a specific time window. Cohort analysis tracks how that group's behavior evolves over subsequent periods.

**Defining a cohort:**

1. **Cohort event** — the action that assigns a user to a cohort (typically signup, first purchase, or feature activation)
2. **Cohort period** — the granularity for grouping (daily, weekly, monthly)
3. **Tracked behavior** — the action measured in subsequent periods (login, purchase, feature use)
4. **Observation window** — how many subsequent periods to track (e.g., 12 months after signup)

### Reading a Cohort Table

A cohort table is a matrix where:
- Rows represent cohorts (e.g., "Jan 2026 signups")
- Columns represent periods since the cohort event (Month 0, Month 1, Month 2, ...)
- Cells contain the metric value (typically retention rate as a percentage)

```
Cohort      | M0    | M1    | M2    | M3    | M4    | M5
------------|-------|-------|-------|-------|-------|------
2025-07     | 100%  | 42%   | 31%   | 27%   | 24%   | 22%
2025-08     | 100%  | 45%   | 33%   | 28%   | 25%   |
2025-09     | 100%  | 48%   | 36%   | 30%   |       |
2025-10     | 100%  | 51%   | 38%   |       |       |
2025-11     | 100%  | 53%   |       |       |       |
2025-12     | 100%  |       |       |       |       |
```

**How to read:** Look diagonally for recent performance, look across rows for cohort lifecycle, look down columns for whether newer cohorts retain better than older ones.

### Patterns to Watch

| Pattern | What it means |
|---------|--------------|
| Retention curve flattens | Users who survive early churn tend to stick — good sign |
| Retention curve keeps declining | No stable user base forming — product-market fit concern |
| Newer cohorts retain better | Product improvements are working |
| Newer cohorts retain worse | Recent changes may have degraded the experience |
| Sudden drop at month N | Something happens at that point (trial expiry, paywall, feature limit) |

</analytics_domain>

<analytics_domain>

## Retention Curves

### Types of Retention

| Type | Definition | Best for |
|------|-----------|----------|
| **N-day retention** | % of users who return on exactly day N | Daily-use products (social, messaging) |
| **Bounded retention** | % of users who return within a window (e.g., within week 2) | Weekly-use products |
| **Unbounded retention** | % of users who return on day N or any day after | Products with variable usage frequency |

### Interpreting the Curve Shape

- **Steep initial drop, then flat** — healthy; users who get past the "aha moment" stay. Focus on improving early activation.
- **Gradual continuous decline** — no stable engagement; users slowly lose interest. Investigate engagement loops and value delivery.
- **Staircase pattern** — drops at specific intervals suggest billing cycles, trial expirations, or seasonal factors.
- **Convex curve (accelerating loss)** — worsening churn; each period loses proportionally more users. Urgent problem.

### Benchmarks

Retention benchmarks vary dramatically by product category. Use these as rough reference points:

| Category | Day 1 | Day 7 | Day 30 |
|----------|-------|-------|--------|
| Social / messaging | 40-60% | 25-40% | 15-25% |
| SaaS (B2B) | 80-95% | 70-85% | 60-80% |
| E-commerce | 20-30% | 10-15% | 5-10% |
| Mobile games | 30-40% | 10-15% | 3-5% |
| Productivity tools | 50-70% | 30-50% | 20-35% |

**Caution:** Benchmarks are averages across a wide range. Compare against your own historical performance first, industry benchmarks second.

### D1/D7/D30 Analysis Framework

For each retention window, ask different questions:

| Window | Primary Question | Action if Below Benchmark |
|--------|-----------------|--------------------------|
| D1 | "Did users get value on first visit?" | Improve first-run experience, reduce time-to-value |
| D7 | "Did users form a habit?" | Add engagement hooks, notification strategy, social features |
| D30 | "Is the product part of their workflow?" | Investigate ongoing value delivery, feature breadth, competitive alternatives |

</analytics_domain>

<analytics_domain>

## User Segmentation

### Behavioral Segments

Segment users by what they do, not just who they are:

| Segment | Definition | Why it matters |
|---------|-----------|---------------|
| **Power users** | Top 10% by activity volume or feature breadth | Understand what drives deep engagement |
| **Casual users** | Active but low-frequency or limited feature use | Identify conversion levers to power usage |
| **At-risk users** | Activity declining over recent periods | Intervene before churn |
| **Dormant users** | No activity in the defined dormancy window | Reactivation candidates |
| **New users** | Within first N days of signup | Optimize onboarding |
| **Activated users** | Completed the defined activation milestone | Separate from non-activated for clean analysis |

### Building Segments from Events

1. Define the qualifying behavior (events, frequency, recency)
2. Set thresholds based on the data distribution, not arbitrary numbers — use percentiles
3. Validate segment sizes are large enough for reliable analysis (minimum ~30 per segment for basic statistics, ~1000 for reliable funnel analysis)
4. Check that segments are mutually exclusive and collectively exhaustive (every user belongs to exactly one segment)

### RFM Framework

Recency, Frequency, Monetary — a classic segmentation model adapted for product analytics:

| Dimension | Product analytics equivalent |
|-----------|----------------------------|
| **Recency** | Days since last meaningful action |
| **Frequency** | Actions per time period (sessions/week, features used/month) |
| **Monetary** | Revenue contribution or value proxy (e.g., content created, invites sent) |

Score each dimension 1-5 (quintiles). Combine for segment labels: 555 = champion, 111 = hibernating.

</analytics_domain>

<analytics_domain>

## Activation Metrics

### Defining Activation

Activation is the moment a new user first experiences the product's core value. It is the single most important early metric because it predicts retention.

**Good activation metrics have these properties:**
- Correlated with long-term retention (users who activate retain at 2x+ the rate of those who do not)
- Achievable within a reasonable time window (typically first 7-14 days)
- Controllable through product changes (not just user characteristics)
- Clearly measurable from event data

### Finding Your Activation Metric

1. **Candidate identification** — list actions that a new user could take in their first session or first week
2. **Correlation analysis** — for each candidate, compare the retention rate of users who performed it versus those who did not
3. **Threshold testing** — if the action has a volume dimension (e.g., "created N items"), test different thresholds to find the inflection point
4. **Validation** — confirm the correlation holds across cohorts and segments; a metric that only works for one cohort is not reliable

### Common Activation Patterns

| Product type | Typical activation event |
|-------------|------------------------|
| SaaS tool | Complete setup + use core feature once |
| Social platform | Add N connections + post/interact |
| E-commerce | Browse + add to cart (or first purchase) |
| Content platform | Consume N pieces of content |
| Collaboration tool | Invite a teammate + complete a shared action |

</analytics_domain>

<analytics_domain>

## Engagement Scoring

### Building an Engagement Score

An engagement score compresses multiple behavioral signals into a single number that indicates how engaged a user is with the product.

**Steps:**

1. **Select signals** — choose 3-7 behavioral indicators:
   - Frequency (sessions per week)
   - Depth (features used per session)
   - Breadth (distinct features used)
   - Recency (days since last session)
   - Core action volume (key actions per period)

2. **Normalize each signal** — convert to a 0-100 scale using percentile ranks or min-max normalization to make signals comparable

3. **Weight the signals** — assign weights based on correlation with the outcome you care about (retention, revenue, expansion). If unknown, start with equal weights and iterate.

4. **Combine** — weighted average produces a 0-100 composite score

5. **Validate** — check that the score predicts the target outcome (e.g., high-score users retain better than low-score users)

### Using Engagement Scores

- **Segment users**: Low (0-33), Medium (34-66), High (67-100)
- **Track trends**: Is the median engagement score increasing over time?
- **Target interventions**: Trigger nudges or outreach when a user's score drops below a threshold
- **Evaluate features**: Did launching feature X increase engagement scores for users who adopted it?

</analytics_domain>

<analytics_domain>

## Churn Prediction Signals

### Leading Indicators

Detect churn before it happens by monitoring behavioral changes:

| Signal | How to measure | Risk threshold |
|--------|---------------|---------------|
| **Declining frequency** | Sessions this week vs. 4-week average | > 50% decline |
| **Narrowing feature use** | Distinct features used this period vs. prior | > 40% reduction |
| **Session duration drop** | Average session length trending down | > 30% shorter |
| **Support ticket spike** | Tickets filed in last 14 days | > 2x normal rate |
| **Billing page visits** | Views of cancellation or downgrade pages | Any visit is a signal |
| **Absence of core action** | Days since last core value action | > 2x typical interval |
| **Failed actions** | Error rate or abandoned flows increasing | > 20% increase |

### Churn Windows

Define churn based on your product's usage cadence:

| Usage cadence | Churn definition |
|--------------|-----------------|
| Daily use expected | No activity for 7+ days |
| Weekly use expected | No activity for 30+ days |
| Monthly use expected | No activity for 90+ days |
| Transactional (e.g., e-commerce) | No purchase for 2x average purchase interval |

### Analyzing Churned Users

When studying why users churn:

1. **Last actions analysis** — what did users do in their final 3 sessions before churning?
2. **Missing actions** — what did retained users do that churned users did not?
3. **Cohort comparison** — do certain cohorts churn more than others? What is different about them?
4. **Time-to-churn distribution** — when do most users churn? (First week? After trial? After 3 months?)

</analytics_domain>

<analytics_domain>

## Feature Adoption Tracking

### Adoption Funnel

For any feature, measure adoption through four stages:

| Stage | Definition | Metric |
|-------|-----------|--------|
| **Exposed** | User was shown/offered the feature | Exposure count |
| **Tried** | User used the feature at least once | Trial rate = tried / exposed |
| **Adopted** | User used the feature repeatedly (N+ times or in N+ periods) | Adoption rate = adopted / tried |
| **Retained** | User continues using the feature in subsequent periods | Feature retention = still using / adopted |

### Feature Adoption Curves

Track adoption over time to understand feature trajectory:

| Curve Shape | Interpretation | Action |
|-------------|---------------|--------|
| Rapid rise, plateau | Quick adoption, reaching natural ceiling | Feature works; optimize for remaining non-adopters |
| Slow steady rise | Gradual organic discovery | Consider promotion, better visibility, onboarding integration |
| Spike then decline | Initial curiosity without sustained value | Investigate why users try once but do not return |
| Flat/no adoption | Feature is not being discovered or is not compelling | Major discoverability or value proposition issue |

### Power User Analysis

Profile power users to find conversion levers:

1. **Define power users**: Top 10% by activity volume, feature breadth, or engagement score
2. **Profile their behaviors**: Which features do they use that regular users do not? When are they active? How did they discover the product?
3. **Identify the "power path"**: The sequence of actions that power users took early in their lifecycle that regular users did not
4. **Design for conversion**: Build features, nudges, or onboarding steps that guide regular users along the power path

### Time-to-Value Analysis

Measure elapsed time from signup to activation event:

- **Median time-to-value**: The time it takes the typical user to reach the activation event
- **Segment by path**: Compare time-to-value across onboarding paths, acquisition channels, and user characteristics
- **Identify bottlenecks**: Steps where users spend disproportionate time indicate friction or confusion
- **Target**: Shorter time-to-value correlates with higher retention. Track this metric over time and aim to reduce it.

### Feature Impact Assessment

Measure whether a feature changes overall product metrics:

1. **Before/after comparison** — compare user metrics before and after feature launch (beware confounds)
2. **Adopter vs. non-adopter** — compare metrics between users who adopted the feature and those who did not (beware selection bias — adopters may already be more engaged)
3. **Controlled experiment** — A/B test is the gold standard; compare test group with feature access against control group without
4. **Causal estimation** — if A/B test is not possible, use techniques like difference-in-differences or propensity score matching to estimate causal impact

</analytics_domain>

<analytics_domain>

## A/B Test Result Interpretation

### Reading Results

| Element | What to check |
|---------|--------------|
| **Sample size** | Is each variant large enough for statistical power? (Typically 1000+ per variant for conversion metrics) |
| **Duration** | Did the test run long enough to capture a full business cycle? (Minimum 1-2 weeks, ideally 4+ weeks) |
| **Statistical significance** | Is the p-value below the threshold (typically 0.05)? Is the confidence interval narrow enough to be actionable? |
| **Practical significance** | Even if statistically significant, is the effect large enough to matter? A 0.1% improvement in conversion may not justify the complexity. |
| **Metric consistency** | Do primary and secondary metrics tell the same story? A variant that improves signups but worsens retention may not be a winner. |

### Common Mistakes

- **Peeking** — checking results before the planned sample size is reached inflates false positive rates. Set the sample size in advance and wait.
- **Multiple comparisons** — testing many metrics simultaneously increases the chance of false positives. Designate one primary metric; treat others as directional.
- **Survivorship bias** — if the test affects user retention, the populations in each variant change over time. Analyze on an intent-to-treat basis (all users assigned, not just those who stayed).
- **Novelty effects** — short-term lifts from new features may fade. Run tests long enough to see steady-state behavior.
- **Underpowered tests** — tests with too few users cannot detect small but meaningful effects. Calculate required sample size before launching.

### Decision Framework

| Result | Action |
|--------|--------|
| Significant win on primary metric, neutral on guardrails | Ship it |
| Significant win on primary, regression on guardrail | Investigate trade-off; decide based on business priority |
| Not significant, directionally positive | Run longer or accept uncertainty; do not declare a winner |
| Not significant, flat | The change does not matter; ship or revert based on code complexity |
| Significant loss | Revert and investigate why the hypothesis was wrong |

</analytics_domain>
