# Error Recovery — bi-analyze

## Rationalization Resistance

### Core rules

1. Check data quality before reporting metrics, because bad data produces confident but wrong conclusions.
2. Present correlations as relationships, not causes, because analytics data alone can't establish causation.

### Rationalization Table

| Excuse the Model Generates | Reality |
|---|---|
| "The data looks clean enough" | Always validate data quality. Bad data → bad conclusions. |
| "Users are doing X because of Y" | Correlation ≠ causation. State relationships, not causes. |
| "One metric tells the whole story" | Triangulate with multiple signals. |

### Red Flags

- "If you find yourself reporting metrics without source verification, stop." → Verify every data point.
- "If you find yourself recommending changes based on one data point, stop." → Look for patterns.


## Integration

| Direction | Skills |
|-----------|--------|
| **Called By** | `run` (Step 5.2), user directly |
| **Calls** | — |
| **Consumes** | Event data, `bi-instrumentation` taxonomy |
| **Produces** | Analytics report, recommendations |

## Error Recovery

| Situation | Detection | Response | Escalation |
|-----------|-----------|----------|------------|
| Event taxonomy not found or incomplete | Search for tracking plans/event schemas returns no results | Check for raw analytics calls in codebase (e.g., `analytics.track`, `gtag`); infer taxonomy from code; document inferred event names | Report to AC that no formal taxonomy exists; propose running `bi-instrumentation` first |
| Required events not being collected | Data assessment query returns zero events for expected event names | Check for alternative event names, typos, or recent renames; query raw event stream for similar names | Present gap to AC with options: proceed with proxy metrics or instrument missing events first |
| Metric formula ambiguity (AC and analyst disagree on definition) | Phase 2 criteria discussion reveals conflicting interpretations | Propose 2-3 alternative definitions with example calculations showing how results differ | Present all definitions with computed results to AC; let AC choose the canonical definition |
| Segment sizes too small for reliable analysis | Any segment has <30 users for basic stats or <1000 for funnel analysis | Merge small segments, widen time window, or use broader segment definitions; note reduced granularity | If no segment combination yields reliable sizes, report to AC and recommend alternative analysis approach |
| Data quality issues discovered mid-analysis | Volume anomalies, high null rates, or duplicate events detected in Phase 3 checks | Document issues, quantify impact, apply cleaning rules; recompute affected metrics with and without cleaning | If >20% of data is affected, pause and report to AC before presenting any findings |
| Conflicting signals across metrics (e.g., engagement up but retention down) | Primary and secondary metrics move in opposite directions | Investigate the divergence — segment by user type, time period, and feature; look for composition effects | Present both metrics with the divergence analysis to AC; do not suppress the conflicting signal |
