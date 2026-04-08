# Analytical SQL Patterns

Proven SQL patterns for common analytical tasks. Each pattern includes the structure, an example, and notes on when to use it.

## 1. CTE Foundation

Common Table Expressions make complex queries readable and composable. Use them as the backbone for every analytical query.

```sql
WITH filtered_events AS (
    SELECT user_id, event_type, created_at
    FROM events
    WHERE created_at BETWEEN '2025-01-01' AND '2025-12-31'
      AND event_type IN ('purchase', 'refund')
),
daily_summary AS (
    SELECT
        DATE(created_at) AS day,
        event_type,
        COUNT(*) AS event_count,
        COUNT(DISTINCT user_id) AS unique_users
    FROM filtered_events
    GROUP BY 1, 2
)
SELECT * FROM daily_summary ORDER BY day, event_type;
```

**When to use:** Every query with more than one logical step. Name each CTE after the transformation it performs.

## 2. Cohort Analysis

Group users by a shared starting event (signup date, first purchase) and track their behavior over time.

<analysis_method>

### Time-Based Cohorts

Group by when users performed their first action. Most common for retention and LTV analysis.

```sql
WITH user_cohort AS (
    SELECT
        user_id,
        DATE_TRUNC('month', MIN(created_at)) AS cohort_month
    FROM orders
    GROUP BY user_id
),
activity AS (
    SELECT
        uc.cohort_month,
        DATE_TRUNC('month', o.created_at) AS activity_month,
        COUNT(DISTINCT o.user_id) AS active_users
    FROM orders o
    JOIN user_cohort uc ON o.user_id = uc.user_id
    GROUP BY 1, 2
),
cohort_size AS (
    SELECT cohort_month, COUNT(DISTINCT user_id) AS size
    FROM user_cohort
    GROUP BY 1
)
SELECT
    a.cohort_month,
    EXTRACT(MONTH FROM AGE(a.activity_month, a.cohort_month)) AS months_since_join,
    a.active_users,
    cs.size AS cohort_size,
    ROUND(100.0 * a.active_users / cs.size, 1) AS retention_pct
FROM activity a
JOIN cohort_size cs ON a.cohort_month = cs.cohort_month
ORDER BY a.cohort_month, months_since_join;
```

**When to use:** Understanding how user behavior evolves after a defining event. Essential for retention, LTV, and engagement analysis.

### Behavioral Cohorts

Group users by an action they took (or did not take), then compare outcomes.

```sql
WITH user_behavior AS (
    SELECT
        user_id,
        MAX(CASE WHEN event_type = 'completed_onboarding' THEN 1 ELSE 0 END) AS completed_onboarding,
        MAX(CASE WHEN event_type = 'invited_teammate' THEN 1 ELSE 0 END) AS invited_teammate
    FROM events
    WHERE created_at BETWEEN '2025-01-01' AND '2025-03-31'
    GROUP BY user_id
),
retention AS (
    SELECT
        ub.user_id,
        ub.completed_onboarding,
        ub.invited_teammate,
        MAX(CASE WHEN e.created_at >= '2025-04-01' AND e.created_at < '2025-05-01' THEN 1 ELSE 0 END) AS retained_month2
    FROM user_behavior ub
    LEFT JOIN events e ON ub.user_id = e.user_id AND e.event_type = 'session_started'
    GROUP BY ub.user_id, ub.completed_onboarding, ub.invited_teammate
)
SELECT
    completed_onboarding,
    invited_teammate,
    COUNT(*) AS users,
    SUM(retained_month2) AS retained,
    ROUND(100.0 * SUM(retained_month2) / COUNT(*), 1) AS retention_pct
FROM retention
GROUP BY completed_onboarding, invited_teammate
ORDER BY retention_pct DESC;
```

**When to use:** Identifying which early behaviors predict long-term retention. Compare retention rates between cohorts to find activation candidates.

### Acquisition Cohorts

Group users by how they arrived (channel, campaign, referrer) and compare downstream metrics.

