# Edge Cases — bi-analyze

## Edge Cases

| Scenario | Handling |
|----------|----------|
| Product recently launched with <4 weeks of data | Use daily granularity instead of weekly/monthly; note that trends are preliminary; compare against first-week benchmarks for the product category rather than historical data |
| Free-to-paid conversion with long sales cycles (>30 days) | Extend observation window; use leading indicators (pricing page views, feature limit hits) as proxy until conversion data matures; note incomplete conversion windows in recent periods |
| Multi-platform product (web + mobile) where events have different schemas | Normalize event names and properties across platforms before analysis; report platform-specific and combined metrics; flag any platform-specific anomalies |
| A/B test running during the analysis period | Segment by experiment group; report metrics for each group and for the combined population; note that combined metrics may mask treatment effects |
| Vanity metrics requested (e.g., total pageviews without context) | Compute the requested metric but pair it with a more actionable alternative (e.g., unique visitors, sessions per user); explain why the alternative is more useful for decision-making |
| Seasonality makes period-over-period comparison misleading | Use year-over-year comparison instead; or apply seasonal adjustment; annotate any seasonal events in the report |
