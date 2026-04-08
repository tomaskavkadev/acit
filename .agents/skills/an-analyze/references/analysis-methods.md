# Analysis Methods Reference

Detailed methodology guidance for common analytical patterns. Referenced by the an-analyze skill during Phase 5 (Analyze).

---

## Statistical Significance Testing

For any comparison between groups or time periods, apply proper significance testing:

- **P-values**: Report p-values for all comparisons. Use p < 0.05 as the default threshold but state it explicitly. A p-value answers "how likely is this data if there is no real difference?"
- **Confidence intervals**: Always report 95% CIs alongside p-values. CIs convey both effect size and uncertainty. If the CI excludes zero, the result is significant at the stated level.
- **Effect size (Cohen's d)**: Report effect size for practical significance. Cohen's d = (mean1 - mean2) / pooled_SD. Interpretation: d < 0.2 = negligible, 0.2-0.5 = small, 0.5-0.8 = medium, > 0.8 = large. Statistical significance with negligible effect size means the result is real but unimportant.
- **Multiple comparisons**: When testing many segments or metrics, apply Bonferroni correction (divide alpha by number of tests) or Benjamini-Hochberg FDR control. State which correction was used.

---

## Cohort Analysis

Group users by a shared characteristic and track behavior over time:

- **Time-based cohorts**: Group by signup week/month. Track retention, revenue, or engagement across subsequent periods. Use to answer "are newer users better than older ones?"
- **Behavioral cohorts**: Group by an action taken (e.g., "users who completed onboarding" vs "users who did not"). Compare outcomes to identify causal candidates.
- **Acquisition cohorts**: Group by acquisition channel or campaign. Compare LTV, activation rate, and retention across sources to evaluate channel quality.
- Read the cohort table diagonally for recent performance, across rows for lifecycle patterns, down columns for improvement trends.

---

## Funnel Analysis

Measure conversion through sequential steps:

- **Drop-off identification**: Calculate step-to-step conversion rates. The step with the largest absolute drop-off is the biggest optimization opportunity. The step with the lowest relative conversion rate may indicate a hard blocker.
- **Conversion optimization**: Segment the funnel by user properties (device, plan, geography) to find segments that convert better or worse. Time the gaps between steps — long gaps suggest confusion, short gaps with low conversion suggest a hard blocker.
- **Micro-conversion tracking**: Break large steps into sub-steps. If "checkout" has 30% drop-off, decompose into address entry, payment selection, and confirmation to pinpoint friction.
- **Completion window**: Always bound funnels with a time window (e.g., 7 days). Without it, a user who views pricing in January and subscribes in June appears to convert, distorting rates.

---

## Retention Analysis

Measure whether users return and continue engaging:

- **D1/D7/D30 retention curves**: Plot the percentage of users who return on day 1, 7, and 30 after their first action. A healthy curve drops steeply then flattens — users who survive early churn tend to stick.
- **Churn prediction signals**: Monitor declining session frequency (>50% drop vs 4-week average), narrowing feature use (>40% reduction), session duration drops (>30% shorter), and billing page visits. Any combination of 2+ signals indicates high churn risk.
- **Engagement scoring**: Combine frequency (sessions/week), depth (features/session), breadth (distinct features), and recency (days since last session) into a 0-100 composite score. Weight by correlation with retention. Track median engagement score over time.
- **Benchmarks**: Compare against product category norms — SaaS B2B: D1 80-95%, D7 70-85%, D30 60-80%. E-commerce: D1 20-30%, D7 10-15%, D30 5-10%. Always compare against your own history first.

---

## Segmentation Analysis

Divide users into meaningful groups for targeted analysis:

- **RFM (Recency, Frequency, Monetary)**: Score each dimension 1-5 using quintiles. Recency = days since last action. Frequency = actions per period. Monetary = revenue or value proxy. Combine for labels: 555 = champion, 111 = hibernating. Identify segment sizes and target interventions.
- **Behavioral clustering**: Group users by usage patterns (power users = top 10% by volume, casual = active but low-frequency, at-risk = declining activity, dormant = no activity in dormancy window). Set thresholds from data distribution percentiles, not arbitrary numbers.
- **Segment validation**: Ensure segments are mutually exclusive and collectively exhaustive. Minimum ~30 users per segment for basic statistics, ~1000 for reliable funnel analysis. Compare the same metrics across all segments to find meaningful deviations.

---

## Causal Inference

Distinguish correlation from causation in observational data:

- **Correlation vs causation**: A correlation between feature use and retention does not mean the feature causes retention. Power users may adopt features because they are already engaged, not the other way around.
- **Confounding variables**: Identify variables that influence both the suspected cause and the outcome. Control for confounders by stratifying the analysis or using regression. Common confounders: signup date, acquisition channel, user demographics, plan tier.
- **Natural experiments**: Look for situations where an external event created quasi-random assignment (e.g., a feature rolled out to one geography before another, or a server outage affected some users but not others). Compare outcomes between affected and unaffected groups.
- **Techniques**: Use difference-in-differences (compare before/after for affected vs unaffected groups), propensity score matching (match treated and untreated users on observable characteristics), or instrumental variables when available. Always state assumptions and limitations.
