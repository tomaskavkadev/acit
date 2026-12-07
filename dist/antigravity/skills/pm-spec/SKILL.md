---
name: pm-spec
description: >
  Use when the user needs a feature specification with functional requirements,
  acceptance criteria, and release readiness inputs. Also use when the user says
  "spec this feature", "write the requirements", or "what exactly are we building".
  Triggers on /acit:pm-spec <feature>.
argument-hint: "<feature>"
license: MIT
compatibility: Claude Code, Codex CLI, Antigravity CLI. Optional tools are used when installed.
metadata:
  acit-domain: pm
  acit-tier: balanced
  acit-side-effects: none
effort: medium
---

# pm-spec — Feature Specification

## Overview

Feature specification owned by product. Consumes discovery brief and research, produces scope, functional requirements, acceptance criteria, and release readiness inputs.

## Operating Mode: Product Specification

This skill produces the authoritative product spec for a feature. It sits between upstream discovery (what to build and why) and downstream execution (design, build, test, ship). The spec is the contract that aligns every downstream skill on scope, requirements, and acceptance criteria. If the spec is wrong, everything downstream is wrong — so this skill invests heavily in scope agreement and AC-gated approval before committing to requirements.

This means: read existing briefs and research, synthesize scope and requirements, write the spec document. Do not produce designs, code, or test plans — those are downstream skills' jobs.

---

## Quick Start

```
/acit:pm-spec <feature>
```


## When NOT to Use

- **Problem framing** → use `/acit:pm-discovery`
- **Requirements brainstorm** → use `/acit:de-brainstorm`
- **Implementation** → use `/acit:de-implement`
- **Architecture** → use `/acit:de-architecture`

## Workflow

| Phase | Name | Mode | Description |
|-------|------|------|-------------|
| 1 | **Load Context** | Autonomous | Read initiative brief, research insights, existing architecture |
| 2 | **Scope Definition** | Interactive | What's in, what's out, MVP vs full |
| 3 | **Acceptance Criteria** | Interactive | AC approves spec criteria |
| 4 | **Requirements** | Autonomous | FRs, NFRs, edge cases |
| 5 | **Dependencies & Risks** | Autonomous | Technical dependencies, integration points, risk register |
| 6 | **Release Readiness Inputs** | Autonomous | What QA, BI, and ops need from this spec |
| 7 | **Spec Review** | Interactive | AC approves final spec |

## Workflow Protocol

This skill must behave as a guided spec workflow, not a one-shot PRD dump.

- Announce phase transitions using [../shared-references/workflow-protocol.md](../shared-references/workflow-protocol.md).
- Phase 2, Phase 3, and Phase 7 are hard pauses. Do not continue without AC confirmation.
- After every autonomous phase, summarize what changed before moving forward.
- If upstream context is missing, present the route decision explicitly instead of silently continuing.
- End with `Recommended next:` so the AC knows the downstream command to run next.

## Session Output

All files written to `.acit/requirements/<session-id>/`:

| File | Phase | Content |
|------|-------|---------|
| `metadata.json` | 1-7 | Session tracking, progress, upstream links |
| `01-context-brief.md` | 1 | Consolidated inputs from upstream skills |
| `08-product-spec.md` | 2-7 | The product specification — scope, requirements, AC, dependencies, release readiness |

## Phase Details

### Phase 1: Load Context (Autonomous)

**Goal:** Gather all upstream inputs so the spec is grounded in validated discovery and research, not assumptions.

#### Steps

1. **Parse the request**
   - Extract feature name from `/acit:pm-spec <feature>`
   - Generate slug: kebab-case, max 40 chars

2. **Create session directory**
   - Format: `.acit/requirements/YYYYMMDD-HHMMSS-<slug>/`
   - Initialize `metadata.json` with session tracking

3. **Locate upstream inputs**
   - Search `.acit/requirements/` for related sessions from `pm-discovery`, `ur-research`, `bp-validate`
   - Read initiative briefs, research summaries, validation findings
   - If no upstream inputs exist, this is an explicit readiness gap. Present to the AC: "No upstream discovery inputs found. Spec quality depends on context — recommend running `pm-discovery` or `de-brainstorm` first, or providing context directly. Proceed with AC-guided discovery or route back?" Log the AC's decision.

4. **Analyze existing architecture** (if applicable)
   - Read relevant codebase structure to understand technical constraints
   - Identify integration points that will affect scope decisions

5. **Write `01-context-brief.md`**
   - Consolidate all upstream inputs into a single context document
   - Flag contradictions or gaps between sources
   - List assumptions that need AC confirmation

6. **Announce:** "Context loaded for: [feature]. Found [N] upstream inputs. Moving to scope definition."

#### Completion

Update `metadata.json`: set `phase` to `"scope"`.

---

### Phase 2: Scope Definition (Interactive)

**Goal:** Agree with the AC on what is in scope (MVP and full), what is explicitly out, and what the success criteria look like. Scope agreement prevents the most expensive failure mode: building the wrong thing.

#### Steps

1. **Present context summary**
   - Show the AC a concise summary of what was found in Phase 1
   - Highlight any contradictions or gaps in upstream inputs
   - List assumptions that need confirmation

