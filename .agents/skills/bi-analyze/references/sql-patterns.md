# Product Analytics SQL Patterns

SQL patterns specific to product analytics queries against event-based data. Each pattern includes the structure, an example, and guidance on when and how to use it.

> **Compared to `an-analyze` SQL patterns:** These patterns are tailored for product event data — they assume an events table with `user_id`, `event_name`, `event_properties`, and `timestamp` columns. The `an-analyze` SQL patterns are general-purpose analytical SQL. Use these when working against a product analytics event taxonomy.

<analytics_domain>

## 1. Event Taxonomy Query Foundation

All product analytics queries start from the event stream. Establish a clean base CTE that filters to the relevant events and extracts properties.

```sql
WITH base_events AS (
    SELECT
        user_id,
        event_name,
        event_properties->>'feature' AS feature,
        event_properties->>'variant' AS variant,
        event_properties->>'value' AS event_value,
        session_id,
        timestamp,
        DATE(timestamp) AS event_date
    FROM events
    WHERE timestamp BETWEEN :start_date AND :end_date
      AND event_name IN ('feature_used', 'button_clicked', 'page_viewed')
)
SELECT * FROM base_events;
```

**When to use:** Every product analytics query. Centralizes event filtering and property extraction so downstream CTEs remain clean.

**Notes:**
- Always extract properties from JSON/JSONB in the base CTE rather than in downstream queries
- Use parameterized dates (`:start_date`, `:end_date`) to make queries reusable
- Filter to only the event types needed — scanning all events is expensive

</analytics_domain>

<analytics_domain>

## 2. Product Funnel Query

Track conversion through a sequence of product events with time ordering and a completion window.

```sql
WITH step1_users AS (
    SELECT
        user_id,
        MIN(timestamp) AS step1_at
    FROM events
    WHERE event_name = 'signup_completed'
      AND timestamp BETWEEN :start_date AND :end_date
    GROUP BY user_id
),
step2_users AS (
    SELECT
        s1.user_id,
        s1.step1_at,
        MIN(e.timestamp) AS step2_at
    FROM step1_users s1
    JOIN events e ON s1.user_id = e.user_id
        AND e.event_name = 'onboarding_completed'
        AND e.timestamp > s1.step1_at
        AND e.timestamp <= s1.step1_at + INTERVAL '7 days'
    GROUP BY s1.user_id, s1.step1_at
),
step3_users AS (
    SELECT
        s2.user_id,
        s2.step1_at,
        s2.step2_at,
        MIN(e.timestamp) AS step3_at
    FROM step2_users s2
    JOIN events e ON s2.user_id = e.user_id
        AND e.event_name = 'first_value_action'
        AND e.timestamp > s2.step2_at
        AND e.timestamp <= s2.step1_at + INTERVAL '7 days'
    GROUP BY s2.user_id, s2.step1_at, s2.step2_at
),
funnel_counts AS (
    SELECT 'Signup' AS step, 1 AS step_order, COUNT(*) AS users FROM step1_users
    UNION ALL
    SELECT 'Onboarding', 2, COUNT(*) FROM step2_users
    UNION ALL
    SELECT 'First Value', 3, COUNT(*) FROM step3_users
)
SELECT
    step,
    step_order,
    users,
    ROUND(100.0 * users / FIRST_VALUE(users) OVER (ORDER BY step_order), 1) AS pct_of_entry,
    ROUND(100.0 * users / LAG(users) OVER (ORDER BY step_order), 1) AS step_conversion
FROM funnel_counts
ORDER BY step_order;
```

**When to use:** Measuring conversion through product flows (signup -> activation, browse -> purchase, trial -> paid). The time-ordering and completion window ensure steps happen in sequence within a bounded period.

**Key differences from basic funnel:** Enforces chronological order between steps and applies a completion window. Without these constraints, a user who did step 3 before step 2 would falsely appear to convert.

</analytics_domain>

<analytics_domain>

## 3. Cohort Retention Query

Group users by signup (or activation) period and track their return behavior.

