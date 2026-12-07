---
name: ds-system
description: >
  Use when the user needs a design system with tokens, component specs, and
  generated CSS/token files, or wants consistent branding across a product. Also
  use when the user says "create a design system", "define our tokens", or
  "standardize components". Triggers on /acit:ds-system <project>.
argument-hint: "<project>"
license: MIT
compatibility: Claude Code, Codex CLI, Antigravity CLI. Optional tools are used when installed.
metadata:
  acit-domain: ds
  acit-tier: balanced
  acit-side-effects: none
effort: medium
---

# ds-system — Design System

## Overview

Creates and maintains a design system: design tokens, component specifications, and generated token files in multiple output formats (CSS custom properties, SCSS variables, Tailwind config, JSON). This is an **optional support skill** — the canonical delivery workflow operates without it. Use it when a project needs a formalized, reusable design system.

```
/acit:ds-system <project>
```

**Optional Support:** This skill is not part of the default delivery path. It provides value when a project has enough UI surface area to justify systematized design tokens and component specifications. Small features or backend-only work do not need it.

## Input Resolution

| Input | Interpretation |
|-------|---------------|
| Project name | Initialize or extend a design system for that project |
| No argument | Error — project identifier is required |

## When NOT to Use

- **One-off styling** → apply styles directly in code
- **UX wireframes** → use `/acit:ux-design`
- **Brand strategy** → use `/acit:pb-strategy`

## Workflow

| Phase | Name | Mode | Description |
|-------|------|------|-------------|
| 1 | **Context Gathering** | Interactive | Brand, product type, tech stack, existing assets |
| 2 | **Design Criteria** | Interactive | AC approves token categories, component count, output format |
| 3 | **Foundation Tokens** | Autonomous | Colors, typography, spacing, shadows, radii, breakpoints |
| 4 | **Token Review** | Interactive | AC approves palette, type scale, spacing |
| 5 | **Component Library** | Autonomous | Buttons, forms, cards, nav, feedback — variants, sizes, states |
| 6 | **Token Generation** | Autonomous | Generate CSS custom properties, SCSS, Tailwind config, JSON tokens |
| 7 | **Consistency Audit** | Autonomous | Agent: `design-consistency-auditor` verifies contrast, scale coherence |
| 8 | **Design System Doc** | Interactive | AC reviews and approves final system documentation |

---

## Phase 1: Context Gathering

Collect the information needed to make informed design system decisions.

### Design Inspiration (required)

**Before proceeding with token or component decisions, ask the AC for design inspiration**, because generic palettes and standard component styles produce a system that doesn't reflect the AC's visual preferences.

1. **Ask for reference URLs** — "Can you share 2-3 websites or apps whose visual style you'd like to draw from? (color palette, typography, spacing, overall feel)"
2. **Ask for repo references** — "Are there existing components, stylesheets, or design files in this repo (or related repos) that should inform the design system?"
3. **Check the codebase** — scan for existing CSS/SCSS files, Tailwind config, component libraries, Storybook, or design token files. Present findings to the AC.

**If the AC has no specific inspiration:** Present 3 distinct mood options (e.g., "minimal/clean", "bold/vibrant", "warm/editorial") with example descriptions. Let the AC choose before proceeding.

**Base the visual direction on what the AC chose, not on assumptions.** The difference between a generic design system and a good one is grounded inspiration.

### Existing Site Extraction (required for redesigns)

**When the project redesigns, refactors, or refreshes an existing live website or application, run the extraction protocol before any token or component decisions**, because the existing site's real colors, fonts, logo, and spacing are the factual foundation for the design system, not optional context.

The protocol activates when the outcome references an existing URL, the runbook is #19 (Website / App Refactor & Redesign) or #17 (Migration / Replatforming), the AC expresses preservation intent ("keep the brand", "same colors", "keep the logo"), or an existing site URL was provided during intake. For the detection rules, the seven extraction steps (open the site, palette, typography, logo, fonts, spacing, screenshots), and the `existing-site-extraction.md` output, read [references/existing-site-extraction.md](references/existing-site-extraction.md).

That document is a required input for Phase 3 (Foundation Tokens). Token decisions that contradict the extracted values need explicit AC approval.

### Questions to Resolve

