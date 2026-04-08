# Design Tokens Reference

## Token Categories

Every design system defines tokens in these categories:

### Color

| Sub-category | Purpose | Examples |
|-------------|---------|---------|
| **Primary** | Brand color, primary actions, links | `color-primary-50` through `color-primary-950` |
| **Secondary** | Supporting brand color, secondary actions | `color-secondary-50` through `color-secondary-950` |
| **Neutral** | Text, backgrounds, borders, dividers | `color-neutral-0` through `color-neutral-950` |
| **Semantic** | Success, warning, error, info states | `color-success-500`, `color-error-500` |

Generate a full shade scale (50, 100, 200, 300, 400, 500, 600, 700, 800, 900, 950) for primary, secondary, and neutral. Semantic colors need at minimum: 100 (background), 500 (default), 700 (text), 900 (dark variant).

### Typography

| Token | Purpose | Example Values |
|-------|---------|---------------|
| `font-family-sans` | Body text, UI elements | `'Inter', system-ui, sans-serif` |
| `font-family-mono` | Code, technical content | `'JetBrains Mono', monospace` |
| `font-size-{scale}` | Type scale steps | `0.75rem, 0.875rem, 1rem, 1.125rem, 1.25rem, 1.5rem, 1.875rem, 2.25rem, 3rem` |
| `font-weight-{name}` | Weight variations | `400 (regular), 500 (medium), 600 (semibold), 700 (bold)` |
| `line-height-{name}` | Vertical rhythm | `1 (none), 1.25 (tight), 1.5 (normal), 1.75 (relaxed), 2 (loose)` |
| `letter-spacing-{name}` | Tracking adjustments | `-0.025em (tight), 0 (normal), 0.025em (wide), 0.05em (wider)` |

### Spacing

Use a consistent base unit (typically 4px or 0.25rem) with a defined scale:

```
spacing-0:   0
spacing-0.5: 0.125rem  (2px)
spacing-1:   0.25rem   (4px)
spacing-1.5: 0.375rem  (6px)
spacing-2:   0.5rem    (8px)
spacing-3:   0.75rem   (12px)
spacing-4:   1rem      (16px)
spacing-5:   1.25rem   (20px)
spacing-6:   1.5rem    (24px)
spacing-8:   2rem      (32px)
spacing-10:  2.5rem    (40px)
spacing-12:  3rem      (48px)
spacing-16:  4rem      (64px)
spacing-20:  5rem      (80px)
spacing-24:  6rem      (96px)
```

### Shadows

Define elevation levels that correspond to UI layering:

```
shadow-none: none
shadow-xs:   0 1px 2px 0 rgb(0 0 0 / 0.05)
shadow-sm:   0 1px 3px 0 rgb(0 0 0 / 0.1), 0 1px 2px -1px rgb(0 0 0 / 0.1)
shadow-md:   0 4px 6px -1px rgb(0 0 0 / 0.1), 0 2px 4px -2px rgb(0 0 0 / 0.1)
shadow-lg:   0 10px 15px -3px rgb(0 0 0 / 0.1), 0 4px 6px -4px rgb(0 0 0 / 0.1)
shadow-xl:   0 20px 25px -5px rgb(0 0 0 / 0.1), 0 8px 10px -6px rgb(0 0 0 / 0.1)
shadow-2xl:  0 25px 50px -12px rgb(0 0 0 / 0.25)
```

### Borders

```
border-width-0:    0
border-width-1:    1px
border-width-2:    2px
border-width-4:    4px

radius-none:  0
radius-sm:    0.125rem  (2px)
radius-md:    0.25rem   (4px)
radius-lg:    0.5rem    (8px)
radius-xl:    0.75rem   (12px)
radius-2xl:   1rem      (16px)
radius-full:  9999px
```

### Breakpoints

```
breakpoint-sm:   640px
breakpoint-md:   768px
breakpoint-lg:   1024px
breakpoint-xl:   1280px
breakpoint-2xl:  1536px
```

### Motion

```
duration-75:    75ms
duration-100:   100ms
duration-150:   150ms
duration-200:   200ms
duration-300:   300ms
duration-500:   500ms
duration-700:   700ms
duration-1000:  1000ms

easing-linear:    linear
easing-in:        cubic-bezier(0.4, 0, 1, 1)
easing-out:       cubic-bezier(0, 0, 0.2, 1)
easing-in-out:    cubic-bezier(0.4, 0, 0.2, 1)
```