```sql
WITH user_cohorts AS (
    SELECT
        user_id,
        DATE_TRUNC('week', MIN(timestamp)) AS cohort_week
    FROM events
    WHERE event_name = 'signup_completed'
    GROUP BY user_id
),
user_activity AS (
    SELECT
        uc.user_id,
        uc.cohort_week,
        DATE_TRUNC('week', e.timestamp) AS activity_week
    FROM events e
    JOIN user_cohorts uc ON e.user_id = uc.user_id
    WHERE e.event_name IN ('session_started', 'feature_used')
    GROUP BY uc.user_id, uc.cohort_week, DATE_TRUNC('week', e.timestamp)
),
cohort_activity AS (
    SELECT
        cohort_week,
        EXTRACT(DAYS FROM activity_week - cohort_week)::int / 7 AS weeks_since_signup,
        COUNT(DISTINCT user_id) AS active_users
    FROM user_activity
    GROUP BY cohort_week, weeks_since_signup
),
cohort_sizes AS (
    SELECT cohort_week, COUNT(DISTINCT user_id) AS cohort_size
    FROM user_cohorts
    GROUP BY cohort_week
)
SELECT
    ca.cohort_week,
    ca.weeks_since_signup,
    ca.active_users,
    cs.cohort_size,
    ROUND(100.0 * ca.active_users / cs.cohort_size, 1) AS retention_pct
FROM cohort_activity ca
JOIN cohort_sizes cs ON ca.cohort_week = cs.cohort_week
WHERE ca.weeks_since_signup BETWEEN 0 AND 12
ORDER BY ca.cohort_week, ca.weeks_since_signup;
```

**When to use:** Understanding how user engagement evolves after a defining event. Essential for measuring whether product improvements lead to better retention in newer cohorts.

</analytics_domain>

<analytics_domain>

## 4. Conversion Rate Over Time

Track a conversion rate metric over time to spot trends and regressions.

```sql
WITH daily_eligible AS (
    SELECT
        DATE(timestamp) AS day,
        COUNT(DISTINCT user_id) AS eligible_users
    FROM events
    WHERE event_name = 'trial_started'
      AND timestamp BETWEEN :start_date AND :end_date
    GROUP BY DATE(timestamp)
),
daily_converted AS (
    SELECT
        DATE(t.timestamp) AS day,
        COUNT(DISTINCT t.user_id) AS converted_users
    FROM events t
    JOIN events c ON t.user_id = c.user_id
        AND c.event_name = 'subscription_created'
        AND c.timestamp > t.timestamp
        AND c.timestamp <= t.timestamp + INTERVAL '14 days'
    WHERE t.event_name = 'trial_started'
      AND t.timestamp BETWEEN :start_date AND :end_date
    GROUP BY DATE(t.timestamp)
)
SELECT
    e.day,
    e.eligible_users,
    COALESCE(c.converted_users, 0) AS converted_users,
    ROUND(100.0 * COALESCE(c.converted_users, 0) / NULLIF(e.eligible_users, 0), 1) AS conversion_rate,
    AVG(ROUND(100.0 * COALESCE(c.converted_users, 0) / NULLIF(e.eligible_users, 0), 1))
        OVER (ORDER BY e.day ROWS BETWEEN 6 PRECEDING AND CURRENT ROW) AS conversion_7d_avg
FROM daily_eligible e
LEFT JOIN daily_converted c ON e.day = c.day
ORDER BY e.day;
```

**When to use:** Monitoring conversion rate trends over time. The 7-day moving average smooths daily noise to reveal the underlying trend.

**Note:** The conversion window (14 days in this example) means the most recent 14 days of data will have incomplete conversions. Either exclude them or note the caveat.

</analytics_domain>

<analytics_domain>

## 5. Time-Series Aggregation with Growth Rates

Compute a metric over time with period-over-period and year-over-year growth.