```sql
WITH user_acquisition AS (
    SELECT
        user_id,
        COALESCE(utm_source, referrer_domain, 'direct') AS acquisition_channel,
        MIN(created_at) AS signup_date
    FROM users
    GROUP BY user_id, COALESCE(utm_source, referrer_domain, 'direct')
),
cohort_metrics AS (
    SELECT
        ua.acquisition_channel,
        COUNT(DISTINCT ua.user_id) AS users,
        COUNT(DISTINCT CASE WHEN o.created_at IS NOT NULL THEN ua.user_id END) AS purchasers,
        SUM(COALESCE(o.total, 0)) AS total_revenue,
        AVG(EXTRACT(EPOCH FROM MIN(o.created_at) - ua.signup_date) / 86400) AS avg_days_to_first_purchase
    FROM user_acquisition ua
    LEFT JOIN orders o ON ua.user_id = o.user_id
    GROUP BY ua.acquisition_channel
)
SELECT
    acquisition_channel,
    users,
    purchasers,
    ROUND(100.0 * purchasers / NULLIF(users, 0), 1) AS conversion_rate,
    ROUND(total_revenue / NULLIF(users, 0), 2) AS revenue_per_user,
    ROUND(avg_days_to_first_purchase, 1) AS avg_days_to_purchase
FROM cohort_metrics
ORDER BY revenue_per_user DESC;
```

**When to use:** Evaluating acquisition channel quality. Helps answer "which channels bring users who actually convert and generate revenue?"

</analysis_method>

## 3. Funnel Analysis

Track conversion through a sequence of ordered steps.

<analysis_method>

### Standard Funnel

```sql
WITH step1 AS (
    SELECT DISTINCT user_id
    FROM events WHERE event_type = 'page_view' AND page = '/pricing'
),
step2 AS (
    SELECT DISTINCT e.user_id
    FROM events e
    JOIN step1 s ON e.user_id = s.user_id
    WHERE e.event_type = 'click' AND e.element = 'start_trial'
),
step3 AS (
    SELECT DISTINCT e.user_id
    FROM events e
    JOIN step2 s ON e.user_id = s.user_id
    WHERE e.event_type = 'trial_started'
),
step4 AS (
    SELECT DISTINCT e.user_id
    FROM events e
    JOIN step3 s ON e.user_id = s.user_id
    WHERE e.event_type = 'subscription_created'
)
SELECT
    'Pricing page'    AS step, COUNT(*) AS users, 100.0 AS pct FROM step1
UNION ALL SELECT
    'Click trial'     AS step, COUNT(*), ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM step1), 1) FROM step2
UNION ALL SELECT
    'Trial started'   AS step, COUNT(*), ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM step1), 1) FROM step3
UNION ALL SELECT
    'Subscribed'      AS step, COUNT(*), ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM step1), 1) FROM step4;
```

**When to use:** Measuring drop-off between sequential steps. Adjust join conditions if steps must occur in chronological order.

### Funnel with Drop-Off Identification

Identify what users do instead of completing the next step:

```sql
WITH funnel_users AS (
    -- Users who completed step 2 but NOT step 3
    SELECT s2.user_id
    FROM step2 s2
    LEFT JOIN step3 s3 ON s2.user_id = s3.user_id
    WHERE s3.user_id IS NULL
),
exit_actions AS (
    SELECT
        e.event_type,
        COUNT(DISTINCT e.user_id) AS users,
        ROUND(100.0 * COUNT(DISTINCT e.user_id) / (SELECT COUNT(*) FROM funnel_users), 1) AS pct
    FROM events e
    JOIN funnel_users fu ON e.user_id = fu.user_id
    WHERE e.created_at BETWEEN :funnel_start AND :funnel_end
    GROUP BY e.event_type
    ORDER BY users DESC
    LIMIT 10
)
SELECT * FROM exit_actions;
```

**When to use:** After identifying the highest drop-off step in a funnel, use this to understand what users did instead. Reveals alternative paths and potential friction points.

### Micro-Conversion Tracking

Break large funnel steps into sub-steps to pinpoint friction:

