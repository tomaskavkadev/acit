# Error Recovery — ux-design

## Rationalization Resistance

### Iron Laws

1. **NEVER design without loading the spec or requirements first.**
2. **NEVER skip the heuristic review phase.**

### Rationalization Table

| Excuse the Model Generates | Reality |
|---|---|
| "Standard layout works" | Load requirements first. Design serves the spec. |
| "The wireframes look good, skip review" | Heuristic review catches usability issues. |

### Red Flags

- "If you find yourself designing without a spec, STOP." → Requirements first.
- "If you find yourself skipping the heuristic review, STOP." → Review is mandatory.


## Integration

| Direction | Skills |
|-----------|--------|
| **Called By** | `run` (Step 3.3) |
| **Calls** | `usability-reviewer` (agent), `ux-consistency-checker` (agent) |
| **Consumes** | Spec from `pm-spec` or `de-brainstorm`, design system from `ds-system` |
| **Produces** | IA, user flows, wireframes, interaction patterns, design spec |

## Error Recovery

| Situation | Detection | Response | Escalation |
|-----------|-----------|----------|------------|
| No feature spec found | Phase 1 fails to locate `07-requirements.md` or `06-brainstorm.md` | Ask AC to provide the feature description or point to the correct session directory | If AC cannot provide spec, abort with clear message |
| User research data missing | Phase 1 finds no `ur-research` output in session | Proceed with expert judgment; flag every assumption with `[ASSUMPTION]` tag | Recommend running `ur-research` before finalizing design |
| AC rejects criteria (Phase 2) | AC selects "Reject" | Ask AC for specific objections; revise criteria and re-present | After 3 rejections, escalate to orchestrator with summary of disagreements |
| AC rejects flows (Phase 4) | AC selects "Reject" | Identify which flows are rejected and why; revise and re-present | After 3 rejections, escalate to orchestrator |
| Heuristic review produces FAIL verdict | Agent returns catastrophic findings | Present catastrophic issues to AC; redesign affected screens before proceeding to Phase 8 | If redesign fails to resolve after 2 iterations, escalate |
| Conflicting spec requirements | Two requirements contradict each other in design implications | Document the conflict explicitly; present both options to AC with trade-off analysis | AC decides which requirement takes priority |
| Empty wireframe input | No screens identified from approved flows | Re-examine flows for implicit screens; ask AC to confirm which views are needed | If no screens can be derived, return to Phase 4 |