```sql
WITH weekly_metrics AS (
    SELECT
        DATE_TRUNC('week', timestamp) AS week,
        COUNT(DISTINCT user_id) AS active_users,
        COUNT(DISTINCT CASE WHEN event_name = 'purchase_completed' THEN user_id END) AS purchasers,
        SUM(CASE WHEN event_name = 'purchase_completed'
            THEN (event_properties->>'amount')::numeric ELSE 0 END) AS revenue
    FROM events
    WHERE timestamp BETWEEN :start_date AND :end_date
    GROUP BY DATE_TRUNC('week', timestamp)
)
SELECT
    week,
    active_users,
    purchasers,
    revenue,
    -- Week-over-week growth
    ROUND(100.0 * (active_users - LAG(active_users) OVER (ORDER BY week))
        / NULLIF(LAG(active_users) OVER (ORDER BY week), 0), 1) AS wow_active_growth,
    -- 4-week moving average
    ROUND(AVG(active_users) OVER (ORDER BY week ROWS BETWEEN 3 PRECEDING AND CURRENT ROW)) AS active_4w_avg,
    -- Year-over-year comparison
    LAG(active_users, 52) OVER (ORDER BY week) AS active_users_yoy,
    ROUND(100.0 * (active_users - LAG(active_users, 52) OVER (ORDER BY week))
        / NULLIF(LAG(active_users, 52) OVER (ORDER BY week), 0), 1) AS yoy_growth_pct
FROM weekly_metrics
ORDER BY week;
```

**When to use:** Building time-series dashboards with growth rate context. The combination of WoW, moving average, and YoY gives a complete picture of metric trajectory.

</analytics_domain>

## 6. Window Functions for User Behavior Sequences

Analyze the order and timing of user actions within sessions or across their lifecycle.

```sql
WITH user_actions AS (
    SELECT
        user_id,
        event_name,
        timestamp,
        ROW_NUMBER() OVER (PARTITION BY user_id ORDER BY timestamp) AS action_sequence,
        LAG(event_name) OVER (PARTITION BY user_id ORDER BY timestamp) AS prev_action,
        LAG(timestamp) OVER (PARTITION BY user_id ORDER BY timestamp) AS prev_timestamp,
        LEAD(event_name) OVER (PARTITION BY user_id ORDER BY timestamp) AS next_action
    FROM events
    WHERE user_id = :target_user_id
      AND timestamp BETWEEN :start_date AND :end_date
)
SELECT
    action_sequence,
    event_name,
    prev_action,
    next_action,
    timestamp,
    EXTRACT(EPOCH FROM timestamp - prev_timestamp) AS seconds_since_prev
FROM user_actions
ORDER BY action_sequence;
```

**When to use:** Understanding individual user journeys, debugging conversion paths, or identifying common action sequences. Extend by aggregating across users to find the most common paths.

### Aggregated Path Analysis

Find the most common 3-step sequences across all users:

```sql
WITH user_paths AS (
    SELECT
        user_id,
        event_name AS step1,
        LEAD(event_name, 1) OVER (PARTITION BY user_id ORDER BY timestamp) AS step2,
        LEAD(event_name, 2) OVER (PARTITION BY user_id ORDER BY timestamp) AS step3
    FROM events
    WHERE timestamp BETWEEN :start_date AND :end_date
      AND event_name NOT IN ('heartbeat', 'page_unload')  -- exclude noise events
)
SELECT
    step1, step2, step3,
    COUNT(*) AS occurrences,
    COUNT(DISTINCT user_id) AS unique_users
FROM user_paths
WHERE step2 IS NOT NULL AND step3 IS NOT NULL
GROUP BY step1, step2, step3
ORDER BY occurrences DESC
LIMIT 20;
```

## 7. Session Stitching

Reconstruct sessions from raw events when the analytics system does not provide session IDs.

