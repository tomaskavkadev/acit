# ICP Framework Reference

## Jobs-to-Be-Done (JTBD)

The foundation of ICP research. Customers do not buy products — they hire them to do a job.

### Job Structure

Every job has three layers:

| Layer | Question | Example |
|-------|----------|---------|
| **Functional** | What task are they completing? | "Organize my team's project tasks" |
| **Emotional** | How do they want to feel? | "In control, not overwhelmed" |
| **Social** | How do they want to be perceived? | "Competent manager who ships on time" |

### Job Statement Format

```
When [situation], I want to [motivation], so I can [outcome].
```

Example: "When onboarding a new client, I want to automate the intake forms, so I can focus on relationship building instead of data entry."

### Identifying Jobs

Sources: customer interviews, support tickets, Reddit/forum workaround posts, search queries, competitor reviews (praise and complaints).

For each job, rate:

| Dimension | Score (1-5) |
|-----------|------------|
| **Frequency** | How often does this job arise? |
| **Importance** | How critical is it when it does? |
| **Satisfaction** | How well do current solutions serve it? |

High-value jobs: High frequency + High importance + Low satisfaction.

---

## Pain/Gain Mapping

### Pain Types

| Pain Category | Description | Research Signal |
|---------------|-------------|---------------|
| **Functional** | Current solutions do not work well | Bug reports, workaround posts |
| **Financial** | Too expensive, hidden costs, unpredictable pricing | Pricing complaints, churn data |
| **Time** | Takes too long, too many steps | "It takes me X hours to..." posts |
| **Risk** | Fear of wrong choice, data loss, vendor lock-in | Questions about migration, backups |
| **Social** | Embarrassment, looking incompetent | Private DMs vs. public posts |

### Pain Severity Scale

| Level | Description | Signal |
|-------|-------------|--------|
| **5 — Hair on fire** | Must solve immediately | Active searching, emergency purchases |
| **4 — Significant** | Major friction, actively looking | Comparing tools, trial signups |
| **3 — Moderate** | Annoying but manageable | Forum posts, feature requests |
| **2 — Minor** | Noticed but not acting | Occasional complaints |
| **1 — Latent** | Do not realize it is a problem | No signal (requires education) |

Target pains at level 4-5. Level 3 works if frequency is high.

### Gain Types

| Gain Category | Description |
|---------------|-------------|
| **Required** | Minimum expectation — without this, will not consider |
| **Expected** | Standard in the category — absence is a negative |
| **Desired** | Would love to have — differentiator if present |
| **Unexpected** | Delighter — creates word-of-mouth |

---

## Persona Creation

### Persona Template

```markdown
### Persona: [Name — archetype label]

**Demographics**
- Role: [job title / function]
- Company size: [range]
- Industry: [if relevant]
- Technical skill: [low / medium / high]

**Jobs-to-be-Done**
1. [Primary job statement]
2. [Secondary job statement]

**Top Pains** (severity 4-5)
1. [Pain] — severity: X/5
2. [Pain] — severity: X/5

**Top Gains Desired**
1. [Gain type: Required/Expected/Desired/Unexpected]
2. [Gain type]

**Current Solution**
- Using: [what they use today]
- Spending: [$X/month or hours/week]
- Satisfaction: [1-5]

**Buying Behavior**
- Decision maker or influencer?
- Budget authority: [yes/no, range]
- Buying trigger: [what event makes them search?]
- Evaluation criteria: [top 3 factors]

**Source Evidence**
- [Link/source 1]
- [Link/source 2]
- [Link/source 3]
```

### Persona Validation

A persona is validated when supported by >= 3 independent sources:

| Source Type | Examples |
|------------|---------|
| **Community** | Reddit threads, forum posts, Discord discussions |
| **Reviews** | G2, Capterra, App Store reviews of competitors |
| **Data** | Survey results, industry reports, job posting analysis |
| **Expert** | Blog posts, conference talks, podcast interviews |

Do not count multiple posts by the same person as separate sources.

---

## Buyer Journey Mapping

### Stages

| Stage | Question They Ask | Opportunity |
|-------|------------------|-------------|
| **Unaware** | (Do not know the problem exists) | Content marketing, education |
| **Problem Aware** | "Why does this keep happening?" | SEO, community presence |
| **Solution Aware** | "What tools solve this?" | Comparison content, reviews |
| **Product Aware** | "Is [product] right for me?" | Landing page, demo, trial |
| **Most Aware** | "What is the best deal?" | Pricing, onboarding, support |

For each persona, identify channels, content formats, influencers, and timeline per stage.

---

## Willingness to Pay

### Estimation Methods

| Method | How | Reliability |
|--------|-----|------------|
| **Competitor pricing** | What do alternatives charge? | High |
| **Value-based** | What is the pain worth in $ or time? | Medium |
| **Van Westendorp** | Survey: too cheap / cheap / expensive / too expensive | High |
| **Proxy** | What adjacent tools do they already pay for? | Medium |

### Price Sensitivity Signals

- **Low sensitivity**: Enterprise, mission-critical, high switching costs
- **High sensitivity**: SMB, nice-to-have, many free alternatives

---

## Lean Validation Methods for ICP Research

When secondary research cannot reach sufficient confidence, recommend one of these methods:

| Method | What It Validates | Time | Cost | How |
|--------|------------------|------|------|-----|
| **Customer Discovery Interviews** | Pain severity, JTBD, willingness to pay | 1-2 weeks | Free | 5-10 conversations with target persona; use "Mom Test" principles |
| **Concierge MVP** | Whether the persona will actually use a solution | 1-2 weeks | Time only | Manually deliver the service to 3-5 target users |
| **Survey (targeted)** | Quantitative pain severity, demographics, WTP | 3-5 days | $50-200 | Targeted survey in communities where the persona lives |
| **Competitor Review Mining** | Pain points, switching triggers, unmet needs | 1-2 days | Free | Systematic analysis of 50+ reviews of top 3 competitors |
| **Job Posting Analysis** | Role prevalence, skill requirements, pain proxies | 1 day | Free | Search job boards for the target role; analyze responsibilities and tools mentioned |

---

## Output Template

```markdown
## ICP Research Report

### Primary Persona: [Name]
[Full persona template filled in]

### Jobs-to-be-Done
| Job | Frequency | Importance | Satisfaction | Opportunity | Confidence |
|-----|-----------|-----------|-------------|-------------|------------|
| ... | ... | ... | ... | (Importance - Satisfaction) | H/M/L |

### Pain/Gain Map
- Top Pains: [Pain] — Severity: X/5, Category: [type], Evidence: [source], Confidence: H/M/L
- Top Gains: [Gain] — Type: [Required/Expected/Desired/Unexpected]

### Willingness to Pay
- Range: $X-$Y/month | Method: [how] | Confidence: H/M/L

### Pre-Mortem Hypothesis Check

| Hypothesis | Result | Evidence |
|-----------|--------|---------|
| [hypothesis 1] | Confirmed / Refuted / Untested | [evidence or gap] |

### Validation Status
- Sources: [count and types] | Confidence: H/M/L | Gap: [what]
- Recommended validation: [lean experiment if confidence is Low]
```
