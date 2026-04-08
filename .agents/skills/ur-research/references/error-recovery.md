# Error Recovery — ur-research

## Rationalization Resistance

### Iron Laws

1. **NEVER skip the research design phase. Unstructured research produces unusable data.**
2. **NEVER synthesize without a coding scheme.**

### Rationalization Table

| Excuse the Model Generates | Reality |
|---|---|
| "Just go talk to users" | Design the research first. Unstructured conversations waste everyone's time. |
| "We can code the data later" | Define the coding scheme before collecting data. |

### Red Flags

- "If you find yourself skipping research design, STOP." → Design before execution.
- "If you find yourself synthesizing without a framework, STOP." → Use a coding scheme.


## Integration

| Direction | Skills |
|-----------|--------|
| **Called By** | `run` (Step 2.2) |
| **Calls** | `research-designer` (agent) |
| **Consumes** | `.acit/outcomes/<slug>/outcome.md`, initiative brief from `pm-discovery` |
| **Produces** | Research instruments, synthesis report, personas, journey maps |

## Error Recovery

| Situation | Detection | Response | Escalation |
|-----------|-----------|----------|------------|
| Ambiguous objective | Phase 1 cannot derive a core question | Ask AC 2-3 targeted clarifying questions | If AC cannot clarify after 2 rounds, suggest narrowing scope |
| AC rejects criteria (Phase 2) | AC selects "Reject" | Ask for specific objections; revise and re-present | After 3 rejections, escalate to orchestrator |
| Agent fails to produce instruments | research-designer returns incomplete output after 3 attempts | Present partial output to AC; identify which sections are missing | Escalate to orchestrator with agent failure details |
| AC rejects instruments (Phase 4) | AC selects "Reject" | Identify specific issues; return to Phase 3 with revised brief | After 3 rejection cycles, escalate |
| Raw data is insufficient for synthesis | Phase 7 receives fewer data points than needed for pattern detection | Report data limitations; produce findings with Low confidence labels | Recommend additional data collection before acting on findings |
| Conflicting participant data | Synthesis reveals contradictory patterns across segments | Document the contradiction explicitly; present both interpretations | AC decides whether to commission follow-up research |
| No raw data provided | Phase 7 invoked but AC has not provided data | Remind AC that data collection is their responsibility; offer data capture templates | Pause until data arrives; do not fabricate |