---

## Naming Conventions

### Structure

```
{category}-{property}-{variant}-{modifier}
```

Examples:
- `color-primary-500` — category: color, property: primary, variant: 500
- `font-size-lg` — category: font, property: size, variant: lg
- `spacing-4` — category: spacing, variant: 4
- `shadow-md` — category: shadow, variant: md

### Rules

1. **Lowercase, kebab-case** — `color-primary-500`, not `colorPrimary500`
2. **Category prefix** — every token starts with its category
3. **No raw values in names** — `spacing-4` not `spacing-16px`
4. **Consistent variant naming** — use the same variant names across categories where applicable (sm, md, lg, xl)
5. **Semantic names for aliases** — `color-text-primary` not `color-neutral-900`

---

## Token Tiers

<design_layer name="token_tiers">

Design tokens are organized in three tiers that form a resolution chain:

### Tier 1: Global Tokens

Raw values with no semantic meaning. These are the concrete values.

```
color-blue-500:     #3B82F6
color-neutral-900:  #111827
font-size-base:     1rem
spacing-4:          1rem
```

### Tier 2: Alias Tokens (Semantic Tokens)

Semantic names that reference global tokens. These encode meaning and intent.

```
color-text-primary:       {color-neutral-900}
color-text-secondary:     {color-neutral-600}
color-bg-surface:         {color-neutral-0}
color-bg-muted:           {color-neutral-100}
color-border-default:     {color-neutral-200}
color-interactive:        {color-blue-500}
color-interactive-hover:  {color-blue-600}
color-success:            {color-green-500}
color-error:              {color-red-500}
color-warning:            {color-amber-500}
```

### Tier 3: Component Tokens

Scoped to specific components, referencing alias tokens.

```
button-bg-primary:        {color-interactive}
button-bg-primary-hover:  {color-interactive-hover}
button-text-primary:      {color-neutral-0}
button-border-radius:     {radius-md}
button-padding-x:         {spacing-4}
button-padding-y:         {spacing-2}

input-bg:                 {color-bg-surface}
input-border:             {color-border-default}
input-border-focus:       {color-interactive}
input-text:               {color-text-primary}
input-placeholder:        {color-text-secondary}
```

### Resolution Chain

```
button-bg-primary → color-interactive → color-blue-500 → #3B82F6
```

Every component token resolves through alias to global. No skipping tiers. No component token referencing a global token directly — this breaks theming and dark mode.

</design_layer>

---

## Semantic Naming

### Purpose Over Appearance

Name tokens for their role, not their visual result:

| Bad | Good | Why |
|-----|------|-----|
| `color-blue` | `color-primary` | Primary color might change; blue describes the current value |
| `color-gray-text` | `color-text-secondary` | Describes the function, not the shade |
| `spacing-16px` | `spacing-4` | The value might change; the scale position is stable |
| `font-big` | `font-size-xl` | "Big" is relative; xl is a defined step |

### Context-Specific Naming

When a token is used in a specific context, name it for that context:

```
color-text-primary         # General text
color-text-on-primary      # Text on primary-colored background
color-text-disabled        # Disabled state text
color-text-error           # Error message text
color-text-link            # Hyperlink text
color-text-link-hover      # Hyperlink hover state
```

---

## Dark Mode Token Patterns

### Strategy: Override Alias Tokens

Dark mode swaps alias tokens while keeping global and component tokens unchanged.

```
# Light mode (default)
color-text-primary:    {color-neutral-900}
color-bg-surface:      {color-neutral-0}
color-border-default:  {color-neutral-200}

# Dark mode (override)
color-text-primary:    {color-neutral-100}
color-bg-surface:      {color-neutral-900}
color-border-default:  {color-neutral-700}
```

Component tokens (`button-bg-primary`) do not change — they reference alias tokens that handle the mode switch.

### Implementation Approaches

**CSS media query:**
```css
:root { --color-bg-surface: #ffffff; }
@media (prefers-color-scheme: dark) {
  :root { --color-bg-surface: #111827; }
}
```