```sql
WITH checkout_substeps AS (
    SELECT
        user_id,
        MAX(CASE WHEN event_type = 'checkout_started' THEN 1 ELSE 0 END) AS started,
        MAX(CASE WHEN event_type = 'address_entered' THEN 1 ELSE 0 END) AS address,
        MAX(CASE WHEN event_type = 'payment_selected' THEN 1 ELSE 0 END) AS payment,
        MAX(CASE WHEN event_type = 'order_reviewed' THEN 1 ELSE 0 END) AS reviewed,
        MAX(CASE WHEN event_type = 'order_completed' THEN 1 ELSE 0 END) AS completed
    FROM events
    WHERE created_at BETWEEN :start AND :end
    GROUP BY user_id
)
SELECT
    'Started' AS step, SUM(started) AS users, 100.0 AS pct
FROM checkout_substeps WHERE started = 1
UNION ALL SELECT 'Address', SUM(address),
    ROUND(100.0 * SUM(address) / NULLIF(SUM(started), 0), 1)
FROM checkout_substeps WHERE started = 1
UNION ALL SELECT 'Payment', SUM(payment),
    ROUND(100.0 * SUM(payment) / NULLIF(SUM(started), 0), 1)
FROM checkout_substeps WHERE started = 1
UNION ALL SELECT 'Reviewed', SUM(reviewed),
    ROUND(100.0 * SUM(reviewed) / NULLIF(SUM(started), 0), 1)
FROM checkout_substeps WHERE started = 1
UNION ALL SELECT 'Completed', SUM(completed),
    ROUND(100.0 * SUM(completed) / NULLIF(SUM(started), 0), 1)
FROM checkout_substeps WHERE started = 1;
```

**When to use:** When a funnel step has >20% drop-off and you need to decompose it into sub-steps to find the exact friction point.

</analysis_method>

## 4. Retention Query (N-day)

<analysis_method>

### D1/D7/D30 Retention

Measure what fraction of users return N days after their first action.

```sql
WITH first_visit AS (
    SELECT user_id, MIN(DATE(created_at)) AS first_day
    FROM events
    GROUP BY user_id
),
return_visits AS (
    SELECT
        fv.user_id,
        fv.first_day,
        DATE(e.created_at) AS visit_day,
        DATE(e.created_at) - fv.first_day AS days_since_first
    FROM events e
    JOIN first_visit fv ON e.user_id = fv.user_id
    WHERE DATE(e.created_at) > fv.first_day
)
SELECT
    days_since_first,
    COUNT(DISTINCT user_id) AS returning_users,
    ROUND(100.0 * COUNT(DISTINCT user_id) / (SELECT COUNT(*) FROM first_visit), 1) AS retention_pct
FROM return_visits
WHERE days_since_first IN (1, 3, 7, 14, 30, 60, 90)
GROUP BY days_since_first
ORDER BY days_since_first;
```

**When to use:** Day-N retention curves. Adapt the `IN (...)` list for your retention windows.

### Churn Prediction Signals

Identify users showing early churn indicators:

```sql
WITH user_activity AS (
    SELECT
        user_id,
        COUNT(DISTINCT DATE(created_at)) FILTER (WHERE created_at >= CURRENT_DATE - 7) AS active_days_last_week,
        COUNT(DISTINCT DATE(created_at)) FILTER (WHERE created_at >= CURRENT_DATE - 35
            AND created_at < CURRENT_DATE - 7) AS active_days_prior_4weeks,
        COUNT(DISTINCT event_type) FILTER (WHERE created_at >= CURRENT_DATE - 7) AS features_last_week,
        COUNT(DISTINCT event_type) FILTER (WHERE created_at >= CURRENT_DATE - 35
            AND created_at < CURRENT_DATE - 7) AS features_prior_4weeks
    FROM events
    WHERE created_at >= CURRENT_DATE - 35
    GROUP BY user_id
),
churn_signals AS (
    SELECT
        user_id,
        active_days_last_week,
        ROUND(active_days_prior_4weeks / 4.0, 1) AS avg_weekly_active_days,
        features_last_week,
        ROUND(features_prior_4weeks / 4.0, 1) AS avg_weekly_features,
        CASE
            WHEN active_days_last_week = 0 THEN 'dormant'
            WHEN active_days_last_week < (active_days_prior_4weeks / 4.0) * 0.5 THEN 'high_risk'
            WHEN features_last_week < (features_prior_4weeks / 4.0) * 0.6 THEN 'medium_risk'
            ELSE 'healthy'
        END AS churn_risk
    FROM user_activity
    WHERE active_days_prior_4weeks > 0  -- exclude brand-new users
)
SELECT
    churn_risk,
    COUNT(*) AS users,
    ROUND(AVG(active_days_last_week), 1) AS avg_active_days,
    ROUND(AVG(features_last_week), 1) AS avg_features
FROM churn_signals
GROUP BY churn_risk
ORDER BY CASE churn_risk WHEN 'dormant' THEN 1 WHEN 'high_risk' THEN 2
    WHEN 'medium_risk' THEN 3 WHEN 'healthy' THEN 4 END;
```

