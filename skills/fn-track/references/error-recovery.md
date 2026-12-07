# Error Recovery — fn-track

## Rationalization Resistance

### Core rules

1. Leave financial data files unchanged, because this skill is read-only tracking; model updates belong to `/acit:fn-model`.
2. Report runway as three scenarios (base, optimistic, pessimistic), because a single number hides how sensitive runway is to the assumptions.

### Rationalization Table

| Excuse the Model Generates | Reality |
|---|---|
| "The projections need updating" | Read-only. Suggest /acit:fn-model for model updates. |
| "One runway scenario is enough" | Always report three scenarios. Optimism kills companies. |

### Red Flags

- "If you find yourself about to modify financial files, stop." → This skill is read-only.
- "If you find yourself reporting a single runway number, stop." → Three scenarios minimum.


## Integration

| Direction | Skills |
|-----------|--------|
| **Called By** | `run` (Step 5.6), user directly |
| **Calls** | — |
| **Consumes** | Financial model from `fn-model`, actuals data |
| **Produces** | Variance report, burn rate status, runway update |

## Error Recovery

| Situation | Detection | Response | Escalation |
|-----------|-----------|----------|------------|
| No model files found | Glob returns empty for `.fn/model/` | Print message: "No financial model found. Create one with `/acit:fn-model`." and stop | N/A — user must create model first |
| No actuals files found | Glob returns empty for `.fn/actuals/` | Print message: "No actuals data found. Add actuals before tracking." and stop | N/A — user must add actuals |
| Model and actuals periods do not overlap | No matching period identifiers | Report available model periods and actuals periods separately; ask user to verify data | N/A |
| Missing field in model or actuals | Expected field not present in data | Show `--` for that field; note the gap at end of report | N/A |
| Multiple model versions found | More than one file with projections | Use the one with the latest timestamp; note which version was used in report header | N/A |
| Actuals appear inconsistent | Cash position does not reconcile with net burn | Flag inconsistency: "Cash delta does not match net burn. Check actuals data." | N/A |
| Division by zero in burn multiple | Net new ARR is zero or negative | Show `--` for burn multiple; note "No net new ARR in period" | N/A |
| All variances within threshold | No alerts to flag | Report "All metrics within 5% of plan — on track" | N/A |
