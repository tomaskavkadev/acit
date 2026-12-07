# Feedback Analysis Reference

Categorization taxonomy, sentiment methodology, theme extraction, prioritization framework, and survey methodology for customer feedback analysis.

## Categorization Taxonomy

### Top-Level Categories

| Category | Description | Example Signals |
|----------|-------------|-----------------|
| **Product Quality** | Bugs, errors, crashes, data loss, incorrect behavior | "broken", "doesn't work", "error", "crash", "wrong" |
| **Usability** | UX friction, confusing workflows, accessibility | "hard to find", "confusing", "not intuitive", "too many clicks" |
| **Performance** | Speed, latency, reliability, uptime | "slow", "loading", "timeout", "downtime", "lag" |
| **Feature Request** | Missing capabilities, enhancement suggestions | "wish", "would be nice", "need", "should have", "add" |
| **Pricing** | Cost concerns, billing issues, plan confusion | "expensive", "cost", "billing", "charge", "plan" |
| **Support** | Support experience quality, response time | "support team", "response time", "helpful", "waited" |
| **Onboarding** | First-time experience, setup, documentation | "getting started", "setup", "documentation", "tutorial" |
| **Integration** | Third-party connections, API, import/export | "integrate", "connect", "API", "import", "export" |
| **Security** | Data privacy, compliance, trust | "security", "privacy", "data", "compliance", "trust" |
| **General Praise** | Positive feedback without specific category | "love it", "great", "amazing", "thank you" |

### Subcategories (use when depth is approved)

Each top-level category expands into 3-5 subcategories. Define these during Phase 3 based on the actual data distribution — subcategories should reflect what customers are actually saying, not a predefined list.

### Multi-Label Rules

- Assign one **primary** category (the main topic of the feedback)
- Assign up to two **secondary** categories only if the feedback substantively addresses those topics
- A category is "substantive" if removing that topic would meaningfully change the feedback's content
- When in doubt, fewer labels are better than over-labeling

## Sentiment Analysis Approach

### Scoring Methodology

Sentiment is assessed holistically, considering:

1. **Explicit indicators** — rating scores, satisfaction labels provided by the customer
2. **Lexical signals** — positive/negative word choice, intensifiers, hedging language
3. **Contextual meaning** — sarcasm detection, backhanded compliments, complaint-embedded praise ("I love the product but X is terrible")
4. **Comparative framing** — "worse than before", "better than competitor X"

### Mixed Sentiment Handling

When feedback contains both positive and negative elements:
- Score based on the **dominant sentiment** — which direction would the customer lean if forced to choose?
- Flag as "mixed" in the metadata so it can be reviewed
- Use the negative portion for theme extraction even if overall sentiment is positive — complaints embedded in praise are still actionable

### Confidence Levels

| Confidence | When | Action |
|------------|------|--------|
| **High** | Clear positive/negative language, explicit rating | Score directly |
| **Medium** | Some ambiguity, neutral language with slight lean | Score with flag |
| **Low** | Heavy sarcasm, contradictory signals, very short text | Escalate to AC after 3 attempts |

### Automated Sentiment Classification

- **Rule-based pre-filter** — Items with explicit ratings are auto-classified: 1-2 stars = negative, 3 stars = neutral, 4-5 stars = positive
- **Contextual analysis** — Analyze sentence-level sentiment for items without explicit ratings
- **Trend detection** — Compare sentiment distributions across time periods; flag statistically significant shifts (>10% change between comparable periods)
- **Alert thresholds** — Configure alerts for: sentiment drop >15% week-over-week, negative sentiment >40% of total, category-level sentiment below 2.5 average

## Theme Extraction

### Process

1. **Initial pass** — Read all feedback and note recurring topics, complaints, requests
2. **Cluster** — Group items that share the same underlying concern (not just the same words)
3. **Name** — Give each cluster a 3-5 word descriptive label
4. **Validate** — Ensure each theme is distinct (merge overlapping themes), meets frequency threshold, and is specific enough to be actionable
5. **Assign** — Map each feedback item to zero or more themes (an item can belong to multiple themes)