**When to use:** Identifying at-risk users before they churn. Combine with engagement scoring for intervention targeting.

</analysis_method>

## 5. Window Functions — Running Totals and Moving Averages

```sql
SELECT
    day,
    revenue,
    SUM(revenue) OVER (ORDER BY day) AS cumulative_revenue,
    AVG(revenue) OVER (ORDER BY day ROWS BETWEEN 6 PRECEDING AND CURRENT ROW) AS revenue_7d_avg,
    revenue - LAG(revenue, 1) OVER (ORDER BY day) AS day_over_day_change,
    ROUND(100.0 * (revenue - LAG(revenue, 7) OVER (ORDER BY day))
        / NULLIF(LAG(revenue, 7) OVER (ORDER BY day), 0), 1) AS wow_pct_change
FROM daily_revenue
ORDER BY day;
```

**When to use:** Smoothing noisy time series, computing period-over-period changes, and building cumulative metrics.

## 6. Window Functions — Ranking and Top-N

```sql
WITH ranked_products AS (
    SELECT
        category,
        product_name,
        SUM(revenue) AS total_revenue,
        ROW_NUMBER() OVER (PARTITION BY category ORDER BY SUM(revenue) DESC) AS rank_in_category,
        PERCENT_RANK() OVER (PARTITION BY category ORDER BY SUM(revenue)) AS percentile
    FROM sales
    GROUP BY category, product_name
)
SELECT * FROM ranked_products WHERE rank_in_category <= 5;
```

**When to use:** Finding top performers within groups. Use `ROW_NUMBER()` for strict top-N, `RANK()` when ties should share a position, `DENSE_RANK()` to avoid gaps.

## 7. Pivot / Cross-Tab

Turn rows into columns for comparison tables. Syntax varies by database.

```sql
-- Standard SQL approach (works everywhere)
SELECT
    product_category,
    SUM(CASE WHEN EXTRACT(QUARTER FROM order_date) = 1 THEN revenue ELSE 0 END) AS q1,
    SUM(CASE WHEN EXTRACT(QUARTER FROM order_date) = 2 THEN revenue ELSE 0 END) AS q2,
    SUM(CASE WHEN EXTRACT(QUARTER FROM order_date) = 3 THEN revenue ELSE 0 END) AS q3,
    SUM(CASE WHEN EXTRACT(QUARTER FROM order_date) = 4 THEN revenue ELSE 0 END) AS q4,
    SUM(revenue) AS total
FROM orders
WHERE EXTRACT(YEAR FROM order_date) = 2025
GROUP BY product_category
ORDER BY total DESC;
```

**When to use:** Presenting dimensional data in a human-readable table. Limit to 6-8 columns to keep it scannable.

## 8. Year-over-Year Comparison

```sql
WITH monthly AS (
    SELECT
        DATE_TRUNC('month', order_date) AS month,
        SUM(revenue) AS revenue,
        COUNT(DISTINCT user_id) AS customers
    FROM orders
    GROUP BY 1
)
SELECT
    curr.month AS current_month,
    curr.revenue AS current_revenue,
    prev.revenue AS prior_year_revenue,
    ROUND(100.0 * (curr.revenue - prev.revenue) / NULLIF(prev.revenue, 0), 1) AS yoy_growth_pct,
    curr.customers AS current_customers,
    prev.customers AS prior_year_customers
FROM monthly curr
LEFT JOIN monthly prev
    ON curr.month = prev.month + INTERVAL '1 year'
WHERE curr.month >= '2025-01-01'
ORDER BY curr.month;
```

**When to use:** Comparing metrics across equivalent time periods to account for seasonality.

## 9. Sessionization

Group a stream of events into sessions using a gap threshold (commonly 30 minutes).

