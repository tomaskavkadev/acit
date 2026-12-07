# Sensitivity Analysis Reference

Patterns for tornado diagrams, Monte Carlo simulations, and scenario tables used in Phase 5 of the financial model.

---

## One-Variable Sensitivity Tables

Test the impact of changing one variable while holding all others at base case:

### Format

| [Variable Name] | LTV | LTV:CAC | Runway (months) | Break-Even Month |
|-----------------|-----|---------|-----------------|------------------|
| Low value | $X | X:1 | X | Month X |
| Base value | $X | X:1 | X | Month X |
| High value | $X | X:1 | X | Month X |

### Standard Variables to Test

| Variable | Test Range | Why It Matters |
|----------|-----------|----------------|
| Churn rate | +/- 50% of base | Directly impacts LTV and revenue compounding |
| CAC | +/- 30% of base | Impacts payback period and cash efficiency |
| Monthly growth rate | +/- 40% of base | Compounds over projection horizon |
| ARPU | +/- 20% of base | Affects revenue, LTV, and break-even |
| Gross margin | +/- 10pp of base | Impacts unit economics and cash flow |
| Hiring pace | +/- 2 hires per quarter | Step function impact on burn rate |

Run one-variable sensitivity for all variables listed in the acceptance criteria. Present as a table per variable.

---

## Tornado Diagrams

A tornado diagram ranks variables by their impact on a single key outcome (e.g., runway, revenue at month 18, or break-even month). The widest bar indicates the highest-impact variable.

### How to Build

1. **Select the target metric** — typically runway or cumulative revenue at projection horizon
2. **For each input variable**, calculate the target metric at the low and high bounds while holding all other variables at base
3. **Compute the swing** — difference between the high-bound result and the low-bound result
4. **Sort by swing magnitude** — widest swing on top

### Presentation Format

```
## Tornado Diagram: Impact on Runway (months)

Variable              Impact Range
                      -6  -4  -2  base  +2  +4  +6
Monthly growth rate   |======|base|================|     swing: 10.2 months
Churn rate            |============|base|==========|     swing: 8.7 months
CAC                   |========|base|========|           swing: 6.4 months
ARPU                  |======|base|======|               swing: 5.1 months
Gross margin          |====|base|====|                   swing: 3.2 months
Hiring pace           |==|base|====|                     swing: 2.8 months
```

### Interpretation Guidance

- **Top 1-2 variables**: These drive the model. Scenario planning and risk mitigation should focus here.
- **Middle variables**: Monitor but do not over-optimize.
- **Bottom variables**: Low impact — deprioritize unless they correlate with top variables.

Always present the tornado diagram alongside the recommendation: "Focus scenario planning on [top 2 variables]."

---

## Monte Carlo Basics

Monte Carlo simulation runs the model hundreds of times with randomized inputs to produce a probability distribution of outcomes. Use when the AC wants to understand the range of possible outcomes rather than just 3 scenarios.

### When to Use

- AC explicitly requests probabilistic analysis
- Key variables have high uncertainty (e.g., new market, unproven channel)
- Fundraising narrative needs to demonstrate risk awareness

### Simplified Approach (No Code Required)

Since this skill produces analysis documents (not code), approximate Monte Carlo results using a structured 5-scenario expansion:

| Scenario | Growth Rate | Churn | CAC | ARPU | Probability Weight |
|----------|-------------|-------|-----|------|--------------------|
| Very Bear | P10 value | P90 value | P90 value | P10 value | 10% |
| Bear | P25 value | P75 value | P75 value | P25 value | 20% |
| Base | P50 value | P50 value | P50 value | P50 value | 40% |
| Bull | P75 value | P25 value | P25 value | P75 value | 20% |
| Very Bull | P90 value | P10 value | P10 value | P90 value | 10% |

**Percentile definitions:**
- P10 = pessimistic (only 10% chance of being worse)
- P25 = below average
- P50 = median / most likely
- P75 = above average
- P90 = optimistic (only 10% chance of being better)

### Output Format

```
## Probability-Weighted Outcomes

| Metric | P10 | P25 | P50 (Base) | P75 | P90 |
|--------|-----|-----|------------|-----|-----|
| Revenue (Month 18) | $X | $X | $X | $X | $X |
| Runway (months) | X | X | X | X | X |
| Break-Even Month | X | X | X | X | X |
| Cash Position (Month 18) | $X | $X | $X | $X | $X |

Expected Value (probability-weighted): $X revenue, X months runway
```

### Correlation Warning

In reality, variables correlate (high growth often comes with high CAC). When presenting Monte Carlo-style results, note which variables are assumed independent vs. correlated, and flag any unrealistic combinations (e.g., very high growth + very low CAC simultaneously).

---

## Scenario Tables

### Standard 3-Scenario Table

The default scenario framework from [financial-projections.md](financial-projections.md):

| Variable | Bear | Base | Bull |
|----------|------|------|------|
| Monthly growth rate | X% | Y% | Z% |
| Churn rate | X% | Y% | Z% |
| CAC | $X | $Y | $Z |
| Conversion rate | X% | Y% | Z% |
| ARPU | $X | $Y | $Z |

### Expanded Scenario Table (for Sensitivity)

Cross two key variables to create a matrix:

```
## Revenue at Month 18: Growth Rate x Churn Rate

                  Churn 2%    Churn 3%    Churn 4%    Churn 5%
Growth 5%/mo      $X          $X          $X          $X
Growth 8%/mo      $X          $X          $X          $X
Growth 10%/mo     $X          $X          $X          $X
Growth 15%/mo     $X          $X          $X          $X
```

### Which Scenario Table to Use

| Situation | Recommended Approach |
|-----------|---------------------|
| Standard model | 3-scenario table (bear/base/bull) |
| AC wants deeper analysis | Add tornado diagram + expanded 2-variable matrix |
| High uncertainty / fundraising | Full 5-scenario Monte Carlo approximation |
| Quick sensitivity check | One-variable tables for top 3 variables only |

Always start with the standard 3-scenario table. Layer additional analysis only when the acceptance criteria (Phase 2) require it.