**CSS class toggle:**
```css
:root { --color-bg-surface: #ffffff; }
.dark { --color-bg-surface: #111827; }
```

**Data attribute:**
```css
:root { --color-bg-surface: #ffffff; }
[data-theme="dark"] { --color-bg-surface: #111827; }
```

### Dark Mode Checklist

- [ ] Every alias token used in components has a dark mode value
- [ ] All dark mode contrast ratios meet WCAG AA
- [ ] Interactive states (hover, focus, active) are distinguishable in dark mode
- [ ] Shadows are adjusted for dark backgrounds (lighter, more subtle)
- [ ] Images and icons remain visible on dark backgrounds
- [ ] Border colors maintain sufficient contrast in dark mode

---

## Token Migration Strategies

<design_layer name="migration">

### Migrating from Hard-Coded Values to Tokens

When a project has existing stylesheets with raw values that need to be converted to a token-based system:

#### Step 1: Audit Existing Values

1. Extract all unique color values, font sizes, spacing values, and shadows from the codebase
2. Group duplicates — same value used in multiple places
3. Categorize by intended purpose (text color, background, border, etc.)

#### Step 2: Create a Migration Map

```
# migration-map.md
| Current Value | Count | Purpose | New Token |
|---------------|-------|---------|-----------|
| #333333       | 47    | Body text | color-text-primary |
| #666666       | 23    | Secondary text | color-text-secondary |
| #f5f5f5       | 31    | Card backgrounds | color-bg-muted |
| 16px          | 89    | Base padding | spacing-4 |
| 14px          | 34    | Small text | font-size-sm |
```

#### Step 3: Incremental Replacement

Replace values file by file, not all at once:
1. Start with the highest-reuse values (most ROI)
2. Replace in one component or module at a time
3. Verify visual output after each batch
4. Run the consistency auditor after each milestone

#### Step 4: Enforce Token Usage

After migration is complete, add linting rules to prevent new raw values from entering the codebase (e.g., `stylelint-declaration-strict-value`).

### Migrating Between Token Formats

When changing from one token format to another (e.g., SCSS variables to CSS custom properties):

1. **Generate both formats simultaneously** from the canonical token definitions
2. **Run both formats in parallel** — old format still works, new format is available
3. **Migrate consumers incrementally** — one file/component at a time
4. **Remove the old format** only after all consumers have migrated
5. **Update build pipeline** to stop generating the deprecated format

### Migrating Token Values (Rebranding)

When token values change but names stay the same (e.g., primary color changes from blue to green):

1. Create a new branch of token definitions
2. Run the consistency auditor against the new values
3. Verify all contrast ratios still pass with new colors
4. Generate a diff report: which visual properties change and where
5. AC reviews the visual impact before approving

</design_layer>

---

## Semantic Versioning for Design Systems

<design_layer name="versioning">

### Version Format: MAJOR.MINOR.PATCH

| Change Type | Version Bump | Examples |
|-------------|-------------|---------|
| **Major** | Breaking changes | Token renamed, token removed, value change that alters layout/appearance significantly |
| **Minor** | Additions (backward-compatible) | New token added, new component spec, new shade in existing palette |
| **Patch** | Fixes (backward-compatible) | Contrast ratio fix, value tweak that doesn't alter appearance, typo in documentation |

### What Constitutes a Breaking Change

- Renaming a token (consumers referencing the old name will break)
- Removing a token (any consumer using it will break)
- Changing a token's value enough to alter layout (e.g., changing `spacing-4` from `1rem` to `1.5rem`)
- Changing the resolution chain (e.g., `color-interactive` now points to a different global token)
- Changing the tier of a token (promoting a component token to alias, or vice versa)

### CHANGELOG Format

```markdown
# Design System Changelog

## [2.1.0] - 2026-03-15
### Added
- `color-accent-*` palette (50-950) for tertiary brand color
- `badge` component specification

### Changed
- `shadow-lg` blur increased from 15px to 18px (visual refinement, non-breaking)

## [2.0.0] - 2026-03-01
### Breaking
- RENAMED: `color-action` → `color-interactive` (migration: find-replace in all consumers)
- REMOVED: `color-gray-*` palette (replaced by `color-neutral-*`)

### Migration Guide
See `migration-2.0.md` for step-by-step instructions.
```

</design_layer>
