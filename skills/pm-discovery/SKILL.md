---
name: pm-discovery
description: >
  Use when the user needs to frame a problem before solutioning, wants stakeholder
  analysis, or needs an initiative brief. Also use when the user says "what problem
  are we solving", "who are the stakeholders", or "frame this initiative".
  Triggers on /acit:pm-discovery <initiative>.
disable-model-invocation: true
argument-hint: "<initiative>"
license: MIT
compatibility: Claude Code, Codex CLI, Antigravity CLI. Optional tools are used when installed.
metadata:
  acit-domain: pm
  acit-tier: balanced
  acit-side-effects: none
effort: medium
---

# pm-discovery --- Problem Framing & Initiative Brief

## Overview

Frames the problem space before solutioning through interactive questioning. Produces a structured initiative brief with stakeholders, constraints, and success metrics.

## Purpose

This skill exists to frame problems before anyone jumps to solutions. A well-framed problem eliminates wasted effort downstream --- without it, teams build the wrong thing, miss key stakeholders, or solve symptoms instead of root causes.

The output is an initiative brief that feeds into `ur-research`, `pm-spec`, `outcome`, and `bp-validate`. No code is written, no solution is proposed. The brief captures the problem space, the people affected, the constraints, and how success will be measured.

---

## Quick Start

```
/acit:pm-discovery <initiative>
```

## When NOT to Use

- **Feature specification** → use `/acit:pm-spec`
- **Requirements gathering** → use `/acit:de-brainstorm`
- **Market validation** → use `/acit:bp-validate`
- **User research** → use `/acit:ur-research`

## Workflow

| Phase | Name | Mode | Description |
|-------|------|------|-------------|
| 1 | **Context** | Autonomous | Read Company Brain, scan active outcomes, gather strategic alignment |
| 2 | **Problem Framing** | Interactive | Who has the problem, how they cope today, why now, what changes if solved |
| 3 | **Acceptance Criteria** | Interactive | AC approves criteria for the discovery output |
| 4 | **Stakeholder & Constraint Analysis** | Autonomous | Stakeholders, dependencies, constraints, risks, timeline |
| 5 | **Initiative Brief** | Autonomous | Synthesize structured initiative brief |
| 6 | **Review** | Interactive | AC approves or revises the brief |

---

## Phase 1: Context Gathering (Autonomous)

**Goal:** Build a foundation of what the organization already knows before asking the AC any questions. Uninformed questions waste the AC's time and produce shallow framing.

### Steps

See [references/steps.md](references/steps.md) for details.
#
## Rationalization Resistance

### Iron Laws

1. **NEVER skip the interactive questioning phase. Problem framing requires AC input.**
2. **NEVER produce a brief without constraints analysis.**

### Rationalization Table

| Excuse the Model Generates | Reality |
|---|---|
| "The problem is obvious" | Obvious to whom? Frame it properly. |
| "We can skip stakeholder analysis" | Unknown stakeholders become surprise blockers. |

### Red Flags

- "If you find yourself writing a brief without AC questions, STOP." → Ask first.
- "If you find yourself omitting constraints, STOP." → Constraints shape the solution space.

## Integration

| Direction | Skills |
|-----------|--------|
| **Called By** | `run` (Step 2.1) |
| **Calls** | — |
| **Consumes** | `.acit/company-brain/*`, `.acit/outcomes/<slug>/outcome.md` |
| **Produces** | Initiative brief, stakeholder map, constraints |

## Output

Summarize findings internally. Do not produce a file yet --- this context shapes Phase 2 questions.

### Transition

Announce: "Context gathered. I have background on [summary]. Starting problem framing questions."

---

## Phase 2: Problem Framing (Interactive)

**Goal:** Understand the problem space through structured questioning. The AC holds domain knowledge that no amount of document-reading can replace --- this phase extracts it.

Use sequential thinking to generate 5-7 questions tailored to the initiative and the context gathered in Phase 1. Do not use a fixed question list.

### Question Dimensions

See [references/question-dimensions.md](references/question-dimensions.md) for the universal dimensions.

#### Archetype-Aware Question Generation