2. **Ask scope questions one at a time**
   - Use numbered options with smart defaults
   - Cover: target users, MVP vs full scope, key constraints, success metrics
   - Accept numbered responses or free text
   - Support revisions: "back", "change Q2"
   - Show progress summaries every 2-3 questions

   Key scope dimensions to cover:

   | Dimension | Why it matters |
   |-----------|---------------|
   | **Target users** | Different users need different things — narrows requirements |
   | **MVP boundary** | What must ship first vs what can wait — prevents scope creep |
   | **Success metrics** | How will we know this worked — drives acceptance criteria |
   | **Constraints** | Timeline, tech, regulatory — bounds the solution space |
   | **Non-scope** | What this feature explicitly will NOT do — prevents assumption drift |

   **Archetype-aware scope questions:** When the request has a detected archetype (from the Execution Plan's Scope section or upstream brief), add scope dimensions from [../shared-references/intake-contract.md](../shared-references/intake-contract.md):
   - **Website / public web** → scope must address: SEO preservation or change, responsive targets, accessibility level, content ownership, performance targets (Core Web Vitals)
   - **Backend / API** → scope must address: compatibility constraints, consumer impact, data migration, SLA expectations
   - **App / SaaS** → scope must address: onboarding impact, state coverage, instrumentation expectations, integration boundaries

3. **Confirm scope statement**
   - Summarize: "Here's what I heard: [scope in], [scope out], [MVP boundary]"
   - Ask AC to approve, adjust, or reject
   - Do not proceed until scope is confirmed

#### Completion

Update `metadata.json`: set `phase` to `"acceptance-criteria"`.

---

### Phase 3: Acceptance Criteria (Interactive)

**Goal:** Draft and get AC approval on acceptance criteria before writing requirements. This is the AC Gate — without it, the spec risks over-building, under-building, or building the wrong thing.

For acceptance criteria format, see [Acceptance Criteria Pattern](../shared-references/acceptance-criteria-pattern.md).

#### Steps

1. **Draft acceptance criteria** using the four-section format:
   - **Must Have (blocking)** — with verification methods
   - **Should Have (important, not blocking)** — with verification methods
   - **Won't Do (scope exclusions)** — explicit boundaries
   - **Verification Method** — summary table for complex criteria

2. **Present criteria to the AC**
   - Show the full criteria proposal
   - End with: "Approve, adjust, or reject?"
   - If AC adjusts, confirm the updated version before proceeding

3. **Lock criteria**
   - Once approved, criteria become the contract for Phases 4-7
   - If a criterion becomes infeasible during later phases, stop and renegotiate with the AC — do not silently drop it

#### Completion

Update `metadata.json`: set `phase` to `"requirements"`.

---

### Phase 4: Requirements (Autonomous)

See [references/phase-4-requirements.md](references/phase-4-requirements.md) for the full requirements generation process.

### Phase 5: Dependencies & Risks (Autonomous)

See [references/phase-5-dependencies.md](references/phase-5-dependencies.md) for dependency and risk analysis.

### Phase 6: Release Readiness Inputs (Autonomous)

**Goal:** Capture what QA, BI, ops, and support need from this spec so they can prepare in parallel rather than scrambling at release time. See [Release Readiness Checklist](references/release-readiness.md) for the full template.

#### Steps

1. **QA inputs** — test scope, environments, data requirements
2. **BI inputs** — events to track, KPIs to measure, instrumentation requirements
3. **Ops inputs** — deployment requirements, monitoring, rollback plan
4. **Support inputs** — documentation, training, known issues
5. **Go-live criteria** — what must be true before the feature goes live

#### Completion

Update `metadata.json`: set `phase` to `"review"`.

---

### Phase 7: Spec Review (Interactive)

See [references/phase-7-review.md](references/phase-7-review.md) for the spec review process.

The completion summary in Phase 7 must always include concrete downstream recommendations, at minimum `/acit:ux-design`, `/acit:de-implement`, and `/acit:qa-test`.

## Integration

### Consumes (upstream)

| Skill | What it provides |
|-------|-----------------|
| `pm-discovery` | Initiative brief, problem framing, opportunity sizing |
| `ur-research` | User research insights, personas, pain points |
| `bp-validate` | Market validation, competitive analysis, business case |

### Feeds (downstream)

| Skill | What it needs from the spec |
|-------|---------------------------|
| `ux-design` | Scope, user stories, acceptance criteria |
| `de-implement` | FRs, NFRs, dependency graph, implementation checklist |
| `qa-test` | Acceptance criteria, edge cases, test scope |
| `bi-instrumentation` | Events to track, KPIs, instrumentation requirements |

## Rationalization Resistance

### Core rules

1. Read the discovery brief (if it exists) before writing the spec, because it carries the problem framing and constraints the spec builds on.
2. Finalize scope only after AC approval, because scope is the AC's decision.

### Rationalization Table

| Excuse the Model Generates | Reality |
|---|---|
| "I can spec from the description alone" | Consume discovery brief and requirements first. |
| "Scope is clear, skip AC review" | The AC approves scope, even when it looks clear. |

### Red Flags

- "If you find yourself writing specs without inputs, stop." → Consume upstream artifacts first.
- "If you find yourself finalizing scope without AC, stop." → AC decides scope.


## Output File

See [references/output-format.md](references/output-format.md) for the spec output file structure.

Keep the spec as long as the reader needs to act on it and no longer: leave out filler sections and don't repeat summaries across sections.

## References

- **[PRD Template](references/prd-template.md)** — Structure and format for the product spec document
- **[PRD Guidance](references/prd-guidance.md)** — Section guidance, prioritization frameworks (RICE, MoSCoW, ICE, Kano), and user story mapping patterns
- **[Release Readiness](references/release-readiness.md)** — Checklist for what downstream teams need from the spec, including enhanced launch validation
- **[Acceptance Criteria Pattern](../shared-references/acceptance-criteria-pattern.md)** — Standard AC format used across all skills
- **[Workflow Protocol](../shared-references/workflow-protocol.md)** — Canonical phase transition, pause, and completion output contract