1. **Brand identity** — existing brand guidelines, colors, typography, logo usage rules
2. **Product type** — SaaS dashboard, marketing site, mobile app, e-commerce, internal tool
3. **Tech stack** — React, Vue, Svelte, vanilla, Tailwind, SCSS, CSS modules, styled-components
4. **Existing assets** — current stylesheets, component libraries, Figma files, Storybook
5. **Scale** — number of distinct views/pages, expected component reuse frequency
6. **Constraints** — accessibility requirements (WCAG level), browser support, performance budgets
7. **Design maturity** — greenfield system, migrating from hard-coded values, or extending an existing token set

### Output

A context summary document capturing all answers AND design inspiration references, ready to inform design criteria.

---

## Phase 2: Design Criteria

For acceptance criteria format, see [../shared-references/acceptance-criteria-pattern.md](../shared-references/acceptance-criteria-pattern.md).

Present proposed acceptance criteria to the AC before proceeding.

For the full list of criteria to propose, see [references/criteria-to-propose.md](references/criteria-to-propose.md).

## Phase 3: Foundation Tokens

<design_layer name="tokens">

Read [references/design-tokens.md](references/design-tokens.md) for token categories, naming conventions, tier structure, and migration strategies.

For the token generation process, see [references/token-generation-process.md](references/token-generation-process.md).

### Output

Token definition document with all three tiers populated.

</design_layer>

---

## Phase 4: Token Review

Present the foundation tokens to the AC for review.

### Review Presentation

Organize the review by category:

1. **Color palette** — show all swatches with hex values and contrast ratios against white/black
2. **Type scale** — show the scale with sample text at each size
3. **Spacing** — show the progression with visual indicators
4. **Shadows, radii, breakpoints** — list values with usage context

AC reviews and either approves or requests adjustments. Iterate until approved.

---

## Phase 5: Component Library

<design_layer name="components">

Read [references/component-patterns.md](references/component-patterns.md) for component specification patterns and Atomic Design methodology.

### Process

For each component agreed in Phase 2:

1. **Classify by Atomic Design level** — atom, molecule, organism, template, or page
2. **Define variants** — visual variations (primary, secondary, ghost, danger)
3. **Define sizes** — small, medium, large (mapped to token values)
4. **Define states** — default, hover, focus, active, disabled, loading, error
5. **Map tokens** — every visual property references a token, never a raw value
6. **Document anatomy** — structural parts of the component
7. **Specify accessibility** — ARIA attributes, keyboard behavior, focus management
8. **Write usage guidelines** — when to use, when not to use, do/don't examples

### Components

The standard component set (adjust based on Phase 2 agreement):

- **Buttons** — primary, secondary, ghost, danger, icon-only
- **Form inputs** — text, textarea, select, checkbox, radio, toggle
- **Cards** — content card, interactive card, media card
- **Navigation** — navbar, sidebar, breadcrumb, tabs, pagination
- **Feedback** — toast/notification, alert/banner, modal/dialog, tooltip
- **Data display** — table, badge, avatar, tag

### Output

Component specification document with all variants, sizes, states, token mappings, and usage guidelines.

</design_layer>

---

## Phase 6: Token Generation

<design_layer name="patterns">

Read [references/token-formats.md](references/token-formats.md) for output format specifications and transformation pipeline.

### Process

See [references/process.md](references/process.md) for details.
### Output

Generated token files in `.acit/design-system/<project>/tokens/`.

</design_layer>

---

## Phase 7: Consistency Audit

**Agent:** [design-consistency-auditor](../../agents/design-consistency-auditor.md)

The agent verifies the design system's internal consistency:

1. **Contrast ratios** — every foreground/background color pairing meets WCAG AA (4.5:1 normal text, 3:1 large text)
2. **Scale coherence** — spacing, typography, and shadow scales follow consistent mathematical progressions
3. **Token resolution** — every component token resolves to a defined alias, every alias resolves to a defined global token; no undefined references
4. **Cross-format consistency** — token values match across all generated output formats
5. **Dark mode coverage** — every alias token used in components has a dark mode mapping (if dark mode is in scope)

### Output

Consistency audit report with pass/fail per check and remediation for any failures.

---

## Phase 8: Design System Doc

Present the complete design system documentation to the AC for final review.

### Documentation Structure

