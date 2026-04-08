# Statistical Methods Reference

## Statistical Significance

### What It Means

A result is statistically significant when the observed difference is unlikely to have occurred by chance alone, given the null hypothesis (no true difference). Significance does not imply practical importance.

### Key Terms

| Term | Definition |
|------|-----------|
| Null hypothesis (H0) | No difference between control and treatment |
| Alternative hypothesis (H1) | There is a difference |
| Type I error (false positive) | Rejecting H0 when it is true |
| Type II error (false negative) | Failing to reject H0 when H1 is true |
| Alpha | Probability of Type I error (typically 0.05) |
| Power (1 - beta) | Probability of detecting a true effect (typically 0.80) |

---

## P-Values

### Definition

The p-value is the probability of observing a result at least as extreme as the one measured, assuming the null hypothesis is true.

### Interpretation

- p < 0.05 does NOT mean "95% chance the treatment works"
- p < 0.05 means "if there were truly no effect, we would see data this extreme less than 5% of the time"
- A small p-value is evidence against H0, not evidence for a specific effect size

### Common Misinterpretations

| Misconception | Reality |
|---------------|---------|
| "p = 0.03 means 3% chance of no effect" | p is about data probability, not hypothesis probability |
| "p = 0.06 means no effect" | Failure to reject H0 is not evidence of H0 |
| "p < 0.001 means a large effect" | p-values conflate effect size and sample size |
| "Significant = important" | Statistical and practical significance differ |

---

## Confidence Intervals

### Why They Matter More Than P-Values

Confidence intervals convey both the estimated effect size and the uncertainty around it. A 95% CI means: if the experiment were repeated many times, 95% of computed intervals would contain the true effect.

### Interpretation Guide

| CI Result | Interpretation |
|-----------|---------------|
| CI excludes 0, positive | Statistically significant positive effect |
| CI excludes 0, negative | Statistically significant negative effect |
| CI includes 0 | Not statistically significant |
| CI narrow, excludes 0 | Precise estimate, high confidence |
| CI wide, excludes 0 | Significant but imprecise; consider more data |
| CI narrow, includes 0 | Precise null; the effect is likely small |

### Practical Use

Always report the confidence interval alongside the p-value. Stakeholders care about "how much?" not just "is it real?"

### Effect Size (Cohen's d)

Report effect sizes alongside p-values and CIs for practical significance:

| Cohen's d | Interpretation | Example |
|-----------|---------------|---------|
| < 0.2 | Negligible | Statistically significant but too small to matter in practice |
| 0.2 - 0.5 | Small | Detectable with careful measurement; may matter at scale |
| 0.5 - 0.8 | Medium | Noticeable in practice; typically worth pursuing |
| > 0.8 | Large | Obvious effect; strong evidence for shipping the change |

**Formula**: `d = (mean_treatment - mean_control) / pooled_standard_deviation`

**When to report**: Always. A p < 0.001 with d = 0.05 means the effect is real but trivial. A p = 0.04 with d = 0.7 means the effect is both real and meaningful.

---

## Bayesian vs Frequentist

### Frequentist (Classical)

- **Question answered**: "How likely is this data if H0 is true?"
- **Output**: p-value, confidence interval
- **Requires**: Fixed sample size, pre-registered analysis
- **Strength**: Well-understood, widely accepted, rigorous error control
- **Weakness**: Cannot quantify probability of hypotheses; awkward interpretation

### Bayesian

- **Question answered**: "Given this data, how likely is each hypothesis?"
- **Output**: Posterior distribution, credible interval, probability of superiority
- **Requires**: Prior distribution specification
- **Strength**: Natural interpretation ("82% probability treatment is better"), supports continuous monitoring
- **Weakness**: Prior selection is subjective; computationally heavier; less standardized

### When to Use Which

| Scenario | Recommended | Rationale |
|----------|-------------|-----------|
| Standard A/B test, fixed duration | Frequentist | Well-established, most platforms support it by default |
| Need to communicate probability to non-technical stakeholders | Bayesian | "82% chance of improvement" is clearer than "p = 0.03" |
| Want to monitor continuously and stop early | Bayesian | No peeking problem; posterior is always valid |
| Regulatory or audit context | Frequentist | Industry standard, easier to defend |
| Small sample, strong prior knowledge | Bayesian | Priors incorporate existing knowledge; improves estimates |
| Multiple concurrent experiments with shared infrastructure | Frequentist | Simpler to implement in experiment platforms |
| Personalization / recommendation optimization | Bayesian (bandit) | Thompson sampling naturally balances exploration/exploitation |

### Bayesian Tooling

| Tool | Language | Best For |
|------|----------|----------|
| PyMC | Python | Full Bayesian modeling, custom priors, MCMC sampling |
| Stan / CmdStan | Multi-language | High-performance inference, complex models |
| VWO Bayesian mode | Web platform | No-code Bayesian A/B testing |
| Optimizely Stats Engine | Web platform | Always-valid inference, continuous monitoring |
| scipy.stats | Python | Quick frequentist tests, basic Bayesian computations |

---

<experiment_phase>

## Sequential Testing

### The Peeking Problem

Checking experiment results before the planned sample size is reached inflates the false positive rate. If you peek at significance after every 100 users, the actual Type I error rate can be 20-30% instead of the intended 5%.

### Why It Happens

