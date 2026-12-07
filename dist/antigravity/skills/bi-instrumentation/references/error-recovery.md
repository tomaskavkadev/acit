# Error Recovery — bi-instrumentation

## Rationalization Resistance

### Core rules

1. Link every event to a KPI, because unlinked events add noise and cost without informing decisions.
2. Run a privacy review of tracked data before shipping instrumentation, because tracking personal data without one creates legal and trust risk.

### Rationalization Table

| Excuse the Model Generates | Reality |
|---|---|
| "Track everything, we'll figure it out later" | Events must map to KPIs. Unfocused tracking creates noise. |
| "Privacy doesn't apply to analytics" | All user data tracking needs privacy review. |
| "We can add tracking later" | Retroactive instrumentation misses historical data. |

### Red Flags

- "If you find yourself defining events without KPI mapping, stop." → Every event serves a metric.
- "If you find yourself tracking PII without privacy review, stop." → Review first.


## Integration

| Direction | Skills |
|-----------|--------|
| **Called By** | `run` (Step 3.4) |
| **Calls** | — |
| **Consumes** | KPIs from `bp-metrics`, feature spec from `pm-spec` |
| **Produces** | Event taxonomy, tracking spec, KPI-to-event mapping |

## Error Recovery

| Situation | Detection | Response | Escalation |
|-----------|-----------|----------|------------|
| No feature spec or UX flows available | Search for spec files returns no results | Ask AC to provide feature description or point to documentation; attempt to infer scope from codebase | Cannot proceed without minimum feature context; request AC provide at least a verbal feature description |
| Existing analytics SDK not identifiable | Codebase search for analytics calls returns no results | Propose SDK recommendation based on project type and requirements (see SDK comparison); document the recommendation in the spec | Present SDK options to AC for selection before writing the tracking spec |
| Naming conflicts with existing event taxonomy | New event names collide with existing events that have different semantics | Disambiguate by adding context prefix (e.g., `checkout_address_updated` vs `profile_address_updated`); document the conflict and resolution | If disambiguation is unclear, present options to AC |
| KPI cannot be measured with available events | Gap analysis reveals no feasible event combination for a KPI | Propose new events to fill the gap, or suggest server-side tracking as alternative; estimate implementation effort | If KPI measurement requires cross-team instrumentation, flag as a dependency for AC |
| Too many events proposed (>50 for a single feature) | Event count exceeds practical implementation threshold | Prioritize by KPI coverage — keep events that feed KPIs, mark UX-research-only events as "nice to have", remove events with no stated purpose | Present prioritized list to AC with recommendation to defer non-essential events |
| Privacy concern identified (PII in proposed event) | PII assessment flags event properties containing email, name, phone, or IP | Remove PII property; propose hashed alternative or server-side-only tracking; document the privacy decision | If the KPI requires PII-adjacent data, escalate to AC with privacy-compliant alternatives |
