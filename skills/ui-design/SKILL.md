---
name: ui-design
description: >
  Use when the user needs visual design, high-fidelity mockups, responsive layouts,
  or component design beyond wireframes. Also use when the user says "make it look
  good", "design the UI", or "create high-fi mockups".
  Triggers on /acit:ui-design <feature>.
argument-hint: "<feature>"
license: MIT
compatibility: Claude Code, Codex CLI, Antigravity CLI. Optional tools are used when installed.
metadata:
  acit-domain: ui
  acit-tier: balanced
  acit-side-effects: none
effort: medium
---

# ui-design — Visual & High-Fidelity Design

## Overview

Produces visual design specifications: component design with all states, responsive layouts, typography and color application, and visual hierarchy. Operates downstream of `ux-design` (which handles IA, wireframes, and user flows) and upstream of `de-implement` (which builds the code).

## When NOT to Use

- **User flows / wireframes / IA** → use `/acit:ux-design` (structure before visual)
- **Design tokens / component specs** → use `/acit:ds-system` (system-level tokens, not feature design)
- **Code-level visual review** → use `/acit:de-review` with `web-design-reviewer` agent (reviews code, not design)
- **Brand positioning** → use `/acit:pb-strategy` (brand strategy, not visual design)
- **Content / copy** → use `/acit:con-copy` (words, not visuals)

## Workflow

| Phase | Name | Mode | Description |
|-------|------|------|-------------|
| 1 | **Load Context** | Autonomous | Read UX wireframes, design tokens, brand guidelines |
| 2 | **Design Criteria** | Interactive | AC approves visual direction, brand alignment, responsive targets |
| 3 | **Component Design** | Autonomous | Design component variants, states, and visual details |
| 4 | **Visual Review** | Autonomous | Agent: `ui-reviewer` checks brand compliance, spacing, hierarchy |
| 5 | **Responsive Layouts** | Autonomous | Define breakpoints, viewport-specific adaptations |
| 6 | **Design Spec** | Interactive | AC reviews high-fidelity design specification |

## Phase Details

### Phase 1 — Load Context

1. Read UX wireframes and user flows from `ux-design`
2. Read design tokens from `ds-system` if available (spacing scale, color palette, type scale)
3. Read brand guidelines from `.acit/company-brain/brand/` if available
4. Read feature spec from `pm-spec` for functional requirements
5. If no wireframes exist, recommend running `/acit:ux-design` first

### Phase 2 — Design Criteria

Present to AC for approval:

1. **Visual direction** — overall aesthetic: minimal, bold, playful, corporate, etc.
2. **Brand alignment** — how brand colors, typography, and imagery apply to this feature
3. **Responsive targets** — which viewports to design for (mobile-first? desktop-first?)
4. **Component scope** — which components need visual design (list them)
5. **Reference examples** — any existing screens or external references to match

### Phase 3 — Component Design

For each component in scope:

1. **Visual specification** — colors, typography, spacing, borders, shadows, radii
2. **State matrix** — design each state:

| State | Description |
|-------|-------------|
| Default | Normal resting state |
| Hover | Mouse over (desktop) |
| Active/Pressed | Being clicked/tapped |
| Focus | Keyboard focus (visible focus ring) |
| Disabled | Cannot interact |
| Loading | Awaiting data |
| Error | Validation or system error |
| Empty | No data to display |

3. **Content variations** — how the component looks with short text, long text, missing optional fields
4. **Visual hierarchy** — ensure the most important elements draw attention through size, weight, contrast, position

All specifications use design token values, not raw CSS values.

### Phase 4 — Visual Review

**Agent:** [ui-reviewer](../../agents/ui-reviewer.md)

Prepare context document per [../shared-references/context-protocol.md](../shared-references/context-protocol.md) including:
- Component designs from Phase 3
- Brand guidelines and design tokens
- Target viewports

The agent produces: brand compliance score, spacing audit, typography audit, state completeness check, AI-slop detection.

### Phase 5 — Responsive Layouts

For each target viewport:

1. **Layout adaptation** — how components rearrange at each breakpoint
2. **Touch targets** — verify minimum 44x44px for mobile interactive elements
3. **Content priority** — what gets hidden, collapsed, or reordered on smaller screens
4. **Image scaling** — how images adapt (crop, scale, art direction)
5. **Navigation changes** — mobile nav patterns (hamburger, bottom bar, etc.)

### Phase 6 — Design Spec

Present complete design specification to AC:

- Component designs with all states
- Visual review findings (resolved)
- Responsive layout definitions
- Design token usage map (which tokens used where)
- Recommended next: hand off to `de-implement`

## Workflow Protocol

- Announce each completed phase before starting the next one
- If no wireframes exist from `ux-design`, present skip impact and recommend running it first
- If no design tokens exist from `ds-system`, recommend establishing them — but proceed with brand guidelines
- Never silently skip visual review (Phase 4)
- End with design spec and recommended next command(s)
- Reference [../shared-references/workflow-protocol.md](../shared-references/workflow-protocol.md)

## Constraints

1. **Tokens, not magic numbers** — all spacing, color, and type values reference design tokens
2. **All states required** — every interactive component must have all 8 states designed
3. **Mobile-first by default** — unless AC explicitly requests desktop-first
4. **No code** — produces design specifications, not implementation code
5. **No copy** — uses placeholder or approved copy from `con-copy`; does not write UX copy
6. **Anti-AI-slop** — no excessive gradients, generic illustrations, or corporate Memphis; designs must look intentional

## Rationalization Resistance

### Core rules

1. **Specify component states even for "simple" components**, because missing states become implementation gaps that developers fill by guessing.
2. **Reference design tokens for every color and spacing value**, because raw values drift from the system and can't be themed or updated in one place.

### Rationalization Table

| Excuse the Model Generates | Reality |
|---|---|
| "This component only needs default state" | Every interactive element has hover, focus, disabled at minimum. |
| "We can figure out mobile layout during implementation" | Responsive design is a design decision, not an implementation detail. |
| "The wireframe already covers the visual design" | Wireframes define structure; visual design adds color, type, spacing, and polish. |

### Red Flags

- "If you find yourself writing CSS or HTML, stop." → That's `de-implement`.
- "If you find yourself designing user flows, stop." → That's `ux-design`.
- "If you find yourself writing button labels, stop." → That's `con-copy`.

## Integration

| Direction | Skills |
|-----------|--------|
| **Called By** | `run`, `ux-design` (downstream step) |
| **Calls** | `ds-system` (if token updates needed) |
| **Consumes** | `ux-design` wireframes, `ds-system` tokens, `con-copy` copy deck, `.acit/company-brain/brand/*` |
| **Produces** | Visual design spec with component designs, responsive layouts |
| **Feeds** | `ds-design-md` (visual specs as input for DESIGN.md generation) |

## Session Artifacts

| Artifact | Location | Created By | Consumed By |
|----------|----------|------------|-------------|
| Visual design spec | `.acit/outcomes/<slug>/visual-design.md` | Phase 6 | `de-implement`, `de-review` |
| Component state matrix | Embedded in design spec | Phase 3 | `de-implement`, `qa-test` |
| Responsive layout guide | Embedded in design spec | Phase 5 | `de-implement` |

## References

- **[UI Reviewer Agent](../../agents/ui-reviewer.md)** — Visual design review against brand and design principles
- **[Design Taste](../shared-references/design-taste.md)** — Visual standards and anti-AI-slop rules
- **[Workflow Protocol](../shared-references/workflow-protocol.md)** — Phase transition contracts and completion format
- **[Context Protocol](../shared-references/context-protocol.md)** — Agent context document structure