```sql
WITH ordered_events AS (
    SELECT
        user_id,
        event_type,
        created_at,
        LAG(created_at) OVER (PARTITION BY user_id ORDER BY created_at) AS prev_event_at
    FROM events
),
session_starts AS (
    SELECT *,
        CASE
            WHEN prev_event_at IS NULL THEN 1
            WHEN EXTRACT(EPOCH FROM (created_at - prev_event_at)) > 1800 THEN 1
            ELSE 0
        END AS is_new_session
    FROM ordered_events
),
sessions AS (
    SELECT *,
        SUM(is_new_session) OVER (PARTITION BY user_id ORDER BY created_at) AS session_id
    FROM session_starts
)
SELECT
    user_id,
    session_id,
    MIN(created_at) AS session_start,
    MAX(created_at) AS session_end,
    COUNT(*) AS event_count,
    EXTRACT(EPOCH FROM MAX(created_at) - MIN(created_at)) AS duration_seconds
FROM sessions
GROUP BY user_id, session_id;
```

**When to use:** Analyzing user engagement patterns, session duration, and events-per-session when sessions are not tracked server-side.

## 10. Data Quality Check

Run before any analysis to catch issues early.

```sql
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT user_id) AS unique_users,
    MIN(created_at) AS earliest_event,
    MAX(created_at) AS latest_event,
    -- Null rates for key columns
    ROUND(100.0 * SUM(CASE WHEN user_id IS NULL THEN 1 ELSE 0 END) / COUNT(*), 2) AS user_id_null_pct,
    ROUND(100.0 * SUM(CASE WHEN amount IS NULL THEN 1 ELSE 0 END) / COUNT(*), 2) AS amount_null_pct,
    -- Duplicate check
    COUNT(*) - COUNT(DISTINCT id) AS duplicate_ids,
    -- Date coverage gaps
    COUNT(DISTINCT DATE(created_at)) AS days_with_data,
    (MAX(DATE(created_at)) - MIN(DATE(created_at)))::int + 1 AS expected_days
FROM events
WHERE created_at BETWEEN '2025-01-01' AND '2025-12-31';
```

**When to use:** First query in every analysis. Catches nulls, duplicates, date gaps, and unexpected row counts before they pollute downstream results.

## 11. Percentile Distribution

Understand the shape of a metric's distribution, not just the average.

```sql
SELECT
    PERCENTILE_CONT(0.10) WITHIN GROUP (ORDER BY order_total) AS p10,
    PERCENTILE_CONT(0.25) WITHIN GROUP (ORDER BY order_total) AS p25,
    PERCENTILE_CONT(0.50) WITHIN GROUP (ORDER BY order_total) AS median,
    PERCENTILE_CONT(0.75) WITHIN GROUP (ORDER BY order_total) AS p75,
    PERCENTILE_CONT(0.90) WITHIN GROUP (ORDER BY order_total) AS p90,
    PERCENTILE_CONT(0.99) WITHIN GROUP (ORDER BY order_total) AS p99,
    AVG(order_total) AS mean,
    STDDEV(order_total) AS stddev
FROM orders
WHERE order_date BETWEEN '2025-01-01' AND '2025-12-31';
```

**When to use:** Whenever averages alone could be misleading. Particularly important for revenue, latency, and any metric with heavy tails.

## 12. Cumulative Frequency / Pareto Analysis

Find the fraction of items responsible for most of the impact.

```sql
WITH customer_revenue AS (
    SELECT user_id, SUM(revenue) AS total_revenue
    FROM orders
    GROUP BY user_id
),
ranked AS (
    SELECT
        user_id,
        total_revenue,
        ROW_NUMBER() OVER (ORDER BY total_revenue DESC) AS rank,
        SUM(total_revenue) OVER (ORDER BY total_revenue DESC) AS running_total,
        SUM(total_revenue) OVER () AS grand_total
    FROM customer_revenue
)
SELECT
    rank,
    total_revenue,
    ROUND(100.0 * running_total / grand_total, 1) AS cumulative_pct,
    ROUND(100.0 * rank / (SELECT COUNT(*) FROM customer_revenue), 1) AS customer_pct
FROM ranked
WHERE rank <= 100
   OR ROUND(100.0 * running_total / grand_total, 1) IN (50, 80, 90, 95)
ORDER BY rank;
```

**When to use:** Identifying "the 20% that drives 80%." Common for revenue concentration, error frequency, and resource allocation analysis.

<analysis_method>

## 13. RFM Segmentation

Score users by Recency, Frequency, and Monetary value for targeted segmentation:

