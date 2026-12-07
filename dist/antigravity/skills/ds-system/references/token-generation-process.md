# Token Generation Process — ds-system

### Process

1. **Define global tokens** — raw values with no semantic meaning:
   - Color palette (primary, secondary, neutral, semantic)
   - Type scale (font families, sizes, weights, line heights)
   - Spacing scale (consistent mathematical progression)
   - Shadow definitions (elevation levels)
   - Border radii
   - Breakpoints
   - Motion/transition durations and easing curves

2. **Define alias tokens** — semantic names mapped to global tokens:
   - `color-text-primary` -> `color-neutral-900`
   - `color-bg-surface` -> `color-neutral-0`
   - `spacing-component-padding` -> `spacing-4`

3. **Define component tokens** — scoped to specific components:
   - `button-bg-primary` -> `color-primary-500`
   - `input-border-default` -> `color-neutral-300`

4. **Dark mode layer** — if approved in Phase 2, define alternate alias mappings.

