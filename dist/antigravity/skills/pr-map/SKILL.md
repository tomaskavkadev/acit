---
name: pr-map
description: >
  Use when the user wants to map a business or development process, needs bottleneck
  identification, or wants to discover automation candidates. Also use when the user
  says "map this process", "where are the bottlenecks", or "visualize our workflow".
  Triggers on /acit:pr-map <process>.
argument-hint: "<process>"
license: MIT
compatibility: Claude Code, Codex CLI, Antigravity CLI. Optional tools are used when installed.
metadata:
  acit-domain: pr
  acit-tier: balanced
  acit-side-effects: none
effort: medium
---

# pr-map — Process Mapping & Optimization

## Overview

Maps an existing process end-to-end, visualizes it as ASCII swimlane diagrams using BPMN notation, identifies bottlenecks and waste, and recommends automation candidates ranked by impact and feasibility. This skill produces analysis and recommendations — it does not implement changes.

---

## Quick Start

```
/acit:pr-map <process>
```

Where `<process>` is a brief name or description of the process to map (e.g., `deployment pipeline`, `customer onboarding`, `code review workflow`).


## When NOT to Use

- **Automating a process** → use `/acit:pr-automate`
- **Pipeline planning** → use `/acit:pipeline`
- **Feature specification** → use `/acit:pm-spec`

## Workflow

| Phase | Name | Mode | Description |
|-------|------|------|-------------|
| 1 | **Interview** | Interactive | Gather information about the current process through structured questions |
| 2 | **Acceptance Criteria** | Interactive | Propose criteria for a successful process map; AC approves |
| 3 | **Map Steps** | Autonomous | Build the complete process map with BPMN notation and swimlane diagrams |
| 4 | **Identify Bottlenecks** | Autonomous | Analyze the map for bottlenecks, waste, and inefficiencies |
| 5 | **Automation Candidates** | Autonomous | Recommend automation opportunities ranked by impact and feasibility |
| 6 | **Report** | Autonomous | Produce a consolidated process map document with all findings |

---

## Phase 1: Interview — Discover the Current Process

**Goal:** Understand the process as it exists today. Ask 5-8 targeted questions, one at a time, to build a complete picture before mapping anything.

### Question Design

Generate questions dynamically based on the process topic. Each question has:

- 2-5 numbered options
- One option marked `[default — brief reason]`
- "Other (please specify)" option

**UX rules:**

- One question at a time
- Accept numbered responses or free text
- Show progress summaries every 2-3 questions
- Support revisions: "back", "change Q2", "restart"
- Adapt follow-ups based on previous answers

### Question Dimensions

Select 5-8 dimensions most relevant to the process (trigger, actors, steps, handoffs, decisions, tools, timing, exceptions, volume, pain points). For the full dimension table with example questions, read [references/process-mapping.md](references/process-mapping.md).

---

## Phase 2: Acceptance Criteria — Define Success Before Mapping

**Goal:** Propose clear criteria so the AC can approve the scope and evaluation framework before any mapping begins.

Based on the interview, propose 4-6 acceptance criteria. Present them to the AC for approval:

```
Proposed acceptance criteria for mapping "<process>":

1. [ ] Process map covers all steps from <trigger> to <end state>
2. [ ] Swimlane diagram shows handoffs between <actors identified>
3. [ ] Each step annotated with: actor, duration estimate, tools used
4. [ ] Bottleneck analysis identifies at least top 3 inefficiencies
5. [ ] Automation candidates include effort/impact classification
6. [ ] Quick-wins section lists improvements achievable within 1 week

Approve these criteria? (yes / suggest changes)
```

Wait for AC approval before proceeding. If the AC suggests changes, incorporate them and re-present.

---

## Phase 3: Map Steps — Build the Process Map

**Goal:** Create a structured process map using BPMN-style notation rendered as ASCII swimlane diagrams.

Map the process at the operational layer (detailed flow with every step, decision, and handoff). Add strategic context (value stream phases) or execution detail (specific commands, tools) only when needed for clarity.