The document has seven sections (overview, token reference, component reference, integration guide, dark mode guide, responsive guide, governance); see [references/documentation-structure.md](references/documentation-structure.md#design-system-doc-sections) for what each covers.

AC reviews and approves: "Approve, adjust, or reject?"

### Optional: Generate DESIGN.md

After the design system is approved, the AC can optionally generate a machine-readable design contract by running `/acit:ds-design-md`. This produces a `DESIGN.md` file that any AI coding agent can consume for consistent, on-brand UI generation — complementary to the token files produced by this skill.

---

## Storage

See [references/documentation-structure.md](references/documentation-structure.md) for the full output directory structure.

## Integration

| Direction | Skill | What is exchanged |
|-----------|-------|-------------------|
| Consumes | `ux-design` | User research, wireframes, and interaction patterns inform component needs |
| Consumes | `de-architecture` | Tech stack decisions determine output format and integration approach |
| Feeds | `de-implement` | Token files and component specs guide implementation |
| Feeds | `ds-design-md` | Token definitions and component specs as input for DESIGN.md generation |

## Rationalization Resistance

### Core rules

1. **Research design inspiration before generating tokens**, because defaults produce an undifferentiated system.
2. **Pass the token review gate with the AC before building components**, because every component maps to these tokens and later changes ripple through all of them.
3. **Keep brand colors and fonts unchanged when the AC said "keep them."** If the AC explicitly states "keep the logo", "keep the fonts", or "keep the brand colors", those elements are constraints, not suggestions. The design system works with the existing brand assets rather than replacing them, because proposing alternatives to explicitly preserved elements ignores the AC's constraint and costs trust.

### Rationalization Table

| Excuse the Model Generates | Reality |
|---|---|
| "Material Design defaults are fine" | Research inspiration first. Differentiation matters. |
| "The AC can review tokens later" | Token review comes before component generation. |
| "The existing site's colors don't match design-taste best practices" | The brand colors are the AC's constraint. Adapt the design system to work with them, not against them. Propose complementary colors, not replacements. |
| "I'll use a similar font that's easier to include" | Extract and use the actual font. If the font requires licensing, inform the AC — don't silently substitute. |
| "I can approximate the logo with CSS" | Download the actual logo file. There is no acceptable approximation. |

### Red Flags

- "If you find yourself generating tokens without inspiration research, stop." → Research first.
- "If you find yourself skipping the AC review of tokens, stop." → AC approves before proceeding.
- "If you find yourself writing hex values without extracting them from the existing site, stop." → Run the Existing Site Extraction protocol first.

## Error Recovery

See [references/error-recovery.md](references/error-recovery.md) for the full error recovery table.

## Edge Cases

See [references/edge-cases.md](references/edge-cases.md) for edge case handling.

## Session Artifacts

For the artifact table (location, creating phase, consumers), see [references/documentation-structure.md](references/documentation-structure.md#session-artifacts).

## Constraints

- **Token files are generated output** — never hand-edit generated files; modify the token definitions and regenerate
- **Every visual value must be a token** — component specs reference tokens, never raw hex codes, pixel values, or font names
- **Accessibility is non-negotiable** — WCAG AA is the minimum; contrast failures block approval
- **Optional skill** — do not invoke this skill unless the AC explicitly requests a design system; the delivery workflow functions without it
- **Three-tier resolution is mandatory** — component tokens reference alias tokens, alias tokens reference global tokens; no tier skipping
- **Semantic versioning for changes** — major: breaking token renames/removals, minor: new tokens/components, patch: value adjustments
- **Single source of truth** — all output formats are generated from one canonical token definition; never maintain formats independently
## Governance

For contribution guidelines, deprecation process, and breaking change policy, read [references/governance.md](references/governance.md).

## References

- **[Governance](references/governance.md)** — Contribution guidelines, deprecation process, breaking change policy
- **[Design Tokens](references/design-tokens.md)** — Token categories, naming conventions, tier structure, dark mode patterns, migration strategies
- **[Component Patterns](references/component-patterns.md)** — Atomic Design methodology, component specs with variants, sizes, states, and documentation patterns
- **[Token Formats](references/token-formats.md)** — CSS, SCSS, Tailwind, JSON output format specifications, transformation pipeline
- **[Responsive Design](references/responsive-design.md)** — Breakpoint system, fluid typography, responsive spacing, layout grid
- **[Design Consistency Auditor](../../agents/design-consistency-auditor.md)** — Consistency verification agent: contrast, scales, token resolution