```sql
WITH ordered_events AS (
    SELECT
        user_id,
        event_name,
        timestamp,
        LAG(timestamp) OVER (PARTITION BY user_id ORDER BY timestamp) AS prev_timestamp
    FROM events
    WHERE timestamp BETWEEN :start_date AND :end_date
),
session_boundaries AS (
    SELECT
        *,
        CASE
            WHEN prev_timestamp IS NULL THEN 1
            WHEN EXTRACT(EPOCH FROM timestamp - prev_timestamp) > 1800 THEN 1
            ELSE 0
        END AS is_session_start
    FROM ordered_events
),
sessions AS (
    SELECT
        *,
        SUM(is_session_start) OVER (
            PARTITION BY user_id ORDER BY timestamp
        ) AS session_number
    FROM session_boundaries
)
SELECT
    user_id,
    session_number,
    MIN(timestamp) AS session_start,
    MAX(timestamp) AS session_end,
    COUNT(*) AS events_in_session,
    COUNT(DISTINCT event_name) AS distinct_events,
    EXTRACT(EPOCH FROM MAX(timestamp) - MIN(timestamp)) AS duration_seconds,
    ARRAY_AGG(event_name ORDER BY timestamp) AS event_sequence
FROM sessions
GROUP BY user_id, session_number;
```

**When to use:** When events lack a session identifier and you need to group events into sessions for engagement analysis. The 30-minute (1800 second) inactivity gap is the industry standard; adjust based on your product's expected usage cadence.

**Variations:**
- Use a shorter gap (5-10 minutes) for high-frequency products (chat, social)
- Use a longer gap (60+ minutes) for professional tools where users may context-switch
- Add device/platform as a partition key if users may be active on multiple devices simultaneously

## 8. Event Sequence Analysis

Find whether a specific sequence of events predicts an outcome (e.g., do users who complete tutorial -> create project -> invite teammate have higher retention?).

```sql
WITH user_events AS (
    SELECT
        user_id,
        event_name,
        timestamp,
        ROW_NUMBER() OVER (PARTITION BY user_id ORDER BY timestamp) AS event_order
    FROM events
    WHERE timestamp BETWEEN :start_date AND :end_date
      AND event_name IN ('tutorial_completed', 'project_created', 'teammate_invited',
                         'feature_used', 'session_started')
),
sequence_check AS (
    SELECT
        user_id,
        -- Check if user completed the target sequence in order
        MAX(CASE WHEN event_name = 'tutorial_completed' THEN event_order END) AS tutorial_order,
        MAX(CASE WHEN event_name = 'project_created' THEN event_order END) AS project_order,
        MAX(CASE WHEN event_name = 'teammate_invited' THEN event_order END) AS invite_order
    FROM user_events
    GROUP BY user_id
),
user_segments AS (
    SELECT
        user_id,
        CASE
            WHEN tutorial_order IS NOT NULL
                 AND project_order IS NOT NULL
                 AND invite_order IS NOT NULL
                 AND tutorial_order < project_order
                 AND project_order < invite_order
            THEN 'completed_sequence'
            ELSE 'did_not_complete'
        END AS segment
    FROM sequence_check
),
retention AS (
    SELECT
        us.segment,
        COUNT(DISTINCT us.user_id) AS users,
        COUNT(DISTINCT CASE
            WHEN e.timestamp >= :start_date + INTERVAL '30 days'
            THEN e.user_id
        END) AS retained_30d
    FROM user_segments us
    LEFT JOIN events e ON us.user_id = e.user_id
        AND e.event_name = 'session_started'
    GROUP BY us.segment
)
SELECT
    segment,
    users,
    retained_30d,
    ROUND(100.0 * retained_30d / NULLIF(users, 0), 1) AS retention_30d_pct
FROM retention;
```

**When to use:** Validating activation hypotheses — does completing a specific sequence of actions correlate with better outcomes? If the sequence shows a strong correlation, it becomes a candidate for the activation metric.

<analytics_domain>

## 9. Feature Adoption Tracking

Measure exposure, trial, adoption, and retention for a specific feature.

