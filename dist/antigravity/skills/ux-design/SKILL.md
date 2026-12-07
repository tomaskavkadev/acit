---
name: ux-design
description: >
  Use when the user needs UX design — information architecture, user flows,
  wireframes, or interaction guidance. Also use when the user says "design the UX",
  "wireframe this", or "how should this feature work".
  Triggers on /acit:ux-design <feature>.
argument-hint: "<feature>"
license: MIT
compatibility: Claude Code, Codex CLI, Antigravity CLI. Optional tools are used when installed.
metadata:
  acit-domain: ux
  acit-tier: balanced
  acit-side-effects: none
effort: medium
---

# ux-design — UX/UI Design

## Overview

Bridges product specifications to implementation-ready design artifacts. Takes a feature spec or brainstorm output and produces information architecture, user flows, text-based wireframes, interaction/state guidance, and a heuristic/accessibility review. Every design decision traces back to a user need or spec requirement.

```
/acit:ux-design <feature>
```

## Input Resolution

| Input | Interpretation |
|-------|---------------|
| Feature name | Locate spec in active session's `07-requirements.md` or brainstorm in `06-brainstorm.md` |
| Session path | Load spec directly from the provided session directory |
| No argument | Check `.acit/requirements/_current-requirement` for active session |


## When NOT to Use

- **Visual design system** → use `/acit:ds-system`
- **Implementation** → use `/acit:de-implement`
- **User research** → use `/acit:ur-research`
- **Feature specification** → use `/acit:pm-spec`

## Workflow

| Phase | Name | Mode | Description |
|-------|------|------|-------------|
| 1 | **Load Context** | Autonomous | Read spec from `pm-spec` or `de-brainstorm`, personas from `ur-research` |
| 2 | **Design Criteria** | Interactive | AC approves (flows, wireframes, heuristic compliance, WCAG level) |
| 3 | **Information Architecture** | Autonomous | Site map, navigation, content hierarchy, labeling taxonomy |
| 4 | **User Flows** | Interactive | Task flows for primary journeys (text diagrams); AC approves |
| 5 | **Wireframes** | Autonomous | Text-based ASCII/markdown wireframes with annotations |
| 6 | **Interaction Patterns** | Autonomous | States (error, loading, empty), form behavior, responsive, edge cases |
| 7 | **Heuristic Review** | Autonomous | Agent: `usability-reviewer` evaluates against Nielsen's 10 + WCAG 2.1 |
| 8 | **Design Spec** | Interactive | Complete UX spec; AC reviews/approves |

---

<design_phase name="load_context">

## Phase 1: Load Context

See [references/phase-1-context.md](references/phase-1-context.md) for context loading procedures.

## Phase 2: Design Criteria

Present acceptance criteria to the AC for approval before design work begins.

For acceptance criteria format, see [../shared-references/acceptance-criteria-pattern.md](../shared-references/acceptance-criteria-pattern.md).

### Criteria Categories

Propose criteria covering these dimensions:

- **User flows** — which primary journeys must be designed (e.g., "signup flow," "checkout flow")
- **Wireframes** — which screens/views require wireframes, at what fidelity
- **Heuristic compliance** — which of Nielsen's 10 heuristics apply, minimum severity threshold
- **Accessibility level** — WCAG 2.1 AA (default) or AAA, specific criteria that apply
- **Responsive breakpoints** — which screen sizes must be addressed
- **Scope exclusions** — what is explicitly out of scope (visual design, branding, animations)

Present criteria and wait for AC approval: "Approve, adjust, or reject?"

</design_phase>

---

<design_phase name="information_architecture">

## Phase 3: Information Architecture

For the full IA framework, read [references/information-architecture.md](references/information-architecture.md).

### Process

1. **Content inventory** — list all content types, data objects, and actions the feature requires
2. **Content hierarchy** — organize content into primary, secondary, and tertiary levels
3. **Navigation model** — select the appropriate model:
   - Hub-and-spoke for task-focused features
   - Hierarchy for content-heavy features
   - Flat for simple utility features
4. **Site map** — produce a text-based site map showing page/view relationships
5. **Labeling taxonomy** — define consistent labels for navigation, headings, and actions

For site map notation and templates, see [references/information-architecture.md](references/information-architecture.md).

</design_phase>

---

<design_phase name="user_flows">

## Phase 4: User Flows

### Process

1. **Identify primary journeys** — extract from spec requirements and AC-approved criteria
2. **For each journey, produce a task flow:**
   - Entry point (how the user arrives)
   - Steps (actions the user takes)
   - Decision points (branches in the flow)
   - Success state (what "done" looks like)
   - Error/recovery paths (what happens when things go wrong)
3. **Present flows to AC for approval** — flows are the backbone of the design; AC must confirm they match expectations

For flow notation conventions, see [references/interaction-patterns.md](references/interaction-patterns.md).

Present flows and wait for AC approval: "Approve, adjust, or reject?"

</design_phase>

---

<design_phase name="wireframes">

## Phase 5: Wireframes

For wireframe conventions and component notation, read [references/wireframe-patterns.md](references/wireframe-patterns.md).

### Process

1. **Select screens** — based on AC-approved flows, identify which screens need wireframes
2. **Draft wireframes** — produce text-based ASCII/markdown wireframes for each screen:
   - Layout structure (header, sidebar, main content, footer)
   - Component placement with annotations
   - Content hierarchy within each screen
   - Interactive elements with state indicators
3. **Annotate** — every wireframe includes:
   - Component names and types
   - Data requirements (what content populates each area)
   - Interaction notes (what happens on click/tap/hover)
   - Responsive behavior notes

For wireframe format conventions, annotation syntax, and page templates, see [references/wireframe-patterns.md](references/wireframe-patterns.md).

