# Phase 3: Data Assessment — bi-analyze

### Phase 3 — Data Assessment

Assess whether the required data exists and is trustworthy before running the analysis. This prevents wasted effort on analyses that cannot produce reliable answers.

1. **Event taxonomy mapping** — locate the event definitions relevant to the question. Search for tracking plans, event schemas, instrumentation configs, or `bi-instrumentation` outputs
2. **Data availability check** — verify the required events are actually being collected:
   - Are the events instrumented and shipping to the analytics store?
   - What is the earliest date with reliable data?
   - Are there known gaps (outages, migration periods, sampling)?
3. **Data quality assessment** — check for issues that could compromise results:
   - Event volume sanity checks (expected vs. actual counts)
   - Property completeness (are required dimensions populated?)
   - Duplicate or malformed events
   - Timezone and timestamp consistency
4. **Gap identification** — document any missing data:
   - Events that should exist but are not instrumented
   - Properties that would improve the analysis but are not tracked
   - Segments that cannot be identified from current data

#### Data Quality Checks

Apply systematic validation before proceeding to analysis:

| Check | Method | Acceptable Threshold |
|-------|--------|---------------------|
| Completeness | Count non-null values / total rows for each required property | >95% populated |
| Consistency | Compare event volumes day-over-day; flag spikes/dips >3 standard deviations | No unexplained anomalies |
| Timeliness | Check latest event timestamp vs current time | Data delay <24 hours for daily analysis |
| Accuracy | Cross-reference event counts against known ground truth (e.g., order count in DB vs `order_completed` events) | <2% discrepancy |
| Uniqueness | Check for duplicate event IDs | 0 duplicates |

If critical data gaps exist, report them to the AC with options:
- Proceed with available data and note limitations
- Request instrumentation additions before analysis (link to `bi-instrumentation`)
- Use proxy metrics as approximations

</analytics_domain>

<analytics_domain>

