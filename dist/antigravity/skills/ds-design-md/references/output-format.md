# DESIGN.md Output Format

The 9-section template structure. Every DESIGN.md must follow this exact layout.

---

## Template

```markdown
# Design System: [Project/Site Name]

## 1. Visual Theme & Atmosphere

(2-4 sentences: mood, density, design philosophy, what makes it distinctive. Evocative but precise.)

## 2. Color Palette & Roles

### Primary Palette
| Name | Hex | Role |
|------|-----|------|

### Neutrals & Grays
| Name | Hex | Role |
|------|-----|------|

### Semantic Colors
| Name | Hex | Role |
|------|-----|------|

## 3. Typography Rules

**Font Families:**
- Display: [font], [fallbacks]
- Body: [font], [fallbacks]
- Monospace: [font], [fallbacks] (if applicable)

**Type Scale:**

| Element | Font | Size | Weight | Line Height | Letter Spacing | Color |
|---------|------|------|--------|-------------|----------------|-------|
| H1 | ... | ... | ... | ... | ... | ... |
| H2 | ... | ... | ... | ... | ... | ... |
| H3 | ... | ... | ... | ... | ... | ... |
| H4 | ... | ... | ... | ... | ... | ... |
| H5 | ... | ... | ... | ... | ... | ... |
| H6 | ... | ... | ... | ... | ... | ... |
| Body | ... | ... | ... | ... | ... | ... |
| Small / Caption | ... | ... | ... | ... | ... | ... |
| Button Text | ... | ... | ... | ... | ... | ... |
| Nav Link | ... | ... | ... | ... | ... | ... |
| Code / Monospace | ... | ... | ... | ... | ... | ... |

## 4. Component Styling

### Buttons
(Each variant: primary, secondary, ghost, danger. Each state: default, hover, active, focus, disabled. Include padding, border-radius, font properties, transitions.)

### Cards
(Background, border, radius, shadow, padding, internal spacing.)

### Form Inputs
(Border, radius, padding, placeholder style, focus ring, error state.)

### Navigation
(Height, background, link styling, active indicator, mobile behavior.)

### Links
(Default color, hover behavior, visited state if relevant.)

### Badges / Tags
(Size, padding, radius, font size, color variants.)

(Add additional component types as the design requires: modals, tooltips, tables, etc.)

## 5. Layout Principles

**Spacing Scale:** [list all values, e.g., 4px base: 4, 8, 12, 16, 24, 32, 48, 64, 96]
**Grid:** [max-width, columns, gutter]
**Whitespace Philosophy:** (describe the spatial rhythm — generous vs. dense, section spacing)
**Content Width:** [max content width, reading width for text blocks]

## 6. Depth & Elevation

**Shadow System:**
| Level | CSS Value | Usage |
|-------|-----------|-------|
| Subtle | ... | ... |
| Medium | ... | ... |
| Heavy | ... | ... |

**Surface Hierarchy:** (how layered elements relate — color shifts vs. shadows)
**Borders:** (when and how borders are used — weight, color, purpose)

## 7. Do's and Don'ts

**Do:**
- (specific, actionable, falsifiable guideline)
- ...

**Don't:**
- (specific anti-pattern with explanation)
- ...

## 8. Responsive Behavior

**Breakpoints:**
| Name | Width | Key Changes |
|------|-------|-------------|
| Mobile | ... | ... |
| Tablet | ... | ... |
| Desktop | ... | ... |
| Wide | ... | ... |

**Touch Targets:** (minimum size for mobile interactive elements)
**Navigation:** (collapse strategy at each breakpoint)
**Typography Scaling:** (how type sizes adapt across breakpoints)

## 9. Agent Prompt Guide

**Quick Color Reference:**
- Primary: [hex]
- Background: [hex]
- Text: [hex]
- Accent: [hex]

**Ready-to-Use Prompts:**

"[Specific prompt using exact values from this document — colors, sizes, weights, spacing...]"

"[Another prompt demonstrating a different component or layout...]"

"[Another prompt showing responsive or state-aware design...]"
```

---

## Section Requirements

| Section | Required Minimum |
|---------|-----------------|
| 1. Atmosphere | 2-4 sentences |
| 2. Colors | At least 3 primary + 2 neutrals + 3 semantic |
| 3. Typography | Font families + at least 6 rows in type scale |
| 4. Components | At least: buttons, cards, form inputs, navigation, links |
| 5. Layout | Spacing scale + grid + content width |
| 6. Elevation | At least 2 shadow levels |
| 7. Guardrails | At least 3 Do's + 3 Don'ts |
| 8. Responsive | At least 3 breakpoints |
| 9. Agent Prompts | At least 3 ready-to-use prompts |