### Theme Quality Criteria

A good theme is:
- **Specific** — "Slow dashboard loading" not "Performance issues"
- **Actionable** — points to something a team could investigate or fix
- **Evidenced** — backed by multiple distinct feedback items (not variations of one complaint)
- **Distinct** — clearly different from other themes (if two themes blur together, merge them)

### Anti-Patterns

- Themes that are just restated categories (e.g., theme "Usability" under category "Usability") — these add no insight
- Themes with only one or two items (below any reasonable threshold) — these are individual complaints, not themes
- Themes so broad they capture 50%+ of all feedback — split into more specific sub-themes

## Prioritization Matrix

### Scoring Dimensions

Each theme is scored 1-5 on three dimensions:

**Impact** — How much does this affect the customer experience?

| Score | Criteria |
|-------|----------|
| 5 | Blocks core functionality, causes data loss, or drives churn |
| 4 | Significant frustration on frequent workflows |
| 3 | Moderate annoyance, workarounds exist |
| 2 | Minor inconvenience, affects edge cases |
| 1 | Cosmetic or preference-based |

**Frequency** — How many customers are affected?

| Score | Criteria |
|-------|----------|
| 5 | >20% of all feedback mentions this theme |
| 4 | 10-20% of feedback |
| 3 | 5-10% of feedback |
| 2 | 2-5% of feedback |
| 1 | <2% of feedback |

**Effort** — How much work to address? (inverted: lower effort = higher score)

| Score | Criteria |
|-------|----------|
| 5 | Quick fix, configuration change, documentation update |
| 4 | Small feature or bug fix, single-team effort |
| 3 | Medium project, cross-team coordination |
| 2 | Large initiative, multi-sprint effort |
| 1 | Major architectural change, strategic pivot |

### Priority Score Calculation

```
Priority Score = Impact x Frequency x Effort
Max possible: 125 (5 x 5 x 5)
```

### Priority Tiers

| Tier | Score Range | Action |
|------|-------------|--------|
| **Critical** | 80-125 | Address immediately, escalate to leadership |
| **High** | 40-79 | Plan for next sprint/cycle |
| **Medium** | 15-39 | Add to backlog, schedule when capacity allows |
| **Low** | 1-14 | Monitor, address opportunistically |

### Feedback Prioritization Methods

#### Impact/Effort Matrix

Plot themes on a 2x2 grid to quickly identify action categories:

| | Low Effort | High Effort |
|---|-----------|-------------|
| **High Impact** | **Quick Wins** — Do immediately | **Strategic Investments** — Plan and resource |
| **Low Impact** | **Fill-ins** — Do when idle | **Deprioritize** — Avoid or defer |

#### Revenue-Weighted Scoring

When customer revenue data is available:
- Weight each feedback item by customer ARR (Annual Recurring Revenue)
- Calculate revenue-weighted frequency: sum of ARR for customers mentioning theme / total ARR
- This surfaces pain points of high-value customers that raw frequency might miss

#### Strategic Alignment Scoring

Score each theme against current product strategy:
- **Aligned (3)** — Theme matches a current roadmap priority
- **Neutral (2)** — Theme is not on the roadmap but compatible with direction
- **Conflicting (1)** — Theme contradicts current strategic direction

Multiply strategic alignment score with the standard priority score for a strategy-adjusted ranking.

### Effort Estimation Guidelines

Effort scoring requires domain knowledge about the product and engineering team. When effort is unclear:
- Default to score 3 (medium effort) and flag for AC review
- Note the assumption in the report so stakeholders can adjust
- Separate the Impact x Frequency score (customer pain) from the effort adjustment so both views are available

---

## NPS / CSAT / CES Methodology

### Net Promoter Score (NPS)

- **Question:** "How likely are you to recommend [product] to a friend or colleague?" (0-10 scale)
- **Calculation:** NPS = % Promoters (9-10) - % Detractors (0-6); Passives (7-8) are excluded from the calculation
- **Score range:** -100 to +100
- **Benchmarks:**
  - SaaS average: 30-40
  - B2C average: 20-30
  - Above 50: Excellent
  - Above 70: World-class