```sql
WITH feature_exposure AS (
    SELECT DISTINCT user_id, MIN(timestamp) AS first_exposed
    FROM events
    WHERE event_name = 'feature_shown'
      AND event_properties->>'feature_name' = :feature_name
      AND timestamp BETWEEN :start_date AND :end_date
    GROUP BY user_id
),
feature_trial AS (
    SELECT DISTINCT fe.user_id, MIN(e.timestamp) AS first_used
    FROM feature_exposure fe
    JOIN events e ON fe.user_id = e.user_id
        AND e.event_name = 'feature_used'
        AND e.event_properties->>'feature_name' = :feature_name
        AND e.timestamp >= fe.first_exposed
    GROUP BY fe.user_id
),
feature_adoption AS (
    SELECT ft.user_id
    FROM feature_trial ft
    JOIN events e ON ft.user_id = e.user_id
        AND e.event_name = 'feature_used'
        AND e.event_properties->>'feature_name' = :feature_name
        AND e.timestamp >= ft.first_used
    GROUP BY ft.user_id
    HAVING COUNT(DISTINCT DATE(e.timestamp)) >= 3  -- used on 3+ distinct days = adopted
),
feature_retention AS (
    SELECT fa.user_id
    FROM feature_adoption fa
    JOIN events e ON fa.user_id = e.user_id
        AND e.event_name = 'feature_used'
        AND e.event_properties->>'feature_name' = :feature_name
        AND e.timestamp >= :end_date - INTERVAL '7 days'
    GROUP BY fa.user_id
)
SELECT
    'Exposed'  AS stage, COUNT(*) AS users, 100.0 AS pct FROM feature_exposure
UNION ALL SELECT
    'Tried',   COUNT(*), ROUND(100.0 * COUNT(*) / NULLIF((SELECT COUNT(*) FROM feature_exposure), 0), 1) FROM feature_trial
UNION ALL SELECT
    'Adopted', COUNT(*), ROUND(100.0 * COUNT(*) / NULLIF((SELECT COUNT(*) FROM feature_exposure), 0), 1) FROM feature_adoption
UNION ALL SELECT
    'Retained', COUNT(*), ROUND(100.0 * COUNT(*) / NULLIF((SELECT COUNT(*) FROM feature_exposure), 0), 1) FROM feature_retention;
```

**When to use:** Evaluating feature launches. The four-stage funnel (exposed -> tried -> adopted -> retained) gives a complete picture of whether a feature is gaining traction.

</analytics_domain>

## 10. Segment Comparison

Compare a key metric across behavioral segments.

```sql
WITH user_segments AS (
    SELECT
        user_id,
        CASE
            WHEN COUNT(DISTINCT DATE(timestamp)) >= 20 THEN 'power'
            WHEN COUNT(DISTINCT DATE(timestamp)) >= 5  THEN 'regular'
            ELSE 'casual'
        END AS segment
    FROM events
    WHERE event_name = 'session_started'
      AND timestamp BETWEEN :start_date AND :end_date
    GROUP BY user_id
),
segment_metrics AS (
    SELECT
        us.segment,
        COUNT(DISTINCT us.user_id) AS users,
        COUNT(DISTINCT e.user_id) FILTER (
            WHERE e.event_name = 'purchase_completed'
        ) AS purchasers,
        SUM(CASE WHEN e.event_name = 'purchase_completed'
            THEN (e.event_properties->>'amount')::numeric ELSE 0 END) AS total_revenue,
        AVG(CASE WHEN e.event_name = 'purchase_completed'
            THEN (e.event_properties->>'amount')::numeric END) AS avg_order_value
    FROM user_segments us
    JOIN events e ON us.user_id = e.user_id
        AND e.timestamp BETWEEN :start_date AND :end_date
    GROUP BY us.segment
)
SELECT
    segment,
    users,
    purchasers,
    ROUND(100.0 * purchasers / NULLIF(users, 0), 1) AS purchase_rate,
    ROUND(total_revenue, 2) AS total_revenue,
    ROUND(avg_order_value, 2) AS avg_order_value,
    ROUND(total_revenue / NULLIF(users, 0), 2) AS revenue_per_user
FROM segment_metrics
ORDER BY revenue_per_user DESC;
```

**When to use:** Understanding how different user segments contribute to business metrics. Reveals whether revenue comes from many casual users or a few power users, which drives different strategic responses.