</design_phase>

---

<design_phase name="interaction_patterns">

## Phase 6: Interaction Patterns

For the full interaction pattern library, read [references/interaction-patterns.md](references/interaction-patterns.md).

### Process

See [references/process.md](references/process.md) for details.

</design_phase>

---

<design_phase name="heuristic_review">

## Phase 7: Heuristic Review

**Agent:** [usability-reviewer](../../agents/usability-reviewer.md)

For the heuristic framework, read [references/usability-heuristics.md](references/usability-heuristics.md).
For accessibility criteria, read [references/accessibility-guidelines.md](references/accessibility-guidelines.md).

### Process

1. The `usability-reviewer` agent evaluates every wireframe and interaction spec against:
   - Nielsen's 10 usability heuristics
   - WCAG 2.1 at the AC-approved level (AA or AAA)

2. Each violation produces a structured finding:

   | # | Heuristic/Criterion | Severity | Screen | Finding | Recommendation |
   |---|---------------------|----------|--------|---------|----------------|
   | 1 | H2: Match real world | Major | Signup | Technical jargon in error message | Use plain language: "Email already in use" |
   | 2 | WCAG 1.4.3 | Major | Dashboard | Contrast ratio 3.5:1 on secondary text | Increase to 4.5:1 minimum |
   | 3 | H6: Recognition over recall | Minor | Settings | User must remember setting codes | Show descriptive labels |

3. For the severity scale (Catastrophic / Major / Minor / Cosmetic), see [references/usability-heuristics.md](references/usability-heuristics.md).

4. Agent produces a summary verdict: PASS (no major/catastrophic), WARN (major issues found), FAIL (catastrophic issues found).

When a working prototype or existing implementation is available, supplement the heuristic review with agent-browser for responsive checks, visual documentation, and element verification.

</design_phase>

---

<design_phase name="design_spec">

## Phase 8: Design Spec

Compile all outputs into a single design specification document.

For the design spec structure, see [references/design-spec-structure.md](references/design-spec-structure.md).

For output file details, see [references/output-file.md](references/output-file.md).

## Rationalization Resistance

### Core rules

1. **Load the spec or requirements before designing**, because the design has to serve the requirements, not a generic layout.
2. **Run the heuristic review phase on every design**, because it catches usability issues before they reach implementation.

### Rationalization Table

| Excuse the Model Generates | Reality |
|---|---|
| "Standard layout works" | Load requirements first. Design serves the spec. |
| "The wireframes look good, skip review" | Heuristic review catches usability issues. |

### Red Flags

- "If you find yourself designing without a spec, stop." → Requirements first.
- "If you find yourself skipping the heuristic review, stop." → Run the review before handoff.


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

---

## Edge Cases

- **Empty input** — If invoked with no argument and no active session exists, prompt the AC: "No active session found. Please provide a feature name or session path."
- **Conflicting platform constraints** — If the spec requires both mobile-first and desktop-heavy features (e.g., complex data tables on mobile), document the tension and propose responsive adaptation strategies in Phase 6.
- **Partial completion** — If the AC abandons mid-workflow (e.g., after Phase 4 but before Phase 8), save all completed artifacts to the session directory with a `[DRAFT]` prefix. The AC can resume by re-invoking the skill with the same session path.
- **No existing design system** — If no component library or design system is found in Phase 1, propose a minimal set of reusable components and document them in the design spec as "suggested components."
- **Oversized feature** — If the feature produces more than 15 screens, recommend splitting into sub-features with separate design specs. Present the proposed split to the AC for approval.
- **Accessibility level conflict** — If the AC requests AAA but the feature includes third-party components that only meet AA, document the gap and recommend mitigation strategies.

---

## Session Artifacts

| Artifact | File Path | Format | Consumed By |
|----------|-----------|--------|-------------|
| Design Spec | `.acit/requirements/<session-id>/09-ux-design.md` | Markdown | `de-implement`, `de-review`, `qa-test` |
| Site Map | Embedded in design spec, Section 1 | ASCII tree | `de-architecture` |
| User Flows | Embedded in design spec, Section 2 | Flow notation | `qa-test` (test case derivation) |
| Wireframes | Embedded in design spec, Section 3 | ASCII wireframes | `de-implement` (layout reference) |
| Heuristic Review | Embedded in design spec, Section 5 | Findings table | `de-review` (compliance check) |
| Accessibility Notes | Embedded in design spec, Section 6 | Checklist + notes | `qa-test` (accessibility testing) |

---

## References

- **[Usability Heuristics](references/usability-heuristics.md)** — Nielsen's 10 heuristics with violation examples, severity scale, and checklists
- **[Accessibility Guidelines](references/accessibility-guidelines.md)** — WCAG 2.1 AA/AAA criteria, contrast ratios, keyboard navigation, ARIA, focus management
- **[Interaction Patterns](references/interaction-patterns.md)** — Navigation, forms, modals, notifications, loading/empty/error states, responsive breakpoints
- **[Information Architecture](references/information-architecture.md)** — Card sorting, tree testing, site maps, navigation models, content hierarchy, labeling
- **[Wireframe Patterns](references/wireframe-patterns.md)** — ASCII/markdown conventions, annotation syntax, layout grids, component notation, page templates
- **[Usability Reviewer Agent](../../agents/usability-reviewer.md)** — Skeptical UX critic: heuristic evaluation, accessibility audit, structured findings
- **[Design Taste](../shared-references/design-taste.md)** — Visual design standards, anti-AI-slop rules, typography, color, layout, motion guidelines
- **[Frontend Standards](../shared-references/frontend-standards.md)** — React/Next.js best practices, composition patterns, web interface guidelines
