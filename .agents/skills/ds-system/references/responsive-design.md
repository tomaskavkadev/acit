# Responsive Design Reference

Breakpoint system, fluid typography, responsive spacing, layout grid, and component behavior across screen sizes.

---

## Breakpoint System

### Standard Breakpoints

| Name | Width | Target |
|------|-------|--------|
| **sm** | 640px | Large phones (landscape) |
| **md** | 768px | Tablets (portrait) |
| **lg** | 1024px | Tablets (landscape), small laptops |
| **xl** | 1280px | Laptops, desktops |
| **2xl** | 1536px | Large desktops |

### Mobile-First Approach

Write base styles for mobile, then layer on complexity at larger breakpoints:

```css
/* Mobile (default) */
.container { padding: var(--spacing-4); }

/* Tablet and up */
@media (min-width: 768px) {
  .container { padding: var(--spacing-6); }
}

/* Desktop and up */
@media (min-width: 1024px) {
  .container { padding: var(--spacing-8); }
}
```

**Why mobile-first:** Forces content prioritization. Avoids the common failure of building for desktop then awkwardly cramming everything into mobile. The base style is the simplest; complexity is added as screen real estate permits.

### Breakpoint Tokens

```
breakpoint-sm:   640px
breakpoint-md:   768px
breakpoint-lg:   1024px
breakpoint-xl:   1280px
breakpoint-2xl:  1536px
```

These map directly to the token definitions in [design-tokens.md](design-tokens.md).

---

## Fluid Typography

### The Problem with Fixed Sizes

Fixed font sizes (`16px` at all screen widths) create two issues:
- Too small on mobile if sized for desktop
- Too large on desktop if sized for mobile

### Fluid Scaling with `clamp()`

Use `clamp()` to define a minimum, preferred (viewport-relative), and maximum font size:

```css
/* Fluid heading: 1.5rem at 320px, scales up, caps at 3rem */
--font-size-display: clamp(1.5rem, 1rem + 2vw, 3rem);

/* Fluid body: stays between 1rem and 1.125rem */
--font-size-body: clamp(1rem, 0.95rem + 0.25vw, 1.125rem);
```

### Type Scale Across Breakpoints

| Token | Mobile (< 768px) | Tablet (768px+) | Desktop (1024px+) |
|-------|-------------------|------------------|-------------------|
| `font-size-xs` | 0.75rem | 0.75rem | 0.75rem |
| `font-size-sm` | 0.875rem | 0.875rem | 0.875rem |
| `font-size-base` | 1rem | 1rem | 1rem |
| `font-size-lg` | 1.125rem | 1.125rem | 1.125rem |
| `font-size-xl` | 1.25rem | 1.25rem | 1.25rem |
| `font-size-2xl` | 1.375rem | 1.5rem | 1.5rem |
| `font-size-3xl` | 1.5rem | 1.75rem | 1.875rem |
| `font-size-4xl` | 1.75rem | 2rem | 2.25rem |
| `font-size-display` | 2rem | 2.5rem | 3rem |

Body text sizes remain stable; heading sizes scale up with screen width. This maintains readability at all sizes while allowing headings to have more presence on larger screens.

### Implementation

**Option A: Breakpoint-based (predictable)**
```css
:root {
  --font-size-display: 2rem;
}
@media (min-width: 768px) {
  :root { --font-size-display: 2.5rem; }
}
@media (min-width: 1024px) {
  :root { --font-size-display: 3rem; }
}
```

**Option B: Fluid with clamp (smooth)**
```css
:root {
  --font-size-display: clamp(2rem, 1.5rem + 2.5vw, 3rem);
}
```

Option A gives exact control at each breakpoint. Option B gives smooth scaling but less precise control. Choose based on design requirements.

---

## Responsive Spacing

### Spacing Scale Adjustment

Base spacing tokens remain constant, but component-level spacing adapts:

| Context | Mobile | Tablet+ | Desktop+ |
|---------|--------|---------|----------|
| Page padding | `spacing-4` (16px) | `spacing-6` (24px) | `spacing-8` (32px) |
| Section gap | `spacing-8` (32px) | `spacing-12` (48px) | `spacing-16` (64px) |
| Card padding | `spacing-4` (16px) | `spacing-6` (24px) | `spacing-6` (24px) |
| Stack gap (between elements) | `spacing-3` (12px) | `spacing-4` (16px) | `spacing-4` (16px) |

### Responsive Spacing Tokens

Define responsive spacing aliases that change at breakpoints:

```css
:root {
  --spacing-page: var(--spacing-4);
  --spacing-section: var(--spacing-8);
}

@media (min-width: 768px) {
  :root {
    --spacing-page: var(--spacing-6);
    --spacing-section: var(--spacing-12);
  }
}

@media (min-width: 1024px) {
  :root {
    --spacing-page: var(--spacing-8);
    --spacing-section: var(--spacing-16);
  }
}
```

These responsive aliases sit at the alias token tier and reference global spacing tokens.

---

## Container Queries

### When to Use Container Queries vs Media Queries

| Use Case | Query Type | Reason |
|----------|-----------|--------|
| Page-level layout changes | Media query | Responds to viewport width |
| Component adapting to its container | Container query | Component might be in a sidebar, modal, or full-width |
| Navigation collapse | Media query | Viewport determines available space |
| Card layout within a grid | Container query | Card width depends on grid column count |

### Container Query Syntax

```css
/* Define the containment context */
.card-container {
  container-type: inline-size;
  container-name: card;
}

/* Respond to container width */
@container card (min-width: 400px) {
  .card { flex-direction: row; }
}

@container card (max-width: 399px) {
  .card { flex-direction: column; }
}
```

### Design System Integration

Define container query breakpoints as tokens:

```
container-sm:  320px
container-md:  480px
container-lg:  640px
```

These are separate from viewport breakpoints and represent common component container widths.

---

## Layout Grid

### Grid Structure

| Property | Mobile | Tablet | Desktop | Large Desktop |
|----------|--------|--------|---------|---------------|
| **Columns** | 4 | 8 | 12 | 12 |
| **Gutter** | 16px | 24px | 24px | 32px |
| **Margin** | 16px | 24px | 32px | auto (max-width) |
| **Max width** | 100% | 100% | 100% | 1280px or 1440px |

### CSS Grid Implementation

```css
.grid {
  display: grid;
  gap: var(--spacing-4);
  grid-template-columns: repeat(4, 1fr);
  padding-inline: var(--spacing-4);
}

@media (min-width: 768px) {
  .grid {
    gap: var(--spacing-6);
    grid-template-columns: repeat(8, 1fr);
    padding-inline: var(--spacing-6);
  }
}

@media (min-width: 1024px) {
  .grid {
    grid-template-columns: repeat(12, 1fr);
    padding-inline: var(--spacing-8);
  }
}

@media (min-width: 1280px) {
  .grid {
    max-width: 1280px;
    margin-inline: auto;
  }
}
```

### Grid Tokens

```
grid-columns-mobile:    4
grid-columns-tablet:    8
grid-columns-desktop:   12
grid-gutter-mobile:     {spacing-4}
grid-gutter-tablet:     {spacing-6}
grid-gutter-desktop:    {spacing-6}
grid-margin-mobile:     {spacing-4}
grid-margin-tablet:     {spacing-6}
grid-margin-desktop:    {spacing-8}
grid-max-width:         1280px
```

### Common Column Spans

| Layout Pattern | Mobile (4 col) | Tablet (8 col) | Desktop (12 col) |
|---------------|----------------|-----------------|-------------------|
| Full width | 4 | 8 | 12 |
| Two-thirds | 4 | 5 | 8 |
| Half | 4 | 4 | 6 |
| One-third | 4 | 4 | 4 |
| One-quarter | 2 | 2 | 3 |
| Sidebar + Content | 4 / 4 (stack) | 2 / 6 | 3 / 9 |

---

## Component Behavior Across Breakpoints

<design_layer name="responsive_components">

### Navigation