## 11. Activation Correlation Analysis

Test which early user actions correlate with long-term retention to identify the best activation metric.

```sql
WITH new_users AS (
    SELECT user_id, MIN(timestamp) AS signup_at
    FROM events
    WHERE event_name = 'signup_completed'
      AND timestamp BETWEEN :start_date AND :end_date
    GROUP BY user_id
),
early_actions AS (
    SELECT
        nu.user_id,
        -- Check if user performed each candidate action within first 7 days
        MAX(CASE WHEN e.event_name = 'profile_completed'
            AND e.timestamp <= nu.signup_at + INTERVAL '7 days' THEN 1 ELSE 0 END) AS did_complete_profile,
        MAX(CASE WHEN e.event_name = 'project_created'
            AND e.timestamp <= nu.signup_at + INTERVAL '7 days' THEN 1 ELSE 0 END) AS did_create_project,
        MAX(CASE WHEN e.event_name = 'teammate_invited'
            AND e.timestamp <= nu.signup_at + INTERVAL '7 days' THEN 1 ELSE 0 END) AS did_invite_teammate,
        MAX(CASE WHEN e.event_name = 'integration_connected'
            AND e.timestamp <= nu.signup_at + INTERVAL '7 days' THEN 1 ELSE 0 END) AS did_connect_integration
    FROM new_users nu
    LEFT JOIN events e ON nu.user_id = e.user_id
    GROUP BY nu.user_id
),
retention_check AS (
    SELECT
        nu.user_id,
        MAX(CASE WHEN e.timestamp >= nu.signup_at + INTERVAL '30 days'
                  AND e.timestamp < nu.signup_at + INTERVAL '60 days'
            THEN 1 ELSE 0 END) AS retained_month2
    FROM new_users nu
    LEFT JOIN events e ON nu.user_id = e.user_id
        AND e.event_name = 'session_started'
    GROUP BY nu.user_id
)
SELECT
    'Complete profile' AS action,
    COUNT(*) FILTER (WHERE ea.did_complete_profile = 1) AS did_action,
    ROUND(100.0 * COUNT(*) FILTER (WHERE ea.did_complete_profile = 1 AND rc.retained_month2 = 1)
        / NULLIF(COUNT(*) FILTER (WHERE ea.did_complete_profile = 1), 0), 1) AS retention_if_did,
    ROUND(100.0 * COUNT(*) FILTER (WHERE ea.did_complete_profile = 0 AND rc.retained_month2 = 1)
        / NULLIF(COUNT(*) FILTER (WHERE ea.did_complete_profile = 0), 0), 1) AS retention_if_didnt
FROM early_actions ea
JOIN retention_check rc ON ea.user_id = rc.user_id
UNION ALL
SELECT
    'Create project',
    COUNT(*) FILTER (WHERE ea.did_create_project = 1),
    ROUND(100.0 * COUNT(*) FILTER (WHERE ea.did_create_project = 1 AND rc.retained_month2 = 1)
        / NULLIF(COUNT(*) FILTER (WHERE ea.did_create_project = 1), 0), 1),
    ROUND(100.0 * COUNT(*) FILTER (WHERE ea.did_create_project = 0 AND rc.retained_month2 = 1)
        / NULLIF(COUNT(*) FILTER (WHERE ea.did_create_project = 0), 0), 1)
FROM early_actions ea
JOIN retention_check rc ON ea.user_id = rc.user_id
UNION ALL
SELECT
    'Invite teammate',
    COUNT(*) FILTER (WHERE ea.did_invite_teammate = 1),
    ROUND(100.0 * COUNT(*) FILTER (WHERE ea.did_invite_teammate = 1 AND rc.retained_month2 = 1)
        / NULLIF(COUNT(*) FILTER (WHERE ea.did_invite_teammate = 1), 0), 1),
    ROUND(100.0 * COUNT(*) FILTER (WHERE ea.did_invite_teammate = 0 AND rc.retained_month2 = 1)
        / NULLIF(COUNT(*) FILTER (WHERE ea.did_invite_teammate = 0), 0), 1)
FROM early_actions ea
JOIN retention_check rc ON ea.user_id = rc.user_id
UNION ALL
SELECT
    'Connect integration',
    COUNT(*) FILTER (WHERE ea.did_connect_integration = 1),
    ROUND(100.0 * COUNT(*) FILTER (WHERE ea.did_connect_integration = 1 AND rc.retained_month2 = 1)
        / NULLIF(COUNT(*) FILTER (WHERE ea.did_connect_integration = 1), 0), 1),
    ROUND(100.0 * COUNT(*) FILTER (WHERE ea.did_connect_integration = 0 AND rc.retained_month2 = 1)
        / NULLIF(COUNT(*) FILTER (WHERE ea.did_connect_integration = 0), 0), 1)
FROM early_actions ea
JOIN retention_check rc ON ea.user_id = rc.user_id;
```

