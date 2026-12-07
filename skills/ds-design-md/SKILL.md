---
name: ds-design-md
description: >
  Use when the user wants to create a DESIGN.md file, document a visual design
  system in markdown, extract design tokens from a website or screenshot, make
  a design "agent-readable", or reverse-engineer a design from a URL, image,
  CSS file, or Figma export. Also use when the user says "create a DESIGN.md",
  "write a design system doc", "extract design tokens", or mentions DESIGN.md
  as a deliverable. Triggers on /acit:ds-design-md <source>.
argument-hint: "<source>"
license: MIT
compatibility: Claude Code, Codex CLI, Antigravity CLI. Optional tools are used when installed.
metadata:
  acit-domain: ds
  acit-tier: balanced
  acit-side-effects: none
effort: medium
---

# ds-design-md — DESIGN.md Creator

## Overview

Creates a DESIGN.md file — a machine-readable design contract that captures every visual decision an AI coding agent needs: colors, typography, component styles, spacing, elevation, responsive behavior, and design guardrails. The output follows the Google Stitch DESIGN.md format with 9 structured sections, consumable by any AI agent (Claude, Cursor, Copilot, Stitch) to generate consistent, on-brand UI.

## Input Resolution

| Input | Interpretation |
|-------|---------------|
| URL | Fetch and analyze the live site's visual language |
| Screenshot / image path | Inspect the visual language from the provided image |
| CSS / SCSS file path | Extract variables, tokens, and patterns from stylesheets |
| Figma export / design token JSON | Translate structured tokens into DESIGN.md prose |
| `ds-system` project name | Read existing design tokens and component specs |
| Verbal description | Formalize the described design into structured DESIGN.md |
| No argument | Error — at least one design source is required |

Multiple sources can be combined. When sources conflict, ask the AC to resolve.

## When NOT to Use

- **Design tokens in code** (CSS/SCSS/Tailwind/JSON) → use `/acit:ds-system` (generates token files, not a markdown doc)
- **UX wireframes and user flows** → use `/acit:ux-design` (structure, not visual system)
- **Visual design specs for a feature** → use `/acit:ui-design` (feature-specific, not system-wide)
- **One-off styling** → apply styles directly in code

## Workflow

| Phase | Name | Mode | Description |
|-------|------|------|-------------|
| 1 | **Source Intake** | Interactive | Identify design sources, confirm scope and output location |
| 2 | **Design Extraction** | Autonomous | Extract raw design data from all sources |
| 3 | **System Synthesis** | Autonomous | Reconcile multiple sources into unified design model |
| 4 | **DESIGN.md Composition** | Autonomous | Write all 9 sections per output template |
| 5 | **Guardrail Validation** | Autonomous | WCAG contrast, scale coherence, completeness audit |
| 6 | **AC Review & Finalize** | Interactive | Present DESIGN.md, note extracted vs. inferred, iterate |

## Phase Details

### Phase 1 — Source Intake

1. Identify all available design sources from user input (URL, screenshots, CSS, tokens, verbal)
2. If a `ds-system` project exists, load its token definitions and component specs
3. If a `ui-design` visual spec exists, load it as a source
4. Confirm output location: project root `DESIGN.md` or `.acit/outcomes/<slug>/DESIGN.md`
5. Present source inventory and scope to AC for approval before extracting

### Phase 2 — Design Extraction

Follow the 9-step extraction process in [references/extraction-process.md](references/extraction-process.md):

1. Capture the atmosphere (mood, density, design philosophy)
2. Extract color tokens (hex values, semantic names, functional roles)
3. Map typography (families, full hierarchy table, fallback stacks)
4. Catalog components (appearance, states, variants for each major type)
5. Define layout and spacing (scale, grid, whitespace philosophy)
6. Describe depth and elevation (shadows, surface hierarchy, borders)
7. Establish guardrails (specific, falsifiable Do's and Don'ts)
8. Document responsive behavior (breakpoints, adaptations, touch targets)
9. Write agent prompt examples (3-5 prompts referencing exact values)

### Phase 3 — System Synthesis

1. Reconcile values from multiple sources — exact extracted values override inferred ones
2. Resolve conflicts (e.g., CSS says one font, screenshot shows another) — flag for AC if ambiguous
3. Fill gaps using design-taste.md principles — mark all inferred values explicitly
4. Organize into the 9-section structure

### Phase 4 — DESIGN.md Composition

Write the complete DESIGN.md following [references/output-format.md](references/output-format.md). Apply the writing rules from [references/writing-guidelines.md](references/writing-guidelines.md):