| Breakpoint | Behavior |
|-----------|----------|
| Mobile (< 768px) | Hamburger menu, slide-out drawer or fullscreen overlay |
| Tablet (768px+) | Horizontal nav, may truncate to priority items + "More" |
| Desktop (1024px+) | Full horizontal nav with all items visible |

### Tables

| Breakpoint | Behavior |
|-----------|----------|
| Mobile (< 768px) | Stack rows as cards, or horizontal scroll with sticky first column |
| Tablet (768px+) | Standard table layout, may hide non-essential columns |
| Desktop (1024px+) | Full table with all columns visible |

### Cards

| Breakpoint | Behavior |
|-----------|----------|
| Mobile (< 768px) | Single column, full width |
| Tablet (768px+) | Two-column grid |
| Desktop (1024px+) | Three or four-column grid |

### Modals

| Breakpoint | Behavior |
|-----------|----------|
| Mobile (< 768px) | Full-screen or near-full-screen (bottom sheet pattern) |
| Tablet (768px+) | Centered overlay, max-width 560px |
| Desktop (1024px+) | Centered overlay, size depends on content type (sm/md/lg) |

### Forms

| Breakpoint | Behavior |
|-----------|----------|
| Mobile (< 768px) | Single column, full-width inputs |
| Tablet (768px+) | Two-column layout for related fields (first/last name, city/state) |
| Desktop (1024px+) | Same as tablet, with possible sidebar for help text |

### Sidebar Layouts

| Breakpoint | Behavior |
|-----------|----------|
| Mobile (< 768px) | Sidebar collapses to off-canvas drawer or moves below main content |
| Tablet (768px+) | Narrow sidebar (icon-only or collapsed) + main content |
| Desktop (1024px+) | Full sidebar with labels + main content |

</design_layer>

---

## Responsive Token Patterns

<design_layer name="responsive_tokens">

### Responsive Alias Tokens

Some alias tokens change value at different breakpoints. These are still alias-tier tokens — they reference global spacing/typography tokens but the reference changes per breakpoint.

```css
:root {
  /* Responsive aliases — values change at breakpoints */
  --spacing-page: var(--spacing-4);
  --spacing-section: var(--spacing-8);
  --font-size-hero: var(--font-size-2xl);
}

@media (min-width: 768px) {
  :root {
    --spacing-page: var(--spacing-6);
    --spacing-section: var(--spacing-12);
    --font-size-hero: var(--font-size-3xl);
  }
}

@media (min-width: 1024px) {
  :root {
    --spacing-page: var(--spacing-8);
    --spacing-section: var(--spacing-16);
    --font-size-hero: var(--font-size-4xl);
  }
}
```

### When to Use Responsive Tokens vs Component-Level Media Queries

| Approach | Use When |
|----------|----------|
| Responsive alias tokens | The same spacing/size change applies to many components (e.g., page padding) |
| Component-level media queries | A specific component needs a unique layout change at a breakpoint |
| Container queries | A component's layout depends on its container size, not viewport |

### Naming Responsive Tokens

Responsive tokens use the same naming convention as regular aliases. The "responsive" behavior is an implementation detail, not part of the name:

```
GOOD: --spacing-page (changes value at breakpoints via CSS)
BAD:  --spacing-page-mobile, --spacing-page-desktop (duplicates the token)
```

</design_layer>

---

## Responsive Design Principles

1. **Content first, layout second** — decide what content needs to be visible at each breakpoint before deciding how to lay it out
2. **Touch targets on mobile** — minimum 44x44px tap targets (WCAG 2.5.8), adequate spacing between interactive elements
3. **No horizontal scroll** — content fits within the viewport width at every breakpoint (exception: data tables with horizontal scroll indicator)
4. **Progressive disclosure** — show less on mobile, reveal more as space allows; do not hide critical content
5. **Test at breakpoint boundaries** — designs should work at 639px (just below sm) and 640px (sm), not just at the breakpoint values
6. **Viewport units with care** — `vw`/`vh` units can cause issues on mobile (browser chrome, virtual keyboards); prefer `dvh` (dynamic viewport height) or fixed values with media queries
7. **Print considerations** — if the design system covers printable content, define print-specific token overrides (`@media print`)