Before generating questions, check whether the request has a detected archetype (from the Execution Plan's Scope section, or from the initiative description). If an archetype is detected, supplement the universal dimensions with archetype-specific discovery dimensions from [../shared-references/intake-contract.md](../shared-references/intake-contract.md).

For example:
- **Website / public web** → add dimensions for design expectations, SEO intent, content scope, audience and desired action, technical targets (responsiveness, accessibility, Core Web Vitals)
- **Backend / API** → add dimensions for consumers (internal/external), compatibility constraints, SLA expectations, data model changes, migration/rollback
- **App / SaaS** → add dimensions for user roles, primary workflows, onboarding expectations, integrations, instrumentation

Ensure problem framing captures the **quality bar** and **constraints** relevant to the archetype — not just the generic problem owner and desired state. The initiative brief must reflect these archetype-specific concerns so downstream skills (de-brainstorm, pm-spec) can consume them.

### UX Rules

- **One question at a time** --- present with 2-5 numbered options, one marked `[default --- brief reason]`, plus "Other (please specify)"
- Accept numbered responses or free text
- Show a progress summary every 2-3 questions: "So far: [brief synthesis]..."
- Support revisions: "back", "change Q2", "restart"
- Adapt follow-ups based on previous answers --- this is a conversation, not a survey
- If the AC says "skip" or "not sure", record that and move on

### Transition

Announce: "Problem framing complete. Proposing acceptance criteria for the initiative brief."

---

## Phase 3: Acceptance Criteria (Interactive)

**Goal:** Agree on what "done" looks like for the initiative brief before spending effort producing it. This prevents misalignment between what the AC expects and what gets delivered.

For the full AC Gate pattern, see [Acceptance Criteria Pattern](../shared-references/acceptance-criteria-pattern.md).

### Process

See [references/process.md](references/process.md) for details.
### Transition

Announce: "Criteria approved. Running stakeholder and constraint analysis."

---

## Phase 4: Stakeholder & Constraint Analysis

See [references/phase-4-stakeholders.md](references/phase-4-stakeholders.md) for the full stakeholder analysis process.

## Phase 5: Initiative Brief

See [references/phase-5-brief.md](references/phase-5-brief.md) for brief structure and output format.

# Initiative Brief: <Initiative Name>

**Created:** <date>
**Status:** Draft
**AC:** <name if known>

---

## Problem Statement

<2-3 sentences: Who has the problem, what the problem is, and why it matters.
Use the format: "[Problem owners] currently [current painful state] because
[root cause]. This results in [measurable impact]." >

## Context & Background

<Strategic context from Phase 1. Why this aligns with company goals.
Prior attempts and what was learned.>

## Current State

<How people cope today. Workarounds, costs, pain points.
Quantify where possible.>

## Desired State

<What "solved" looks like. What changes for the problem owners.
Be concrete without prescribing a solution.>

## Why Now

<The trigger or urgency. What happens if delayed. Market timing,
competitive pressure, regulatory deadlines, or internal momentum.>

## Target Users / Problem Owners

<Who experiences this problem. Segments, roles, or personas.
How they describe the problem in their own words.>

## Stakeholder Map

| Stakeholder | Role (RACI) | Interest Level | Influence Level | Key Concern |
|-------------|-------------|----------------|-----------------|-------------|
| <name/role> | R/A/C/I     | High/Med/Low   | High/Med/Low    | <concern>   |

## Success Metrics

| Metric | Current Baseline | Target | Timeframe | Measurement Method |
|--------|-----------------|--------|-----------|-------------------|
| <metric> | <current> | <target> | <timeframe> | <how measured> |

## Constraints

| Category | Constraint | Impact on Initiative |
|----------|-----------|---------------------|
| Technical | <constraint> | <impact> |
| Business | <constraint> | <impact> |
| Organizational | <constraint> | <impact> |
| External | <constraint> | <impact> |

## Dependencies

### This Initiative Depends On
- <prerequisite> --- <why needed>

### Depends on This Initiative
- <downstream initiative> --- <what it needs from us>

## Risk Register

| Risk | Likelihood | Impact | Mitigation |
|------|-----------|--------|------------|
| <risk> | H/M/L | H/M/L | <mitigation strategy> |

## Scope Boundaries

### In Scope
- <item>

### Out of Scope
- <item> --- <reason>

## Recommended Next Steps

1. <next action> --- feeds into `<skill>`
2. <next action>
3. <next action>
```

### Quality Checks

Before presenting the brief, verify against the approved acceptance criteria from Phase 3:

- Every Must Have criterion is addressed with evidence
- Problem statement follows the template: "[Who] currently [pain] because [cause]. This results in [impact]."
- Success metrics are measurable (not "improve customer satisfaction" but "increase NPS from X to Y within 6 months")
- Stakeholder map includes at minimum: problem owners, decision makers, and affected parties
- Constraints are categorized, not listed as a flat dump
- Risks include mitigation strategies, not just identification

### Transition

Announce: "Initiative brief drafted. Ready for review."

---

## Phase 6: Review (Interactive)

**Goal:** The AC validates the brief against the approved acceptance criteria and provides final approval or revision requests.

### Process

1. Present the brief to the AC with a summary: "Here is the initiative brief for [initiative]. Key highlights: [2-3 bullets]."

2. Walk through the acceptance criteria checklist:
   - Check off each Must Have criterion with evidence from the brief
   - Note any Should Have criteria that were included
   - Confirm Won't Do boundaries are respected

3. Ask: "Approve, request revisions, or reject?"

4. If revisions requested:
   - Apply changes to the brief
   - Re-verify against acceptance criteria
   - Present the updated version
   - Repeat until approved

5. On approval:
   - Update brief status from "Draft" to "Approved"
   - Announce recommended next steps with specific skill invocations

For the completion summary template, see [references/completion-summary.md](references/completion-summary.md).

### Files Created

| File | Location | Created In | Content |
|------|----------|------------|---------|
| Initiative brief | `.acit/briefs/YYYYMMDD-<slug>.md` | Phase 5 | Full initiative brief with problem statement, stakeholder map, constraints, risks, success metrics |

### Downstream Consumption

| Downstream Skill | What It Receives | How It Finds the File |
|-----------------|-----------------|----------------------|
| `ur-research` | Problem statement, target users, open questions about user behavior | Reads `.acit/briefs/` for briefs matching the initiative slug |
| `pm-spec` | Initiative brief as the foundation for product specification | Reads `.acit/briefs/` and links via `metadata.json` upstream references |
| `outcome` | Success metrics and stakeholder map for outcome definition | Reads success metrics table and stakeholder map from the brief |
| `bp-validate` | Constraints, risks, and success metrics for business validation | Reads constraints table, risk register, and success metrics from the brief |

</session_artifacts>

## References

- **[Problem Framing](references/problem-framing.md)** --- Framing techniques: Jobs-to-Be-Done, 5 Whys, SCAMPER, assumption mapping, Opportunity Solution Trees, problem statement templates, current vs. desired state analysis
- **[Stakeholder Analysis](references/stakeholder-analysis.md)** --- RACI, power/interest grid, constraint taxonomy, risk scoring, dependency mapping
- **[Acceptance Criteria Pattern](../shared-references/acceptance-criteria-pattern.md)** --- Standard AC Gate pattern used across all skills