**When to use:** Identifying which early user actions best predict long-term retention. The action with the largest gap between `retention_if_did` and `retention_if_didnt` is the strongest activation candidate.

<analytics_domain>

## 12. Data Quality Check for Event Data

Validate event data integrity before running product analytics.

```sql
WITH event_summary AS (
    SELECT
        event_name,
        COUNT(*) AS total_events,
        COUNT(DISTINCT user_id) AS unique_users,
        MIN(timestamp) AS earliest,
        MAX(timestamp) AS latest,
        -- Property completeness
        ROUND(100.0 * SUM(CASE WHEN event_properties IS NULL THEN 1 ELSE 0 END)
            / COUNT(*), 2) AS null_properties_pct,
        ROUND(100.0 * SUM(CASE WHEN user_id IS NULL THEN 1 ELSE 0 END)
            / COUNT(*), 2) AS null_user_pct,
        -- Duplicate detection
        COUNT(*) - COUNT(DISTINCT event_id) AS duplicate_event_ids
    FROM events
    WHERE timestamp BETWEEN :start_date AND :end_date
    GROUP BY event_name
),
daily_volume AS (
    SELECT
        event_name,
        DATE(timestamp) AS day,
        COUNT(*) AS daily_count
    FROM events
    WHERE timestamp BETWEEN :start_date AND :end_date
    GROUP BY event_name, DATE(timestamp)
),
volume_stats AS (
    SELECT
        event_name,
        AVG(daily_count) AS avg_daily,
        STDDEV(daily_count) AS stddev_daily,
        MIN(daily_count) AS min_daily,
        MAX(daily_count) AS max_daily,
        COUNT(*) AS days_with_data,
        -- Days in period minus days with data = gap days
        (DATE(:end_date) - DATE(:start_date) + 1) - COUNT(*) AS gap_days
    FROM daily_volume
    GROUP BY event_name
)
SELECT
    es.event_name,
    es.total_events,
    es.unique_users,
    es.earliest,
    es.latest,
    es.null_properties_pct,
    es.null_user_pct,
    es.duplicate_event_ids,
    ROUND(vs.avg_daily) AS avg_daily_volume,
    vs.gap_days,
    -- Flag anomalies
    CASE
        WHEN es.null_user_pct > 5 THEN 'HIGH_NULL_USERS'
        WHEN es.duplicate_event_ids > 0 THEN 'DUPLICATES_FOUND'
        WHEN vs.gap_days > 0 THEN 'MISSING_DAYS'
        WHEN vs.max_daily > vs.avg_daily * 3 THEN 'VOLUME_SPIKE'
        WHEN vs.min_daily < vs.avg_daily * 0.3 THEN 'VOLUME_DIP'
        ELSE 'OK'
    END AS data_quality_flag
FROM event_summary es
JOIN volume_stats vs ON es.event_name = vs.event_name
ORDER BY es.total_events DESC;
```

**When to use:** First query in every product analytics investigation. Run this before any analysis to identify data quality issues that could compromise results. Flag any `data_quality_flag` values other than 'OK' and investigate before proceeding.

</analytics_domain>
