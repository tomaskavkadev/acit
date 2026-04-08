# Experiment Design Reference

## Hypothesis Formulation

### Structure

A testable hypothesis has four components:

1. **Independent variable (IV)** — the change you control
2. **Dependent variable (DV)** — the metric you measure
3. **Direction** — increase, decrease, or maintain
4. **Magnitude** — minimum detectable effect (MDE)

### Template

> Changing [IV] will [increase/decrease] [DV] by at least [X%] because [rationale].

### Quality Checklist

- Falsifiable — there exists an outcome that disproves it
- Specific — one IV, one primary DV
- Measurable — the DV has a reliable measurement method
- Bounded — the MDE is defined and business-relevant
- Rational — the "because" clause has logical or empirical support

### Common Pitfalls

- Hypothesis too vague ("improve user experience")
- Multiple IVs bundled ("new design AND new copy")
- No MDE defined (any effect counts as success)
- Circular reasoning ("users prefer X because X is better")

---

## Control/Treatment Design

### Experiment Types

| Type | When to Use | Complexity |
|------|-------------|------------|
| A/B test | Single change, binary comparison | Low |
| A/B/n test | Multiple variants of one change | Medium |
| Factorial | Multiple independent changes | High |
| Multivariate | Interaction effects matter | High |
| Switchback | Time-based randomization (marketplaces) | High |
| Bandit | Optimize during experiment (use rarely) | Medium |

### Randomization Units

| Unit | Pros | Cons |
|------|------|------|
| User | Consistent experience, clean attribution | Slower to reach sample size |
| Session | Faster, avoids carryover | Same user sees both variants |
| Device | Good for anonymous users | Multi-device users split |
| Cluster (geo, team) | Avoids network effects | Fewer units, less power |

Choose the unit that matches your inference goal. User-level is the default unless there is a specific reason to deviate.

### Allocation Strategy

- **50/50 split** — maximum statistical power, use for most experiments
- **Unequal split (90/10, 80/20)** — when risk is high or treatment is costly
- **Ramp-up** — start at 5%, increase to 50% over days; good for risk mitigation
- **Sticky assignment** — hash(user_id + experiment_id) ensures deterministic, consistent assignment

### Confounding Variables

Identify and mitigate:

| Threat | Mitigation |
|--------|------------|
| Selection bias | Randomization + pre-experiment balance check |
| Novelty effect | Exclude first 24-48h or run long enough for it to decay |
| Instrumentation | A/A test before launch to validate logging |
| History | Control group captures external events equally |
| Interaction effects | Mutual exclusion or layer-based experiment framework |

---

<experiment_phase>

## Multi-Armed Bandit Approaches

### When to Use Bandit vs A/B Test

| Criterion | A/B Test | Bandit |
|-----------|----------|--------|
| **Goal** | Measure effect size with confidence | Minimize regret (maximize total reward) |
| **Duration** | Fixed, pre-calculated | Ongoing or until convergence |
| **Allocation** | Fixed 50/50 (or other ratio) | Dynamic, shifts traffic to winner |
| **Statistical rigor** | High — clean causal inference | Lower — optimizes for performance, not measurement |
| **Best for** | Feature launches, design changes, pricing tests | Headline testing, ad creative, recommendation ranking |
| **Avoid when** | You need to optimize during the test | You need precise effect size estimates |

### Thompson Sampling

The most common bandit algorithm for product experiments:

1. Model each variant's conversion rate as a Beta distribution: Beta(successes + 1, failures + 1)
2. At each allocation decision, sample from each variant's Beta distribution
3. Show the variant whose sample is highest
4. Update the distribution with the observed outcome

**Advantages**: Naturally balances exploration and exploitation; converges to the best variant; handles multiple variants well.

**Disadvantages**: Harder to compute confidence intervals; cannot easily answer "by how much is variant A better?"

### UCB (Upper Confidence Bound) Algorithms

Select the variant with the highest upper confidence bound on its estimated reward:

```
UCB_score = estimated_mean + c * sqrt(ln(total_trials) / variant_trials)
```

Where `c` controls exploration (higher = more exploration). Typically c = 2 for UCB1.

**Advantages**: Deterministic (no random sampling); theoretical regret bounds; easier to implement.

**Disadvantages**: Can be slower to converge than Thompson sampling; less natural for multiple objectives.

### Hybrid A/B-to-Bandit Approach

1. Run a standard A/B test for weeks 1-2 to collect clean baseline data
2. Compute effect sizes and confidence intervals from the A/B phase
3. If no clear winner, switch to Thompson sampling to accelerate convergence
4. Document the transition point in the analysis

</experiment_phase>

---

## Sample Size Calculation

### Inputs Required

1. **Baseline rate** (current conversion rate, metric mean)
2. **MDE** (minimum detectable effect, absolute or relative)
3. **Power** (probability of detecting a true effect; default 80%)
4. **Significance level** (alpha; default 5%, two-tailed)
5. **Variance** (standard deviation for continuous metrics)

### Formula: Proportions (Conversion Rate)

For a two-sample test of proportions with equal allocation:

```
n = (Z_{alpha/2} + Z_{beta})^2 * (p1*(1-p1) + p2*(1-p2)) / (p2 - p1)^2
```

Where:
- `p1` = baseline rate
- `p2` = baseline + MDE
- `Z_{alpha/2}` = 1.96 for alpha = 0.05
- `Z_{beta}` = 0.84 for power = 0.80