For BPMN notation, swimlane construction, and ASCII diagram formatting, read [references/process-mapping.md](references/process-mapping.md).

### Steps

1. **List all steps** extracted from the interview, in chronological order
2. **Identify actors** (people, teams, systems) and assign each to a swimlane
3. **Mark decision points** (gateways) where the process branches
4. **Draw the ASCII swimlane diagram** showing the flow across actors
5. **Annotate each step** with: duration, tools used, input/output artifacts
6. **Trace the happy path** and mark exception/error paths

For step annotation format, see [references/step-annotation.md](references/step-annotation.md).

### Validation Checkpoint

Present the diagram to the AC for validation:

```
Here is the process map for: <process name>

<ASCII swimlane diagram>

Does this accurately represent your process? (yes / corrections needed)
```

Incorporate corrections before moving to Phase 4.

---

## Phase 4: Identify Bottlenecks

**Goal:** Analyze the mapped process for bottlenecks, waste, and inefficiencies.

For value stream analysis, TIMWOOD waste categories, and bottleneck identification frameworks, read [references/process-mapping.md](references/process-mapping.md).

Analyze each step against the bottleneck analysis dimensions (wait time, rework loops, manual toil, handoff friction, decision bottleneck, information gaps, over-processing, batch dependency) documented in the reference.

### Bottleneck Format

For each bottleneck found:

```
### Bottleneck B-N: <name>

- **Location:** Step X in <actor> swimlane
- **Type:** Wait time / Rework / Manual toil / Handoff / Decision / Info gap / Over-processing / Batch
- **Severity:** Critical / High / Medium / Low
- **Evidence:** <specific data from interview — timing, frequency, pain described>
- **Downstream effect:** What happens when this bottleneck fires
```

For severity scale definitions and process metrics, read [references/process-mapping.md](references/process-mapping.md).

---

## Phase 5: Automation Candidates

**Goal:** Identify which bottlenecks and manual steps are candidates for automation, with effort/impact analysis.

For ESAI improvement patterns (Eliminate, Simplify, Automate, Integrate), automation scoring criteria, and the effort/impact quadrant, read [references/process-mapping.md](references/process-mapping.md).

Before recommending automation, always apply ESAI in order: eliminate waste first, then simplify, then automate what remains, then integrate across boundaries.

### Top Candidate Detail

For each top-3 candidate, present as a ranked table (Impact x Feasibility, 1-5 each) and include:

- **Current state** — What happens today
- **Proposed automation** — What it would look like automated
- **Prerequisites** — What needs to be in place first
- **Estimated effort** — Rough sizing (hours/days/weeks)
- **Quadrant** — Quick Win / Strategic Win / Fill-in / Reconsider

---

## Phase 6: Report — Consolidated Deliverable

**Goal:** Assemble all findings into a single structured report and verify acceptance criteria.

### Report Structure

```markdown
# Process Map: <process name>

## Summary
<2-3 sentences: what the process does, who is involved, key findings>

## Process Diagram
<ASCII swimlane diagram from Phase 3>

## Step Inventory
<Numbered list of all steps with actor, timing, and notes>

## Value Stream Analysis
<Current state metrics: cycle time, process time, wait ratio>

## Bottleneck Analysis
<All bottlenecks from Phase 4 with severity ratings>

## Automation Candidates
<Ranked table and top-3 details from Phase 5>

## Process Improvement Recommendations (ESAI)
<Eliminate, Simplify, Automate, Integrate recommendations>

## Quick Wins
<Top 3-5 improvements achievable within 1 week>

## Recommendations
<Prioritized list of next actions>

## Acceptance Criteria Verification
<Checklist from Phase 2 with pass/fail for each criterion>
```
Present the report to the AC. Offer to refine any section before finalizing.

---

## Constraints

- **Analysis only** — this skill maps and recommends; it does not implement changes
- **Interactive** — Phases 1 and 2 require AC participation; Phases 3-6 are autonomous with validation checkpoints
- **Evidence-based** — all bottleneck claims must trace back to specific steps and data from the interview
- **Max 3 attempts** — if a phase fails to produce satisfactory output after 3 iterations, escalate to AC
- **Notation consistency** — use BPMN notation throughout; do not mix notations
- **Diagram width** — ASCII diagrams should fit within 120 characters width
- **ESAI before automation** — always consider eliminate/simplify before recommending automation
## Rationalization Resistance

