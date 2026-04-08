# Churn Analysis Reference

Churn signal detection, predictive scoring, cohort analysis, retention curves, and win-back strategies derived from customer feedback data.

## Churn Signals in Feedback

### Direct Signals

These explicitly indicate churn intent or risk:

| Signal | Severity | Example |
|--------|----------|---------|
| **Cancellation mention** | Critical | "I'm cancelling", "how do I cancel" |
| **Competitor comparison** | High | "Switching to X", "X does this better" |
| **Ultimatum language** | High | "If this isn't fixed by...", "last chance" |
| **Past-tense loyalty** | High | "I used to love this product", "was a fan" |
| **Downgrade intent** | Medium | "Moving to free plan", "don't need premium" |
| **Reduced usage** | Medium | "Haven't logged in", "barely use it anymore" |

### Indirect Signals

These correlate with churn risk when combined:

| Signal | Weight | Reasoning |
|--------|--------|-----------|
| **Declining sentiment** | High | 2+ feedback submissions trending negative over time |
| **Repeated complaints** | High | Same issue raised 3+ times without resolution |
| **Support escalation** | Medium | Requesting manager, threatening public complaint |
| **Feature dependency** | Medium | Core workflow depends on a feature being deprecated or changed |
| **Billing complaints** | Medium | Price sensitivity often precedes cancellation |
| **Silence after activity** | Low | Previously active feedback submitter goes quiet |

### Behavioral Churn Indicators

Behavioral signals that indicate churn risk even without explicit feedback:

| Indicator | Measurement | Risk Threshold |
|-----------|-------------|----------------|
| **Login frequency decline** | Compare current 30-day login count to previous 30-day count | >50% decline = high risk |
| **Feature usage decline** | Number of distinct features used per week | >40% decline over 4 weeks = high risk |
| **Support ticket spikes** | Tickets submitted per month vs. historical average | >3x average = elevated risk |
| **Session duration decline** | Average session length trending down | >60% decline = medium risk |
| **Engagement breadth narrowing** | User retreats to fewer features | Using <2 features when previously using 5+ = medium risk |
| **Invite/collaboration decline** | Team invites, shared items, collaboration actions | Drop to zero for 30+ days = medium risk |

### Predictive Churn Scoring

Combine feedback signals with behavioral data into a composite churn risk score:

```
Churn Risk Score = (Direct Signal Weight x 3) + (Indirect Signal Count x 1) + Behavioral Risk Score + Sentiment Trend Penalty

Behavioral Risk Score:
  Login decline >50%: +3
  Feature usage decline >40%: +2
  Support ticket spike >3x: +2
  Session duration decline >60%: +1

Sentiment Trend Penalty:
  Declining over 3+ data points: +3
  Declining over 2 data points: +1
  Stable or improving: 0
```

| Risk Level | Score | Action |
|------------|-------|--------|
| **Critical** | 10+ | Immediate outreach, executive escalation |
| **High** | 6-9 | Priority support intervention within 48 hours |
| **Medium** | 3-5 | Proactive check-in within 1 week |
| **Low** | 1-2 | Monitor, include in next engagement campaign |

## Cohort Analysis

### Defining Cohorts

Group customers by shared characteristics to reveal patterns invisible in aggregate data:

| Cohort Type | Segmentation Basis | Insight Target |
|-------------|-------------------|----------------|
| **Signup cohort** | Month/quarter of first use | Does onboarding quality vary over time? |
| **Plan cohort** | Pricing tier | Do premium users have different pain points? |
| **Usage cohort** | Feature adoption level | Do power users complain about different things? |
| **Tenure cohort** | Account age | Do long-term users churn for different reasons than new users? |
| **Industry cohort** | Customer's industry | Are certain verticals underserved? |

### Cohort Feedback Patterns

For each cohort, compute:

1. **Sentiment distribution** — How does satisfaction compare across cohorts?
2. **Top themes** — What do different cohorts complain about?
3. **Churn rate** — Which cohorts have the highest churn risk signal density?
4. **Theme divergence** — Where do cohort themes differ most from the overall population?

The most actionable finding is **theme divergence** — when a cohort's top complaint is different from the overall top complaint, it reveals an underserved segment.

## Retention Curves

### Building Curves from Feedback

When timestamp data is available, construct retention-relevant curves:

**Feedback frequency over customer lifetime:**
- Plot feedback submissions per customer over time (months since signup)
- Healthy pattern: steady or increasing engagement
- Churn risk pattern: spike in negative feedback followed by silence

**Sentiment trajectory:**
- Plot average sentiment per customer over time
- Healthy pattern: stable or improving
- Churn risk pattern: declining sentiment over 3+ data points

**Resolution satisfaction:**
- Track whether customers who received responses/fixes show improved sentiment
- High resolution-to-improvement correlation = support team is effective
- Low correlation = fixes aren't addressing root causes

### Key Retention Metrics from Feedback

| Metric | Calculation | Benchmark |
|--------|-------------|-----------|
| **Feedback-to-churn lag** | Average time between last negative feedback and cancellation | Shorter = less warning time |
| **Recovery rate** | % of at-risk customers whose sentiment improves after intervention | Target: >40% |
| **Repeat complaint rate** | % of issues raised 2+ times by same customer | Lower is better; >30% signals systemic failure |
| **Sentiment rebound** | Average sentiment change after a fix is deployed | Positive = fixes are landing well |

## Win-Back Strategies

### Triage by Churn Reason

Match win-back approach to the reason for churn identified in feedback:

| Churn Reason | Strategy | Timing |
|--------------|----------|--------|
| **Product quality** | Share fix/improvement, offer to demo | Within 1 week of fix shipping |
| **Missing feature** | Notify when feature launches, offer beta access | At feature launch |
| **Pricing** | Offer retention discount, right-size plan | Before cancellation finalizes |
| **Competitor switch** | Highlight differentiators, offer migration assistance back | 30-60 days post-churn |
| **Support experience** | Executive apology, dedicated account manager | Within 48 hours of escalation |
| **Onboarding failure** | Offer guided onboarding session, assign success manager | Within 1 week of signup |

### Win-Back Message Framework

Effective win-back outreach contains:

1. **Acknowledgment** — Reference the specific issue they raised (shows you listened)
2. **Action taken** — Describe what changed since they left
3. **Proof** — Link to changelog, demo, or testimonial from similar customer
4. **Low-commitment offer** — Free trial extension, no-commitment demo, or credits
5. **No pressure** — Make it easy to say no; desperation drives people further away

### Measuring Win-Back Success

| Metric | What It Tells You |
|--------|-------------------|
| **Reactivation rate** | % of churned customers who return after outreach |
| **Time to reactivation** | How long the win-back cycle takes |
| **Post-return sentiment** | Are returned customers happy or just trying again? |
| **Second churn rate** | Do won-back customers churn again at higher rates? |

Track these by churn reason cohort — some reasons are more winnable than others. Pricing-related churn typically has the highest win-back rate; competitor switches have the lowest.
