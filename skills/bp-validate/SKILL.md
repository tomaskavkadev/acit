---
name: bp-validate
description: >
  Use when the user has a business idea and needs market validation, competitor
  analysis, ICP definition, or a Go/No-Go recommendation. Also use when the user
  says "is this viable", "who are the competitors", or "should we build this".
  Triggers on /acit:bp-validate <idea>.
disable-model-invocation: true
argument-hint: "<idea>"
license: MIT
compatibility: Claude Code, Codex CLI, Antigravity CLI. Optional tools are used when installed.
metadata:
  acit-domain: bp
  acit-tier: frontier
  acit-side-effects: none
effort: high
---

# bp-validate — Business Idea Validation

## Overview

Takes a raw business idea and runs it through a rigorous validation pipeline. Three parallel research agents gather market intelligence, competitive landscape, and customer insights. Their findings feed a structured synthesis that produces a Go/No-Go recommendation backed by evidence, not intuition.

---

## Constraints

- **No implementation** — this skill validates ideas, it does not build them
- **Evidence over opinion** — every claim requires a citation or data point
- **AC controls the gate** — no research begins without AC approval of criteria
- **Max 3 attempts** per agent subtask before escalation
- **Agent independence** — agents do not read each other's outputs during Phase 3; cross-referencing happens only in Phase 4
- **Confidence scoring required** — every finding must carry a confidence level (High / Medium / Low) with rationale
- **Signal vs noise** — early validation data is noisy; require triangulation from 2+ independent sources before treating a data point as a signal
## Rationalization Resistance

### Iron Laws

1. **NEVER issue a Go recommendation without evidence from all three research agents.**
2. **NEVER skip the pre-mortem exercise.**

### Rationalization Table

| Excuse the Model Generates | Reality |
|---|---|
| "The market is obviously big" | Quantify it. TAM/SAM/SOM with sources. |
| "No competitors means it's a green field" | No competitors may mean no market. Investigate. |
| "The AC already did their research" | Run the agents anyway. Fresh data beats stale assumptions. |

### Red Flags

- "If you find yourself writing Go without agent evidence, STOP." → All three agents must report.
- "If you find yourself skipping the pre-mortem, STOP." → Pre-mortems catch blind spots.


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
## Edge Cases

- **Empty input**: If `<idea>` is blank or a single word, ask for a one-sentence problem statement before proceeding to Phase 1
- **Conflicting context**: If the user provides contradictory information (e.g., "B2B SaaS for consumers"), surface the contradiction and ask for clarification rather than guessing
- **Partial completion**: If one agent completes but others stall, proceed to synthesis with available data; clearly mark which dimensions lack evidence
- **Pre-existing validation**: If the user already has market research or competitor data, incorporate it as a source rather than duplicating the work
- **Extremely niche markets**: If TAM is below $10M, note that traditional market sizing may not apply; shift to bottom-up estimation and proxy signals
- **Regulated industries**: Flag if the idea operates in a regulated space (healthcare, finance, legal) as this affects timeline, cost, and competitive dynamics
---

## Quick Start

```
/acit:bp-validate <idea>
```


## When NOT to Use

- **Already validated, need to build** → use `/acit:run`
- **Need KPIs** → use `/acit:bp-metrics`
- **User research** → use `/acit:ur-research`
- **Technical feasibility** → use `/acit:de-architecture`

## Workflow

| Phase | Name | Mode | Description |
|-------|------|------|-------------|
| 1 | **Intake** | Interactive | Parse idea, clarify scope, propose acceptance criteria for AC approval |
| 2 | **AC Gate** | Interactive | Present acceptance criteria; AC approves, adjusts, or rejects |
| 3 | **Parallel Research** | Autonomous | Spawn 3 agents: market researcher, competitor analyst, ICP researcher |
| 4 | **Synthesis** | Autonomous | Merge agent findings, build value proposition, score viability |
| 5 | **Recommendation** | Interactive | Present Go/No-Go with evidence summary; AC confirms or requests deeper dives |

---

<research_phase name="intake">

## Phase 1: Intake

Parse the `<idea>` argument. Use sequential thinking to identify:

- **Core problem** the idea solves
- **Target audience** (initial hypothesis)
- **Revenue model** (if implied)
- **Key assumptions** that need validation
- **Riskiest assumption** — the single assumption that, if wrong, kills the idea

Ask the user 2-3 clarifying questions if the idea is ambiguous. Accept brief answers. Do not over-question — the research agents will fill gaps.

Draft **acceptance criteria** for the validation. These define what "validated" means for this specific idea:

- Minimum market size threshold (TAM)
- Number of direct competitors identified
- ICP confidence level
- Value proposition differentiation score

### Pre-Mortem Exercise

See [references/pre-mortem-exercise.md](references/pre-mortem-exercise.md) for details.
## Phase 2: AC Gate

Present the proposed acceptance criteria to the user (the AC). Format as a numbered checklist:

```
Proposed Acceptance Criteria for: <idea>

1. Market size: TAM >= $X based on >=2 data sources
2. Competitors: >=5 identified with feature comparison matrix
3. ICP: >=1 validated persona from >=3 source types
4. Value prop: Clear differentiation from top 3 competitors
5. Go/No-Go: Evidence-based recommendation with confidence score

Approve, adjust, or reject?
```

The AC may modify thresholds, add criteria, or remove criteria. Lock the AC before proceeding. No research begins until AC approval.

</research_phase>

---

<research_phase name="parallel_research">

## Phase 3: Parallel Research

Spawn **3 agents in parallel** using subagents. Each agent receives:

- The idea brief from Phase 1
- The locked acceptance criteria from Phase 2
- Its specific research mandate and reference material