Each peek is an implicit hypothesis test. More tests = more chances for a false positive. The data can fluctuate wildly in early stages, producing temporary "significant" results that regress.

### Solutions

| Method | How It Works | Trade-off |
|--------|-------------|-----------|
| Fixed-horizon | Do not look until planned sample size | Slowest, simplest |
| Sequential testing | Adjust alpha at each look (O'Brien-Fleming, Pocock) | Slightly larger sample |
| Alpha spending | Allocate total alpha across planned interim analyses | Requires pre-planned schedule |
| Group sequential | Pre-defined checkpoints with adjusted boundaries | Good balance of rigor and speed |
| Always-valid p-values | Use mixture sequential probability ratio test (mSPRT) | Allows continuous monitoring |
| Bayesian monitoring | Track posterior probability; no alpha inflation | Requires prior specification |

### Early Stopping Rules

#### O'Brien-Fleming Boundaries

Conservative early, permissive late. Alpha allocated as:

| Look | Cumulative Data | Z-boundary | Approximate p-threshold |
|------|----------------|------------|------------------------|
| 1 | 25% | 4.05 | 0.00005 |
| 2 | 50% | 2.86 | 0.004 |
| 3 | 75% | 2.34 | 0.019 |
| 4 | 100% | 2.02 | 0.043 |

**Best for**: Standard A/B tests where early stopping is permitted but false positives must be controlled tightly.

#### Pocock Boundaries

Constant boundary at each look:

| Look | Z-boundary | Approximate p-threshold |
|------|------------|------------------------|
| Any (4 looks) | 2.36 | 0.018 |

**Best for**: When equal stopping probability at each look is desired. Slightly less power than O'Brien-Fleming.

### Alpha Spending Functions

Lan-DeMets alpha spending allows arbitrary look times (not just pre-planned checkpoints):

- Define an alpha spending function that increases from 0 to alpha as data accumulates
- At each look, compute the incremental alpha available
- Test using the incremental alpha as the significance threshold
- Total alpha across all looks = 0.05 (or chosen level)

### Always-Valid P-Values (mSPRT)

For truly continuous monitoring:

- Mixture sequential probability ratio test produces p-values valid at any stopping time
- No pre-planning of look times needed
- Trade-off: slightly less power than fixed-horizon tests (typically 15-20% larger sample needed)
- Used by Optimizely's Stats Engine and similar platforms

### Practical Rule

If you will peek, plan for it. Use sequential testing boundaries or Bayesian methods. Never use a fixed-horizon analysis on data you monitored continuously.

</experiment_phase>

---

## Common Pitfalls

### 1. Multiple Comparisons

Testing many metrics or segments without correction inflates false positives.

**Fix**: Use Bonferroni correction (conservative) or Benjamini-Hochberg (FDR control). Pre-register primary, secondary, and exploratory metrics.

### 2. Simpson's Paradox

A trend that appears in aggregate disappears or reverses in subgroups.

**Fix**: Check for sample ratio mismatch across segments. Stratify analysis by key dimensions.

### 3. Survivorship Bias

Analyzing only users who completed the funnel, ignoring dropoffs.

**Fix**: Use intention-to-treat analysis — include all assigned users regardless of completion.

### 4. Network Effects

Treatment users influence control users (e.g., social features, marketplace dynamics).

**Fix**: Use cluster randomization (geographic, team-based) or switchback designs.

### 5. Novelty and Primacy Effects

Users react to change itself, not the treatment value.

**Fix**: Exclude the first 1-2 days from analysis, or run long enough for effects to stabilize. Compare new-user vs returning-user segments.

### 6. Sample Ratio Mismatch (SRM)

Unequal assignment between groups (e.g., 51/49 instead of 50/50) signals a bug.

**Fix**: Run a chi-squared test on group sizes before analyzing results. If SRM is detected, investigate the cause before trusting any results.

### 7. Underpowered Experiments

Running with too few users to detect the expected effect.

**Fix**: Calculate sample size before launch. If traffic is insufficient, increase the MDE threshold, extend duration, or find a higher-traffic surface.

### 8. Post-Hoc Rationalization

Finding a significant subgroup after the fact and claiming it was the hypothesis.

**Fix**: Pre-register all analyses. Label post-hoc findings as exploratory, requiring independent replication.

---

## Decision Framework

After the experiment concludes, use this matrix:

| Primary Metric | Guardrails | Decision |
|---------------|------------|----------|
| Significant positive | All clear | Ship |
| Significant positive | One+ degraded | Investigate; fix guardrail issue, re-run |
| Not significant | All clear | Likely no meaningful effect; kill or iterate |
| Not significant | One+ degraded | Kill |
| Significant negative | Any | Kill |

Always pair the statistical decision with a practical significance check: is the observed effect large enough to matter to the business?

### Extended Decision Matrix with Bayesian Outcomes

When using Bayesian analysis, the decision framework extends:

| Probability of Superiority | Guardrails | Decision |
|---------------------------|------------|----------|
| >95% treatment is better | All clear | Ship with high confidence |
| 80-95% treatment is better | All clear | Ship if business urgency warrants; otherwise run longer |
| 50-80% either direction | All clear | Run longer or accept that effect is near zero |
| >80% treatment is worse | Any | Kill |
| Any | One+ degraded | Investigate guardrail; consider killing |