```sql
WITH user_metrics AS (
    SELECT
        user_id,
        CURRENT_DATE - MAX(DATE(created_at)) AS days_since_last_action,
        COUNT(DISTINCT DATE(created_at)) AS active_days,
        COALESCE(SUM(CASE WHEN event_type = 'purchase' THEN amount ELSE 0 END), 0) AS total_spend
    FROM events
    WHERE created_at >= CURRENT_DATE - INTERVAL '180 days'
    GROUP BY user_id
),
rfm_scores AS (
    SELECT
        user_id,
        days_since_last_action,
        active_days,
        total_spend,
        NTILE(5) OVER (ORDER BY days_since_last_action DESC) AS recency_score,
        NTILE(5) OVER (ORDER BY active_days) AS frequency_score,
        NTILE(5) OVER (ORDER BY total_spend) AS monetary_score
    FROM user_metrics
)
SELECT
    recency_score,
    frequency_score,
    monetary_score,
    CASE
        WHEN recency_score >= 4 AND frequency_score >= 4 AND monetary_score >= 4 THEN 'champion'
        WHEN recency_score >= 4 AND frequency_score >= 3 THEN 'loyal'
        WHEN recency_score >= 3 AND frequency_score <= 2 THEN 'potential'
        WHEN recency_score <= 2 AND frequency_score >= 3 THEN 'at_risk'
        WHEN recency_score <= 2 AND frequency_score <= 2 THEN 'hibernating'
        ELSE 'other'
    END AS segment,
    COUNT(*) AS users,
    ROUND(AVG(total_spend), 2) AS avg_spend
FROM rfm_scores
GROUP BY recency_score, frequency_score, monetary_score
ORDER BY recency_score DESC, frequency_score DESC, monetary_score DESC;
```

**When to use:** Creating actionable user segments for marketing, product, and success teams. Champions get referral programs, at-risk users get re-engagement campaigns, hibernating users get win-back offers.

</analysis_method>

<analysis_method>

## 14. Statistical Significance in SQL

Compute basic statistical significance for A/B comparisons directly in SQL:

```sql
WITH group_stats AS (
    SELECT
        experiment_group,
        COUNT(*) AS n,
        AVG(CASE WHEN converted THEN 1.0 ELSE 0.0 END) AS conversion_rate,
        STDDEV(CASE WHEN converted THEN 1.0 ELSE 0.0 END) AS std_dev
    FROM experiment_users
    GROUP BY experiment_group
),
comparison AS (
    SELECT
        c.conversion_rate AS control_rate,
        t.conversion_rate AS treatment_rate,
        t.conversion_rate - c.conversion_rate AS absolute_lift,
        ROUND(100.0 * (t.conversion_rate - c.conversion_rate) / NULLIF(c.conversion_rate, 0), 2) AS relative_lift_pct,
        c.n AS control_n,
        t.n AS treatment_n,
        -- Standard error of the difference
        SQRT(c.std_dev^2 / c.n + t.std_dev^2 / t.n) AS se_diff,
        -- Z-score
        (t.conversion_rate - c.conversion_rate) / NULLIF(SQRT(c.std_dev^2 / c.n + t.std_dev^2 / t.n), 0) AS z_score
    FROM group_stats c, group_stats t
    WHERE c.experiment_group = 'control'
      AND t.experiment_group = 'treatment'
)
SELECT
    *,
    -- Approximate p-value (two-tailed): |z| > 1.96 means p < 0.05
    CASE
        WHEN ABS(z_score) > 2.576 THEN 'p < 0.01'
        WHEN ABS(z_score) > 1.96 THEN 'p < 0.05'
        WHEN ABS(z_score) > 1.645 THEN 'p < 0.10'
        ELSE 'not significant'
    END AS significance,
    -- 95% confidence interval
    absolute_lift - 1.96 * se_diff AS ci_lower,
    absolute_lift + 1.96 * se_diff AS ci_upper,
    -- Cohen's d (effect size)
    absolute_lift / NULLIF(SQRT((POWER(se_diff * SQRT(control_n), 2) + POWER(se_diff * SQRT(treatment_n), 2)) / 2), 0) AS cohens_d
FROM comparison;
```

**When to use:** Quick significance checks for A/B test results or segment comparisons. For rigorous analysis, use a proper statistical library, but this provides a directional check within SQL.

</analysis_method>