### Agent Assignments

| Agent | Role | Reference | Key Deliverable |
|-------|------|-----------|-----------------|
| **Market Researcher** | TAM/SAM/SOM sizing, trends, data | [../../agents/market-researcher.md](../../agents/market-researcher.md) | Market sizing report with >=3 trends |
| **Competitor Analyst** | Competitive landscape, positioning | [../../agents/competitor-analyst.md](../../agents/competitor-analyst.md) | Competitor matrix with >=5 entries |
| **ICP Researcher** | Customer segments, jobs-to-be-done | [../../agents/icp-researcher.md](../../agents/icp-researcher.md) | Validated ICP from >=3 sources |

Each agent works independently. If an agent hits a dead end after 3 attempts on a subtask, it escalates to the AC with what it found and what it could not find.

### Agent Output Format

Each agent produces a structured markdown report with:

- **Findings** — the core research output
- **Confidence** — self-assessed confidence (High / Medium / Low) with rationale
- **Gaps** — what could not be determined and why
- **Sources** — all citations with URLs
- **Pre-mortem check** — which pre-mortem hypotheses were confirmed, refuted, or remain untested

For lean validation methods, see [references/lean-validation.md](references/lean-validation.md).

## Phase 4: Synthesis

Once all 3 agents complete, synthesize their findings:

### 4.1 Cross-Reference

- Do market trends align with the ICP's pain points?
- Do competitors validate the market exists, or saturate it?
- Does the ICP's willingness-to-pay support the revenue model?

Flag contradictions between agents (e.g., market researcher says growing market, competitor analyst says consolidating incumbents).

### 4.2 Confidence Scoring

For each synthesis finding, assign a confidence score using this methodology:

| Confidence Level | Criteria | Action |
|-----------------|----------|--------|
| **High** | 3+ independent sources agree; quantitative data available | Use in Go/No-Go scoring |
| **Medium** | 2 sources agree or 1 strong quantitative source | Use with caveat; flag for validation |
| **Low** | Single source, qualitative only, or contradictory data | Do not use for Go/No-Go; recommend further research |

### 4.3 Value Proposition Design

Using the synthesized research, build the value proposition. For the framework and templates, read [references/value-proposition.md](references/value-proposition.md).

- Map ICP jobs/pains/gains to the idea's features
- Position against the top 3 competitors
- Draft a positioning statement
- Score differentiation (1-10) with justification

For the viability scorecard template, see [references/viability-scorecard.md](references/viability-scorecard.md).

### 4.4 Barrier Classification

Classify every blocker or constraint surfaced during synthesis per [../shared-references/barrier-taxonomy.md](../shared-references/barrier-taxonomy.md). Default is Assumed. Mutable blockers are candidates for solving, not accepting.

## Phase 5: Recommendation

Present the Go/No-Go recommendation to the AC:

### Go Recommendation
If overall score >= 7 and no dimension scores below 4:
- Summarize the opportunity
- Highlight top 3 strengths
- List key risks with mitigations
- Suggest next validation steps (customer interviews, MVP scope, etc.)

### No-Go Recommendation
If overall score < 5 or any dimension scores below 3:
- Explain the primary blockers
- Identify what would need to change for reconsideration
- Suggest pivots if the research reveals adjacent opportunities

For conditional Go criteria, see [references/conditional-go.md](references/conditional-go.md).

## Session Artifacts

| Artifact | Created By | Location | Consumed By |
|----------|-----------|----------|-------------|
| Idea brief + acceptance criteria | Phase 1-2 | Session output | All Phase 3 agents |
| Market research report | Market Researcher agent | Agent output | Phase 4 synthesis |
| Competitor analysis report | Competitor Analyst agent | Agent output | Phase 4 synthesis |
| ICP research report | ICP Researcher agent | Agent output | Phase 4 synthesis |
| Value proposition canvas | Phase 4 synthesis | Session output | Phase 5 recommendation |
| Viability scorecard | Phase 4 synthesis | Session output | Phase 5 recommendation |
| Go/No-Go recommendation | Phase 5 | Session output | AC decision; downstream `bp-metrics` or `bp-pivot` |

</session_artifacts>

## Output Format

The final deliverable is a structured markdown document:

```
## Validation Report: <Idea>

### Idea Brief
- Core problem, target audience, revenue model, key assumptions

### Pre-Mortem Hypotheses
- Top 3 failure scenarios and their test results

### Market Research Summary
- TAM/SAM/SOM, trends, timing assessment

### Competitive Landscape
- Competitor matrix, positioning map, moat analysis

### ICP Profile
- Primary persona, JTBD, pain/gain map

### Value Proposition
- Canvas, positioning statement, differentiation score

### Viability Scorecard
- Dimension scores with evidence

### Recommendation
- Go / No-Go / Conditional Go with rationale
- Next steps or kill criteria
- Recommended lean validation experiments (if applicable)

### Confidence Assessment
- Overall confidence, strongest evidence, biggest gaps
```
---

## References

- **[Market Research](references/market-research.md)** — TAM/SAM/SOM frameworks, market sizing methods, trend identification
- **[Competitor Analysis](references/competitor-analysis.md)** — Competitor matrix, feature comparison, positioning maps, moat analysis
- **[ICP Framework](references/icp-framework.md)** — Jobs-to-be-done, pain/gain mapping, persona creation, buyer journey
- **[Value Proposition](references/value-proposition.md)** — Value Proposition Canvas, positioning statement templates
- **[Barrier Taxonomy](../shared-references/barrier-taxonomy.md)** — Blocker classification: assumed, mutable, temporal, immutable