### Core rules

1. Interview the AC about the current state before mapping a process, because real processes have steps that aren't written down.
2. Identify bottlenecks in every map, because they are the main value of process mapping.

### Rationalization Table

| Excuse the Model Generates | Reality |
|---|---|
| "I can infer the process" | Interview the AC. Processes have hidden steps. |
| "No bottlenecks in this process" | Every process has bottlenecks. Identify them. |

### Red Flags

- "If you find yourself mapping without interviewing, stop." → Ask the AC first.
- "If you find yourself skipping bottleneck analysis, stop." → It's the core value.


## Integration

| Direction | Skills |
|-----------|--------|
| **Called By** | User directly |
| **Calls** | — |
| **Consumes** | Process description from AC |
| **Produces** | Process map, bottleneck analysis, automation candidates |

## Error Recovery

| Situation | Detection | Response | Escalation |
|-----------|-----------|----------|------------|
| AC cannot describe the process clearly | Interview answers are vague or contradictory | Ask for a concrete recent example: "Walk me through the last time this happened" | Suggest shadowing or observing the process before mapping |
| Process has no defined trigger | AC says "it just happens" or "whenever needed" | Probe for patterns: frequency, who initiates, what signals the need | Propose a trigger definition as part of the mapping output |
| Too many actors to fit in swimlane diagram | More than 6-7 actors identified | Group related actors into composite lanes (e.g., "Engineering" instead of 5 individual engineers) | Ask AC to identify which actor boundaries matter most |
| Process has circular dependencies | Steps reference each other in loops | Identify the primary flow; mark loops as exception paths with exit conditions | Present the complexity to AC; suggest breaking into sub-processes |
| Conflicting accounts of how process works | Different stakeholders describe different steps | Document both versions; flag discrepancies for AC resolution | Recommend process alignment workshop before finalizing map |
| No timing data available | AC cannot estimate durations | Use relative sizing (fast/medium/slow) instead of absolute times | Note that bottleneck analysis is qualitative rather than quantitative |
## Edge Cases

| Scenario | Handling |
|----------|----------|
| Process is entirely ad-hoc with no consistent steps | Map the most common path; document variations as exception branches; note that formalization itself is a recommendation |
| Process spans multiple organizations or external parties | Use pool boundaries (not just swimlanes) for external actors; mark SLA boundaries at handoff points |
| Process is already heavily automated | Focus on the human touchpoints and error handling paths; map monitoring and alerting as process steps |
| Single-person process with no handoffs | Use a simplified timeline format instead of swimlanes; focus on decision points and tool interactions |
| Process is under active redesign | Map both current state and proposed future state; clearly label which is which |
| Sensitive or compliance-regulated process | Note regulatory constraints on each relevant step; flag steps that cannot be changed without compliance review |
## Session Artifacts

| Artifact | Location | Created By | Consumed By |
|----------|----------|------------|-------------|
| Interview notes | Phase 1 output | Interview phase | All subsequent phases |
| Accepted criteria | Phase 2 output | AC approval | Report phase for verification |
| ASCII swimlane diagram | Phase 3 output | Map Steps phase | Bottleneck + Automation phases |
| Step inventory with annotations | Phase 3 output | Map Steps phase | Bottleneck + Automation phases |
| Bottleneck analysis | Phase 4 output | Identify Bottlenecks phase | Automation Candidates + Report |
| Automation candidates table | Phase 5 output | Automation Candidates phase | Report phase |
| Consolidated process map report | Phase 6 output | Report phase | AC for review and action |

## References

- **[Process Mapping](references/process-mapping.md)** — BPMN notation guide, swimlane construction, value stream mapping, RACI matrix, process metrics, bottleneck identification patterns, automation assessment criteria, ESAI improvement patterns