### Formula: Continuous Metrics (Revenue, Time)

```
n = (Z_{alpha/2} + Z_{beta})^2 * 2 * sigma^2 / delta^2
```

Where:
- `sigma` = pooled standard deviation
- `delta` = minimum detectable difference in means

### Adjustments

| Factor | Adjustment |
|--------|------------|
| Unequal allocation (k:1) | Multiply by `(1+k)^2 / (4k)` |
| Multiple comparisons | Bonferroni: divide alpha by number of comparisons |
| Clustering | Multiply by design effect `1 + (m-1)*ICC` |
| Dropout / attrition | Inflate by `1 / (1 - dropout_rate)` |

### Rules of Thumb

- If baseline is 5% and MDE is 1pp: ~3,800 per group
- If baseline is 50% and MDE is 2pp: ~4,900 per group
- Doubling the sample halves the detectable effect size (squared relationship)

<experiment_phase>

### MDE Selection Guide

Choosing the right MDE is a business decision, not just a statistical one:

| MDE Approach | Method | When to Use |
|-------------|--------|-------------|
| **Business threshold** | "What is the smallest improvement worth shipping?" | Default approach — ask product/business stakeholders |
| **Cost-based** | "What improvement would pay for the engineering cost within 6 months?" | When ROI justification is needed |
| **Traffic-constrained** | "What can we detect given our traffic in 4 weeks?" | When traffic is limited and timeline is fixed |
| **Historical** | "What lift did similar changes produce?" | When prior experiment data is available |

**Anti-pattern**: Setting MDE = 0.1% because "we want to detect any effect." This produces impractically large sample sizes. If a 0.1% lift would not change your decision, it is not a useful MDE.

</experiment_phase>

---

## Guardrail Metrics

### Framework

Guardrails protect the business from harm while the experiment runs.

| Category | Example Metrics |
|----------|----------------|
| Reliability | Error rate, latency p99, crash rate |
| Revenue | Revenue per user, transaction volume |
| Engagement | Session length, retention, return rate |
| Support | Ticket volume, escalation rate |

### Setting Thresholds

- Use historical data to establish baseline and natural variance
- Set thresholds at baseline + 2-3 standard deviations
- For critical metrics (revenue, errors): tighter thresholds
- For secondary metrics: wider thresholds with monitoring

### Kill Criteria

Define conditions for immediate experiment shutdown:

1. Any guardrail metric breaches its threshold for 2+ consecutive measurement periods
2. Statistically significant negative impact on a guardrail at p < 0.01
3. User-reported critical issues attributed to the treatment

---

## Duration Estimation

### Minimum Duration

```
days = ceil(sample_size_per_group * num_groups / daily_eligible_traffic)
```

Round up to complete weeks to capture day-of-week effects.

### Additional Considerations

| Factor | Impact on Duration |
|--------|-------------------|
| Day-of-week effects | Round up to full weeks |
| Seasonality | Avoid major holidays; or run long enough to average out |
| Novelty / primacy effect | Add 1-2 weeks for effect stabilization |
| Ramp-up period | Add ramp days to the experiment duration |
| Low traffic | Consider reducing allocation to other experiments |

### Practical Limits

- Minimum: 1 full week (7 days) — captures weekly cycles
- Typical: 2-4 weeks — balances power with speed
- Maximum: 6-8 weeks — beyond this, external factors dominate
- If required duration exceeds 8 weeks, reconsider the MDE or find higher-traffic surfaces

---

<experiment_phase>

## Interaction Effects

### When Experiments Interfere

Two experiments interact when they modify the same user experience or affect the same metric. Interaction effects can:

- **Amplify**: Both experiments increase conversion, and together the effect is greater than the sum
- **Cancel**: One experiment's positive effect is negated by the other
- **Distort**: The measured effect of experiment A depends on whether the user is also in experiment B

### Detection Methods

1. **Pre-experiment**: Check the experiment registry for overlapping experiments on the same surface, flow, or primary metric
2. **During experiment**: Compare the primary metric for users in experiment A who are also in experiment B vs those who are not
3. **Post-experiment**: Run a 2x2 factorial analysis (in A and in B, in A not B, not in A in B, neither) to measure the interaction term

### Mitigation Strategies

| Strategy | How It Works | Trade-off |
|----------|-------------|-----------|
| **Layer-based isolation** | Each user is in at most one experiment per layer; layers = independent surfaces | Limits concurrent experiment capacity per surface |
| **Mutual exclusion** | Experiments on the same surface are mutually exclusive | Reduces traffic available for each experiment |
| **Holdout group** | 5-10% of traffic sees no experiments; compare holdout vs experimented population | Reduces total experiment traffic by 5-10% |
| **Sequential scheduling** | Run experiments one after another, not concurrently | Slower experimentation velocity |
| **Interaction monitoring** | Run concurrently but monitor for interaction effects; flag and investigate | Risk of distorted results if interactions go undetected |

### Holdout Group Design

Reserve a persistent holdout group for measuring cumulative experiment effects:

- Size: 5-10% of total traffic
- Assignment: Sticky (hash-based) so the same users stay in holdout
- Duration: Maintain for 3-6 months minimum, then refresh
- Measurement: Compare holdout group metrics against the experimented population quarterly to detect cumulative experiment effects

</experiment_phase>
