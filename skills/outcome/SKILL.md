---
name: outcome
description: >
  Use when the user wants to define a measurable business outcome for a project,
  needs to create SMART goals with acceptance criteria, or when /acit:run needs
  an outcome definition. Also use when the user says "what are we building",
  "define the goal", or "what does success look like". Triggers on /acit:outcome <description>.
disable-model-invocation: true
argument-hint: "<outcome-description>"
license: MIT
compatibility: Claude Code, Codex CLI, Antigravity CLI. Optional tools are used when installed.
metadata:
  acit-domain: core
  acit-tier: balanced
  acit-side-effects: none
effort: medium
---

# outcome — Outcome Definition

## Overview

Transforms a rough outcome idea into a structured, measurable outcome definition aligned with company strategy. The skill ensures every outcome has clear acceptance criteria, risk assessment, and strategic alignment before the AC commits resources.

## When NOT to Use

- **KPI definition** → use `/acit:bp-metrics` (outcome defines the goal; bp-metrics defines how to measure it)
- **Feature specification** → use `/acit:pm-spec` (outcomes are business-level, not feature-level)
- **Outcome already exists** → check `.acit/outcomes/` first; use `/acit:run` to resume
- **Task-level work** → use `/acit:triage` or `/acit:de-implement` (outcomes are strategic, not tactical)
- **Updating an existing outcome** → edit `.acit/outcomes/<slug>/outcome.md` directly

## Quick Start

```
/acit:outcome <description>
```

## Workflow

| Phase | Name | Mode | Description |
|-------|------|------|-------------|
| 1 | **Context** | Autonomous | Read Company Brain, gather strategic context |
| 2 | **Clarify** | Interactive | Ask targeted questions to sharpen the outcome |
| 3 | **Propose** | Autonomous | Draft outcome definition + acceptance criteria |
| 4 | **Acceptance Criteria Gate** | Interactive | AC reviews and approves the proposed outcome |
| 5 | **Write** | Autonomous | Create outcome files in `.acit/outcomes/YYYYMMDD-slug/` |

---

## Workflow Protocol

This skill must behave as a guided definition workflow, not a one-shot outcome draft.

- Announce phase transitions using [../shared-references/workflow-protocol.md](../shared-references/workflow-protocol.md).
- After Phase 1, tell the AC what context was found and that clarification is next.
- Phase 2 and Phase 4 are hard pauses. Ask the AC for input or approval before moving on.
- If the AC rejects or revises, state which phase the workflow returns to instead of silently redoing work.
- After Phase 5, end with `Recommended next:` so the AC knows the next command in the pipeline.

## Phase 1: Context Gathering

**Goal:** Understand the strategic landscape before asking questions.

### Steps

1. Parse `<outcome-description>` from the invocation
2. Generate a slug: kebab-case, max 40 chars
3. Read Company Brain (`.acit/company-brain/`) for:
   - Mission and vision statements
   - Current strategic priorities
   - Red lines and constraints
   - Existing outcomes and their status
4. Invoke the **Strategy Alignment Agent** — read [../../agents/strategy-alignment.md](../../agents/strategy-alignment.md)
   - Agent checks for conflicts with Company Brain
   - Agent identifies relevant strategic priorities
   - If red-line violations detected, **immediately surface to AC and halt**

### Output

Internal context summary (not written to disk). Feeds into Phase 2 question generation.

---

## Phase 2: Interactive Clarification

**Goal:** Sharpen the outcome through 5-7 targeted questions asked one at a time.

For outcome definition frameworks, read [references/outcome-definition.md](references/outcome-definition.md).

### Question Design

Use sequential thinking to generate questions covering:

| Dimension | Focus |
|-----------|-------|
| **Intent** | What specific change do you want to see? What does success look like? |
| **Measurement** | How will we know this outcome is achieved? What metric moves? |
| **Time horizon** | By when should this be achieved? What are the milestones? |
| **Scope** | What is included vs explicitly excluded? |
| **Dependencies** | What must be true before this outcome is achievable? |
| **Stakeholders** | Who benefits? Who is accountable? |
| **Current state** | Where are we today on this dimension? What's the baseline? |

#### Archetype-Specific Supplemental Dimensions

In addition to the 7 universal dimensions above, add 2-3 supplemental questions based on the detected request archetype. These surface critical requirements that generic dimensions miss. For the full archetype question packs, see [../shared-references/intake-contract.md](../shared-references/intake-contract.md).