- **When to use:** Quarterly or biannually for strategic health tracking; after major product changes; not more than quarterly to avoid survey fatigue
- **Best practices:**
  - Always include an open-ended follow-up question: "What is the primary reason for your score?"
  - Segment results by customer cohort, plan tier, and tenure
  - Track trends over time rather than fixating on absolute numbers

### Customer Satisfaction Score (CSAT)

- **Question:** "How satisfied are you with [specific interaction/feature]?" (1-5 scale)
- **Calculation:** CSAT = (Satisfied responses [4-5] / Total responses) x 100
- **Benchmarks:**
  - SaaS average: 75-85%
  - Above 90%: Excellent
- **When to use:** After specific interactions — support ticket resolution, feature usage, purchase, onboarding completion
- **Survey timing:** Immediately after the interaction being measured (within minutes to hours)
- **Best practices:**
  - Tie CSAT to specific touchpoints, not overall product satisfaction
  - Keep surveys to 1-2 questions maximum for high response rates
  - Track CSAT by interaction type to identify weak points

### Customer Effort Score (CES)

- **Question:** "[Company] made it easy to [complete task]" (1-7 agree/disagree scale)
- **Calculation:** CES = Average score across respondents; or % agreeing (scores 5-7)
- **Benchmarks:**
  - Average: 5.0-5.5
  - Above 6.0: Excellent
- **When to use:** After task completion — onboarding, support resolution, checkout, feature configuration
- **Survey timing:** Immediately after the task is completed
- **Best practices:**
  - CES is the strongest predictor of customer loyalty (stronger than CSAT or NPS)
  - Focus on reducing effort (removing friction) rather than delighting customers
  - Use CES to identify high-effort touchpoints for process improvement

### Choosing the Right Survey

| Objective | Best Metric | Timing |
|-----------|-------------|--------|
| Overall relationship health | NPS | Quarterly |
| Specific interaction quality | CSAT | Post-interaction |
| Process/task friction | CES | Post-task completion |
| Feature satisfaction | CSAT | After feature use |
| Support quality | CSAT + CES | After ticket resolution |
| Onboarding effectiveness | CES | After onboarding completion |

---

## Voice of Customer (VoC) Program

### Collection Channels

| Channel | Data Type | Frequency | Typical Volume |
|---------|-----------|-----------|----------------|
| NPS surveys | Quantitative + qualitative | Quarterly | Medium |
| CSAT surveys | Quantitative | Per interaction | High |
| Support tickets | Qualitative | Continuous | High |
| In-app feedback widgets | Qualitative | Continuous | Medium |
| Social media monitoring | Qualitative | Continuous | Variable |
| Sales call notes | Qualitative | Per call | Medium |
| App store reviews | Quantitative + qualitative | Continuous | Variable |
| Community forums | Qualitative | Continuous | Low-Medium |
| Customer advisory board | Qualitative | Quarterly | Low |

### Centralized Repository

All feedback should flow into a single system of record with:
- Consistent tagging taxonomy (aligned with the categorization taxonomy above)
- Customer identifier linkage (when available) for longitudinal analysis
- Source channel metadata
- Date stamps for trend analysis
- Integration with CRM for customer context (plan, ARR, tenure)

### Closed-Loop Feedback

| Step | Action | Owner | Timeline |
|------|--------|-------|----------|
| 1 | Acknowledge receipt | Support/CS team | Within 24 hours |
| 2 | Triage and categorize | VoC program owner | Within 48 hours |
| 3 | Route to relevant team | VoC program owner | Within 48 hours |
| 4 | Investigate and act | Product/Engineering | Per priority |
| 5 | Communicate resolution | CS team | When action is taken |
| 6 | Follow up on satisfaction | CS team | 1-2 weeks after resolution |

### Regular Cadence

- **Weekly:** Product team reviews new feedback themes and emerging patterns
- **Monthly:** Executive summary of feedback trends, sentiment shifts, and top action items
- **Quarterly:** Deep-dive analysis using the full feedback analysis workflow (this skill)
