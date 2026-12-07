# Value Proposition Reference

## Value Proposition Canvas

Adapted from Strategyzer. Two sides that must fit together.

### Customer Profile (Right Side)

Populated from ICP research. If you need the ICP framework, read [icp-framework.md](icp-framework.md).

| Element | Description | Source |
|---------|-------------|--------|
| **Customer Jobs** | Functional, emotional, social tasks | JTBD analysis |
| **Pains** | Frustrations, risks, obstacles | Pain mapping |
| **Gains** | Desired outcomes, benefits, aspirations | Gain mapping |

### Value Map (Left Side)

What the idea offers. Must map directly to the customer profile.

| Element | Description | Requirement |
|---------|-------------|------------|
| **Products & Services** | What you offer | List concrete features/capabilities |
| **Pain Relievers** | How you reduce specific pains | 1:1 mapping to customer pains |
| **Gain Creators** | How you create specific gains | 1:1 mapping to customer gains |

### Fit Assessment

| Fit Level | Description | Signal |
|-----------|-------------|--------|
| **Problem-Solution Fit** | Pain relievers address severity 4-5 pains | Pains matched >= 2 of top 3 |
| **No Fit** | Pain relievers miss the top pains | Top pains unaddressed |
| **Over-Engineered** | Gain creators address low-priority gains | Features without pain alignment |

### Canvas Template

```markdown
## Value Proposition Canvas

### Customer Profile

**Jobs:**
1. [Job from ICP research]
2. ...

**Pains (ranked by severity):**
1. [Pain — severity X/5]
2. ...

**Gains (ranked by priority):**
1. [Gain — type: Required/Expected/Desired]
2. ...

### Value Map

**Products & Services:**
1. [Feature/capability]
2. ...

**Pain Relievers:**
| Customer Pain | How We Relieve It | Strength (1-5) |
|--------------|-------------------|-----------------|
| [Pain 1] | [Mechanism] | X |

**Gain Creators:**
| Customer Gain | How We Create It | Strength (1-5) |
|--------------|-----------------|-----------------|
| [Gain 1] | [Mechanism] | X |

### Fit Score: X/10
[Justification based on coverage and strength]
```

---

## Positioning Statement

### Template

```
For [target customer]
who [statement of need / opportunity],
[product name] is a [product category]
that [key benefit / reason to buy].
Unlike [primary competitive alternative],
our product [primary differentiation].
```

### Rules

- **One sentence per line.** Each line answers one question.
- **"Unlike" must name a real competitor.** Not "unlike other tools" — name the specific top competitor.
- **"That" line must match the #1 pain.** Not the coolest feature — the most painful problem solved.
- **"Our product" line must be verifiable.** Not "is better" — state the specific difference.

### Examples

**Good:**
```
For SaaS product managers
who waste 5+ hours/week compiling metrics from scattered tools,
MetricsPulse is a real-time analytics dashboard
that auto-aggregates product metrics from all your data sources.
Unlike Amplitude,
our product requires zero event instrumentation — it reads directly from your database.
```

**Weak:**
```
For businesses
who need analytics,
DataTool is a data platform
that provides insights.
Unlike competitors,
our product is better and easier to use.
```

The weak version fails because: vague audience, generic need, undefined category, no specific benefit, unnamed competitor, unmeasurable differentiation.

---

## Differentiation Scoring

Rate the idea's differentiation against the top 3 competitors.

### Scoring Framework

For each competitor pair (idea vs. competitor):

| Dimension | Score (1-10) | Meaning |
|-----------|-------------|---------|
| **Feature Gap** | | Features we have that they lack |
| **Pain Alignment** | | How directly we address the #1 pain vs. them |
| **Price Positioning** | | Better value at our price point |
| **UX/Simplicity** | | Easier to adopt and use |
| **Speed to Value** | | Faster time from signup to first value |

### Differentiation Types

| Type | Sustainability | Example |
|------|---------------|---------|
| **Feature** | Low — easily copied | "We have dark mode" |
| **Experience** | Medium — hard to replicate well | "Setup takes 30 seconds vs. 2 hours" |
| **Data/Network** | High — grows with usage | "AI improves with each customer's data" |
| **Integration** | Medium — ecosystem lock-in | "Deep Salesforce native integration" |
| **Price** | Low — race to bottom | "50% cheaper" |
| **Focus** | Medium — if niche is defensible | "Built exclusively for veterinary clinics" |

Aim for differentiation types with Medium-High sustainability.

---

## Validation Checklist

Before finalizing the value proposition, verify:

- [ ] Pain relievers map to pains with severity >= 4
- [ ] At least one gain creator targets a Desired or Unexpected gain
- [ ] Positioning statement names a real competitor in "Unlike"
- [ ] Differentiation is verifiable (not subjective)
- [ ] Differentiation type has Medium+ sustainability
- [ ] Price positioning supported by willingness-to-pay data
- [ ] The proposition passes the "So what?" test

---

## Anti-Patterns

| Anti-Pattern | Problem | Fix |
|-------------|---------|-----|
| **Feature soup** | Listing features instead of benefits | Map each feature to a pain/gain |
| **Me-too positioning** | "Like X but better" | Find a unique axis |
| **Founder hallucination** | Based on what you want, not what customers need | Start from ICP pains |
| **Boiling the ocean** | Trying to serve everyone | Pick one persona, one job, one pain |
| **Premature scaling** | Enterprise value prop with zero customers | Match to current stage |