| Archetype Signal | Supplemental Dimensions to Cover |
|-----------------|----------------------------------|
| **Website / public web** (site, web, page, landing, redesign, refactor + "site") | **Design expectations** — Does a design exist? What visual style? Brand guidelines? **SEO intent** — Is organic search a priority? Rankings to preserve? **Content scope** — Who writes content? What types? Rewrite or migrate? **Audience & action** — Who visits? What should they do? **Technical targets** — Responsive requirements, accessibility level, Core Web Vitals targets? |
| **App / SaaS** (app, feature, dashboard, portal, onboarding) | **User roles** — Different personas or permission levels? **Primary workflows** — Core user journeys? **Instrumentation** — What to measure? Activation, retention, feature usage? |
| **Backend / API** (API, server, backend, database, infra) | **Consumers** — Internal, external, or both? Breaking changes acceptable? **Performance / SLA** — Latency, throughput, uptime expectations? **Data sensitivity** — PII, financial, health data? |
| **Content / marketing** (content, SEO, blog, campaign, marketing) | **Brand voice** — Formal, casual, technical? **Distribution** — Channels and formats? **Measurement** — How to evaluate content effectiveness? |

Use archetype detection from the AC's description or from the Execution Plan's Scope section (if EP.1a ran). If no archetype is obvious, skip supplemental dimensions and rely on the universal set.

### UX Rules

- **One question at a time** with 2-5 numbered options
- Mark one option as `[default — brief reason]`
- Include "Other (please specify)" option
- Accept numbered responses or free text
- Show progress summaries every 2-3 questions
- Support revisions: "back", "change Q2", "restart"
- Adapt follow-ups based on previous answers

---

## Phase 3: Outcome Proposal

**Goal:** Synthesize context and answers into a concrete outcome definition.

For metrics frameworks, read [references/metrics-frameworks.md](references/metrics-frameworks.md).

### Steps

1. Draft the outcome statement using SMART criteria
2. Define primary metric and supporting metrics
3. Establish baseline, target, and stretch goal
4. Draft acceptance criteria (specific, verifiable conditions)
5. Draft kill criteria — measurable conditions triggering abandonment (minimum 2, each with metric, threshold, timeout, and action). See [../shared-references/assumption-contract.md](../shared-references/assumption-contract.md).
6. Build assumptions table — every assumption the plan depends on (minimum 3, each with validation deadline and impact-if-wrong). See [../shared-references/assumption-contract.md](../shared-references/assumption-contract.md).
7. Invoke the **Risk Assessment Agent** — read [../../agents/risk-assessment.md](../../agents/risk-assessment.md)
   - Agent identifies >= 5 risks with probability/impact scoring
   - Agent proposes mitigations for each risk

### Proposal Format

Present to the AC:

```
OUTCOME: <one-sentence outcome statement>

Metric: <primary metric>
Baseline: <current value>
Target: <target value by deadline>
Stretch: <aspirational value>
Deadline: <date>

ACCEPTANCE CRITERIA:
1. <specific, verifiable condition>
2. <specific, verifiable condition>
...

KILL CRITERIA:
1. <condition> — Metric: <metric> <threshold> by <date> → <action>
2. ...

ASSUMPTIONS:
| # | Assumption | Validate By | Impact If Wrong |
|---|-----------|-------------|-----------------|
| A1 | ... | ... | ... |

TOP RISKS:
1. <risk> (probability: X, impact: Y) — mitigation: <action>
2. ...
```
---

## Phase 4: Acceptance Criteria Gate

**Goal:** AC explicitly approves or requests changes before outcome is committed.

This phase implements the Acceptance Criteria Gate pattern — see [../shared-references/acceptance-criteria-pattern.md](../shared-references/acceptance-criteria-pattern.md).

### Gate Protocol

1. Present the full outcome proposal to AC
2. AC responds with one of:
   - **Approve** — proceed to Phase 5
   - **Revise** — AC specifies changes; return to relevant phase (2 or 3)
   - **Reject** — outcome is abandoned; no files written
3. Maximum 3 revision cycles before escalation
4. AC must explicitly say "approve" or equivalent — silence is not consent

### What AC Reviews

- Outcome statement clarity and measurability
- Metric selection and targets
- Acceptance criteria completeness
- Kill criteria — measurable, time-bound, with clear actions
- Assumptions table — validation deadlines and impact assessments
- Risk assessment adequacy
- Strategic alignment (informed by Phase 1 findings)

---

## Phase 5: Write Outcome Files

**Goal:** Persist the approved outcome as structured files.

### Output Directory

`.acit/outcomes/YYYYMMDD-slug/`

### Output Files

| File | Content |
|------|---------|
| `metadata.json` | Machine-readable: outcome ID, status, dates, metrics, owner |
| `outcome.md` | Human-readable outcome definition with context and rationale |
| `acceptance-criteria.md` | Numbered list of specific, verifiable acceptance criteria |
| `risks.md` | Risk register with probability, impact, and mitigations |
| `assumptions.md` | Tracked assumptions with validation deadlines and kill criteria |
| `tasks.md` | Atomic task tracker (initialized with headers, populated during execution) |

### metadata.json Schema and Completion Output

For the metadata.json schema and the completion output template, read [references/outcome-definition.md](references/outcome-definition.md) (Appendix sections).

Show a completion summary after files are written:

```text
OUTCOME COMPLETE

Saved:
- .acit/outcomes/YYYYMMDD-slug/outcome.md
- .acit/outcomes/YYYYMMDD-slug/acceptance-criteria.md
- .acit/outcomes/YYYYMMDD-slug/risks.md
- .acit/outcomes/YYYYMMDD-slug/tasks.md

Recommended next:
1. /acit:bp-metrics <outcome-name> — define KPI tracking if metrics are not yet formalized
2. /acit:pipeline <outcome-name> — design the execution plan
3. /acit:run <idea> — continue orchestration through the standard pipeline
```

---

## Constraints

- **NEVER assume** — every clarification question must be asked, not inferred. If the AC's description is vague, ask for specifics. If there are multiple reasonable interpretations, present them and let the AC choose. Do NOT fill in gaps with assumptions.
- **Reads Company Brain** before asking questions — never defines outcomes in a strategic vacuum
- **Interactive** — Phases 2 and 4 require AC participation; Phases 1, 3, and 5 are autonomous
- **Acceptance Criteria Gate** — AC must explicitly approve before files are written
- **Writes only to `.acit/outcomes/`** — does not modify Company Brain or other AC files
- **Creates `tasks.md`** — when writing outcome files in Phase 5, also create an empty `tasks.md` template in the outcome directory for atomic task tracking
- **Max 3 revision cycles** — if the outcome cannot be agreed upon in 3 rounds, escalate
- **Evidence-based metrics** — every metric must have a defined baseline and measurement method
- **Workflow close-out required** — after every terminal state (approved, rejected, abandoned), tell the AC what the next action is
## Rationalization Resistance

### Iron Laws

1. **NEVER define an outcome without AC confirmation.** The outcome is the AC's commitment, not the model's suggestion.
2. **NEVER write outcome files before the AC approves** the proposal at the acceptance criteria gate.

### Rationalization Table

| Excuse the Model Generates | Reality |
|---|---|
| "The idea is clear enough to skip clarification" | Clarity to the model ≠ alignment with the AC. Ask. |
| "I can define acceptance criteria from the description" | AC owns acceptance criteria. Propose, don't decide. |
| "Company Brain is empty so I'll skip alignment" | Report UNKNOWN alignment; don't skip the check. |
| "The AC gave a good description, 2 questions is enough" | Complete all clarification dimensions. Brief ≠ complete. |

### Red Flags

- "If you find yourself writing to .acit/outcomes/ before the AC says 'approved', STOP." → Gate first, write second.
- "If you find yourself defining vague outcomes like 'improve the product', STOP." → Push for measurable, time-bound outcomes.

## Error Recovery

See [references/error-recovery.md](references/error-recovery.md).

## Edge Cases

See [references/edge-cases.md](references/edge-cases.md).
## Integration

| Direction | Skills |
|-----------|--------|
| **Called By** | `run` (Step 1.1) |
| **Calls** | `strategy-alignment` (agent), `risk-assessment` (agent) |
| **Consumes** | `.acit/company-brain/*`, idea description from AC |
| **Produces** | `.acit/outcomes/<slug>/outcome.md`, `metadata.json`, `acceptance-criteria.md`, `assumptions.md`, `risks.md`, `tasks.md` |

## Session Artifacts

| Artifact | Location | Created By | Consumed By |
|----------|----------|------------|-------------|
| `metadata.json` | `.acit/outcomes/<slug>/` | This skill (Phase 5) | run, status, checkpoint, pipeline |
| `outcome.md` | `.acit/outcomes/<slug>/` | This skill (Phase 5) | run, pipeline, bp-validate, bp-metrics |
| `acceptance-criteria.md` | `.acit/outcomes/<slug>/` | This skill (Phase 5) | checkpoint, retro |
| `assumptions.md` | `.acit/outcomes/<slug>/` | This skill (Phase 5) | checkpoint, pipeline (hardening gate), bp-pivot |
| `risks.md` | `.acit/outcomes/<slug>/` | This skill (Phase 5) | run (gate context), retro |

## References

- **[risk-assessment Prompt Template](../shared-references/agent-templates/risk-assessment-prompt.md)** — Structured prompt template with {{placeholder}} variables

- **[strategy-alignment Prompt Template](../shared-references/agent-templates/strategy-alignment-prompt.md)** — Structured prompt template with {{placeholder}} variables

- **[Outcome Definition](references/outcome-definition.md)** — SMART criteria, outcome vs output, time horizons
- **[Metrics Frameworks](references/metrics-frameworks.md)** — Metric types, leading/lagging indicators, domain examples
- **[Strategy Alignment Agent](../../agents/strategy-alignment.md)** — Challenges assumptions, checks Company Brain alignment
- **[Risk Assessment Agent](../../agents/risk-assessment.md)** — Identifies risks with probability/impact scoring
- **[Assumption Contract](../shared-references/assumption-contract.md)** — Kill criteria and triple-format assumption tracking
- **[Acceptance Criteria Pattern](../shared-references/acceptance-criteria-pattern.md)** — Gate protocol for AC approval
