# Extraction Process

9-step methodology for extracting design data from any source into a DESIGN.md.

Work through these steps in order. Each step builds on previous ones.

---

## Step 1: Capture the Atmosphere

Before diving into specifics, understand the overall feel. This frames every decision that follows.

- Use evocative but precise adjectives: airy, dense, minimalist, utilitarian, cinematic, editorial, playful, corporate, brutalist, warm, clinical
- Describe the density — is information tightly packed or generously spaced?
- Note the dominant visual strategy — flat surfaces, shadows, glassmorphism, gradients, texture?
- Identify what makes this design distinctive vs. generic

**Output:** 2-4 sentences for section 1.

## Step 2: Extract Color Tokens

For every distinct color, capture three properties:

1. **Descriptive name** — semantic, not generic ("Midnight Canvas" not "Dark Blue")
2. **Hex code** — exact value, extracted from CSS or computed styles
3. **Functional role** — what it's used for ("Primary background", "Error state", "Interactive hover")

**Extraction methods by source:**
- **Live URL:** Read CSS custom properties, Tailwind config, or use computed styles on key elements (headings, buttons, links, backgrounds, accents)
- **CSS/SCSS files:** Extract variable definitions and their usage patterns
- **Screenshots:** Use color picker — mark these as "approximated from screenshot"
- **Design tokens JSON/Figma:** Translate directly, preserving the token naming

**Group into:** primary palette, neutrals/grays, semantic colors (success, warning, error, info), accent colors.

## Step 3: Map Typography

Document the complete type system:

1. **Font families** — display, body, monospace with full fallback stacks
2. **Hierarchy table** covering at minimum: H1-H6, body, small/caption, nav links, button text, code/monospace, labels
3. **For each entry:** font family, size (px), weight, line-height, letter-spacing, color

**Extraction methods:**
- **Live URL:** Read `font-family`, `font-size`, `font-weight`, `line-height`, `letter-spacing` from computed styles on representative elements
- **CSS/SCSS:** Extract from heading/body style definitions
- **Figma:** Read from text style definitions

## Step 4: Catalog Components

For each major component type, describe:

- **Visual appearance** — shape, colors, borders, radius, padding (all as exact values)
- **States** — default, hover, active/pressed, focus, disabled (minimum set)
- **Variants** — primary, secondary, ghost, destructive, sizes (if applicable)

**Required components:** buttons, cards, form inputs, navigation, links, badges/tags.

**Optional components** (include if present in source): modals/dialogs, tooltips, tables, tabs, breadcrumbs, toasts/notifications, avatars, progress indicators.

**Extraction methods:**
- **Live URL:** Hover, focus, and click elements to observe state changes; read computed styles in each state
- **CSS/SCSS:** Trace pseudo-class rules (`:hover`, `:focus`, `:active`, `:disabled`)
- **Screenshots:** Extract default state; note other states as "inferred — verify"

## Step 5: Define Layout & Spacing

- **Spacing scale** — identify the base unit and all used values (e.g., 4px base: 4, 8, 12, 16, 24, 32, 48, 64, 96)
- **Grid system** — max-width, columns, gutter width
- **Whitespace philosophy** — describe the spatial rhythm (generous vs. dense, section spacing patterns)
- **Content width** — max content width, reading width for text blocks

**Extraction methods:**
- **CSS/SCSS:** Read spacing variables, max-width values, grid definitions
- **Live URL:** Measure padding/margins on 3-5 representative sections
- **Figma:** Read spacing tokens and frame constraints

## Step 6: Describe Depth & Elevation

- **Shadow definitions** — at least subtle/medium/heavy with exact CSS values
- **Surface hierarchy** — how layered elements relate (color shifts vs. shadows vs. both)
- **Border usage** — when borders appear, their weight and color
- **Backdrop/blur effects** — if present, document the values

## Step 7: Establish Guardrails

Write specific, falsifiable rules that prevent an AI agent from drifting off-brand.

**Good guardrails:**
- "Don't use rounded corners larger than 8px"
- "Don't use pure #000000 as a background"
- "Use the spacing scale exclusively — no arbitrary values"
- "Max 1 accent color per section"

**Bad guardrails:**
- "Keep it clean" (not falsifiable)
- "Be consistent" (too vague)
- "Use good typography" (meaningless to an agent)

Derive guardrails from what you observed — if the design never uses sharp corners, codify that. If it only uses one accent, codify that.

## Step 8: Document Responsive Behavior

- **Breakpoints** — exact pixel values and what changes at each
- **Layout changes** — column collapse, component rearrangement, navigation patterns
- **Typography scaling** — how heading/body sizes adapt
- **Touch targets** — minimum interactive element size for mobile (typically 44x44px)

**Extraction methods:**
- **Live URL:** Resize the browser and observe changes; inspect media queries in CSS
- **CSS/SCSS:** Read @media breakpoint definitions
- **If unknown:** Use standard breakpoints (640/768/1024/1280) and note as "suggested defaults"

## Step 9: Write Agent Prompt Examples

Create 3-5 ready-to-use prompts that demonstrate how to instruct an AI agent using this DESIGN.md.

**Requirements:**
- Each prompt references exact values from the document (hex codes, sizes, weights, spacing)
- Cover different component types (card, table, navigation, alert)
- Show how tokens and constraints work together
- Be specific enough that an agent could implement directly from the prompt

**Example format:**
"Design a metric card: #1A1D27 background, 1px solid #2D3348 border, 8px radius, 20px padding. Metric value at 32px Inter weight 700 #F8FAFC. Label below at 12px weight 500 #64748B uppercase tracking 0.05em."
