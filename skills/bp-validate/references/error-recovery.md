# Error Recovery — bp-validate

## Rationalization Resistance

### Core rules

1. **Issue a Go recommendation only with evidence from all three research agents**, because a Go missing market, competitor or ICP evidence rests on assumptions.
2. **Run the pre-mortem exercise**, because it surfaces failure modes before the AC commits.

### Rationalization Table

| Excuse the Model Generates | Reality |
|---|---|
| "The market is obviously big" | Quantify it. TAM/SAM/SOM with sources. |
| "No competitors means it's a green field" | No competitors may mean no market. Investigate. |
| "The AC already did their research" | Run the agents anyway. Fresh data beats stale assumptions. |

### Red Flags

- Writing Go without agent evidence → wait for all three agents to report.
- Skipping the pre-mortem → run it; pre-mortems catch blind spots.


## Integration

| Direction | Skills |
|-----------|--------|
| **Called By** | `run` (Steps 0.1, 1.2) |
| **Calls** | `market-researcher` (agent), `competitor-analyst` (agent), `icp-researcher` (agent) |
| **Consumes** | Idea description, `.acit/company-brain/*` |
| **Produces** | Validation report, Go/No-Go recommendation |

## Error Recovery

| Situation | Detection | Response | Escalation |
|-----------|-----------|----------|------------|
| Agent returns empty results | Findings section is blank or contains only boilerplate | Retry with alternative search queries (up to 3 attempts) | Present partial results to AC with gap explanation |
| Conflicting agent findings | Market researcher and competitor analyst contradict each other | Flag contradiction explicitly in Phase 4 synthesis | Ask AC to adjudicate or commission deeper dive |
| Idea too vague to research | Phase 1 cannot identify core problem or target audience | Ask 2-3 clarifying questions; if still vague, propose a narrower scope | Reject with explanation of what information is needed |
| All agents return low confidence | Every agent self-assesses as Low confidence | Do not proceed to Go/No-Go; present findings as exploratory | Recommend primary research (interviews, surveys) before validation |
| AC rejects criteria 3+ times | Phase 2 loops without convergence | Summarize the disagreements and propose a minimal viable criteria set | Suggest the idea may need reframing before validation |
| Research sources unavailable | Paywalled data, region-restricted content, dead links | Use proxy metrics and alternative sources; document what was inaccessible | Note data gaps in final recommendation with impact assessment |