- Exact values, not poetic descriptions ("8px border-radius" not "gently rounded")
- Semantic color names + hex codes ("Midnight Canvas #0F1117" not "Dark Blue")
- All interactive component states (default, hover, active, focus, disabled)
- Agent prompt examples reference concrete values from the document

For quality reference, see [references/example-dashboard.md](references/example-dashboard.md).

### Phase 5 — Guardrail Validation

1. Verify all foreground/background color pairings meet WCAG AA contrast (4.5:1 normal, 3:1 large)
2. Check spacing scale follows a consistent base unit progression
3. Verify every component has all required states documented
4. Confirm Do's and Don'ts are specific and falsifiable (an agent can check compliance)
5. Verify agent prompts reference only values that exist in the document

### Phase 6 — AC Review & Finalize

Present the DESIGN.md with:
1. Summary of which values were **extracted** (from actual sources) vs. **inferred** (from design principles)
2. Any unresolved conflicts or gaps
3. Recommended next: drop the file into the project root and tell any AI coding agent "Follow this DESIGN.md strictly"

## Workflow Protocol

- Announce each completed phase before starting the next
- Never silently skip Source Intake — the AC must confirm scope
- Never silently infer values that could be extracted — ask the AC for the source
- If extraction yields partial results, present what was found and ask the AC to fill gaps
- End with `Recommended next:` block
- Reference [../shared-references/workflow-protocol.md](../shared-references/workflow-protocol.md)

## Constraints

1. **Exact values only** — "8px border-radius" is useful; "gently rounded" is not. Every visual property needs a concrete value.
2. **Semantic names + hex codes** — colors need both a descriptive name ("Terracotta Accent") and the exact hex (#E07A5F)
3. **All interactive states** — default alone is insufficient; hover, active, focus, disabled are required for every interactive component
4. **Extracted vs. inferred transparency** — every value must be traceable to its source; inferred values are marked as such
5. **Falsifiable guardrails** — every Do/Don't in section 7 must be checkable by an agent ("Don't use corners > 8px" is good; "Keep it clean" is not)
6. **No code generation** — DESIGN.md is a design contract in prose and tables, not CSS/SCSS/Tailwind output

## Rationalization Resistance

### Core rules

1. **Use exact values whenever the source has them**, because agents reproduce what they read: if the source has `#4E9C00`, write `#4E9C00`, not "a green accent." Extract, don't summarize.
2. **Document every state of interactive components**, because "this component only needs a default state" is wrong for anything a user can interact with.
3. **Give every color a hex code, not just a name**, because "blue primary" is meaningless to an agent while `#6366F1` is actionable.

### Rationalization Table

| Excuse the Model Generates | Reality |
|---|---|
| "I can approximate the colors from the screenshot" | Use CSS extraction or ask the AC for exact values. Approximation is a last resort, and must be marked as "inferred." |
| "The typography details aren't important" | Font family, size, weight, line-height, and letter-spacing are all required. Partial type specs produce inconsistent UI. |
| "The Do's and Don'ts are obvious" | If they were obvious, AI agents wouldn't violate them. Be specific: "Don't use corners > 12px" prevents drift. |
| "Agent prompts are just nice-to-have" | They're usage examples that demonstrate how to apply the system. They're the most-referenced section. |

### Red Flags

- "If you find yourself writing 'clean' or 'modern' without specific values, stop." → Add the exact value.
- "If you find yourself skipping component states, stop." → Every interactive element needs all states.
- "If you find yourself guessing hex codes, stop." → Extract from the source or ask the AC.

## Integration

| Direction | Skills |
|-----------|--------|
| **Called By** | `run`, `ds-system` (optional Phase 8 addon), `ui-design` (downstream) |
| **Consumes** | `ds-system` tokens, `ui-design` visual specs, `ux-design` wireframes, existing CSS/site assets |
| **Produces** | `DESIGN.md` — consumed by `de-implement`, `frontend-developer` agent, external AI coding agents |

## Session Artifacts

| Artifact | Location | Created By | Consumed By |
|----------|----------|------------|-------------|
| `DESIGN.md` | Project root or `.acit/outcomes/<slug>/` | Phase 4 | `de-implement`, `frontend-developer`, `web-design-reviewer`, external AI agents |

## References

- **[Output Format](references/output-format.md)** — The 9-section DESIGN.md template structure
- **[Writing Guidelines](references/writing-guidelines.md)** — Style rules for maximum agent consumability
- **[Extraction Process](references/extraction-process.md)** — 9-step methodology for extracting design data
- **[Example: CloudMetrics Dashboard](references/example-dashboard.md)** — Full example showing expected quality and detail level
- **[Design Taste](../shared-references/design-taste.md)** — Visual standards for inferring missing values
- **[Workflow Protocol](../shared-references/workflow-protocol.md)** — Phase transition contracts
