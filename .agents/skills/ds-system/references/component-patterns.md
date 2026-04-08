# Component Patterns Reference

Standard component specifications for design systems. Each component defines variants, sizes, states, anatomy, token mappings, and accessibility requirements.

---

## Atomic Design Methodology

<design_layer name="atomic_design">

Components are classified into five levels based on complexity and composition:

### Atoms

The smallest, indivisible UI elements. They cannot be broken down further without losing function.

| Component | Examples |
|-----------|---------|
| Button | Primary, secondary, ghost, danger, icon-only |
| Input field | Text, textarea |
| Checkbox | Single checkbox with label |
| Radio button | Single radio with label |
| Badge | Status indicator, count |
| Avatar | Image or initials |
| Tag | Label, removable tag |
| Icon | SVG icon wrapper |
| Divider | Horizontal rule, vertical separator |

### Molecules

Small groups of atoms that function as a unit.

| Component | Composed Of |
|-----------|------------|
| Form field | Label (atom) + Input (atom) + Helper text (atom) |
| Search bar | Input (atom) + Button (atom) |
| Breadcrumb item | Link (atom) + Separator (atom) |
| Toast/notification | Icon (atom) + Text (atom) + Close button (atom) |
| Pagination item | Button (atom) + Number (atom) |

### Organisms

Complex UI sections composed of molecules and atoms.

| Component | Composed Of |
|-----------|------------|
| Navigation bar | Logo (atom) + Nav items (molecules) + Actions (molecules) |
| Card | Media (atom) + Header (molecule) + Body + Footer (molecule) |
| Modal/Dialog | Header (molecule) + Body + Footer (molecule) + Overlay |
| Table | Header row (molecule) + Data rows (molecules) + Pagination (molecule) |
| Form | Multiple form fields (molecules) + Submit button (atom) |
| Sidebar | Nav items (molecules) + Header (molecule) + Footer (molecule) |

### Templates

Page-level layouts that arrange organisms into a structure without real content.

| Template | Structure |
|----------|----------|
| Dashboard | Sidebar (organism) + Header (organism) + Content grid |
| Marketing page | Hero section + Feature grid + CTA section + Footer |
| Settings page | Navigation tabs (organism) + Form (organism) |

### Pages

Templates filled with real content. These are the final, specific instances.

The Atomic Design classification helps the design system scale. When specifying a new component, first determine its level — this clarifies which existing atoms/molecules it should compose rather than reinvent.

</design_layer>

---

## Component Documentation Pattern

<design_layer name="component_docs">

Every component specification should include these sections:

### Props Table

| Prop | Type | Default | Required | Description |
|------|------|---------|----------|-------------|
| `variant` | `'primary' \| 'secondary' \| 'ghost' \| 'danger'` | `'primary'` | No | Visual style variant |
| `size` | `'sm' \| 'md' \| 'lg'` | `'md'` | No | Size preset |
| `disabled` | `boolean` | `false` | No | Disables interaction |
| `loading` | `boolean` | `false` | No | Shows loading spinner |

### Usage Guidelines

```markdown
#### When to Use
- Use Primary for the main CTA on a page (one per view)
- Use Secondary for supporting actions alongside a primary

#### When NOT to Use
- Do not use Button for navigation — use Link instead
- Do not use Danger for non-destructive actions

#### Do / Don't

DO: Use concise, action-oriented labels ("Save changes", "Delete")
DON'T: Use vague labels ("Click here", "Submit", "OK")

DO: Use one Primary button per view for clear hierarchy
DON'T: Place two Primary buttons side by side
```

### Anatomy Diagram

Label every structural part of the component so designers and developers share vocabulary.

### Code Snippet

Include a representative usage example in the project's tech stack:

```jsx
<Button variant="primary" size="md" onClick={handleSave}>
  Save changes
</Button>
```

</design_layer>

---

## Button

### Variants

| Variant | Use Case | Visual |
|---------|----------|--------|
| **Primary** | Main CTA, form submit | Filled background, contrasting text |
| **Secondary** | Supporting actions | Outlined or muted background |
| **Ghost** | Tertiary actions, toolbar buttons | Transparent background, text-only |
| **Danger** | Destructive actions (delete, remove) | Error color background or text |
| **Link** | Inline navigation disguised as action | Underlined text, no background |

### Sizes

| Size | Height | Padding X | Font Size | Icon Size |
|------|--------|-----------|-----------|-----------|
| **sm** | `spacing-8` (32px) | `spacing-3` | `font-size-sm` | 16px |
| **md** | `spacing-10` (40px) | `spacing-4` | `font-size-base` | 20px |
| **lg** | `spacing-12` (48px) | `spacing-6` | `font-size-lg` | 24px |

### States

| State | Visual Change |
|-------|--------------|
| **Default** | Base appearance per variant |
| **Hover** | Slightly darker/lighter background |
| **Focus** | Focus ring (2px outline, offset 2px, `color-interactive`) |
| **Active** | Pressed appearance (darker than hover) |
| **Disabled** | Reduced opacity (0.5), `cursor: not-allowed` |
| **Loading** | Spinner replaces content or appears alongside, `pointer-events: none` |

### Token Mapping (Primary Variant)

```
button-primary-bg:            {color-interactive}
button-primary-bg-hover:      {color-interactive-hover}
button-primary-bg-active:     {color-interactive-active}
button-primary-text:          {color-text-on-primary}
button-primary-border:        transparent
button-primary-focus-ring:    {color-interactive}
button-primary-disabled-opacity: 0.5
```

### Accessibility

- Role: `button` (or `<button>` element)
- Keyboard: `Enter` and `Space` activate
- Focus visible: always show focus ring on keyboard navigation
- Loading state: `aria-busy="true"`, announce to screen readers
- Icon-only buttons: require `aria-label`
- Disabled: `aria-disabled="true"` (prefer over HTML `disabled` for discoverability)

---

## Input Field

### Variants

| Variant | Visual |
|---------|--------|
| **Outlined** | Border visible, transparent background |
| **Filled** | Muted background, no border (or bottom border only) |

### Sizes

| Size | Height | Padding X | Font Size |
|------|--------|-----------|-----------|
| **sm** | `spacing-8` | `spacing-3` | `font-size-sm` |
| **md** | `spacing-10` | `spacing-4` | `font-size-base` |
| **lg** | `spacing-12` | `spacing-4` | `font-size-lg` |

### States

| State | Visual Change |
|-------|--------------|
| **Default** | Standard border/background |
| **Hover** | Border color darkens slightly |
| **Focus** | Border becomes `color-interactive`, focus ring appears |
| **Disabled** | Reduced opacity, `cursor: not-allowed`, no interaction |
| **Error** | Border becomes `color-error`, error message appears below |
| **Success** | Border becomes `color-success` (optional, use sparingly) |
| **Read-only** | Visually distinct from disabled — content selectable but not editable |

### Anatomy

```
[Label]
[Prefix Icon] [Input Text / Placeholder] [Suffix Icon / Clear Button]
[Helper Text / Error Message]
```

### Token Mapping

```
input-bg:                 {color-bg-surface}
input-bg-disabled:        {color-bg-muted}
input-border:             {color-border-default}
input-border-hover:       {color-border-strong}
input-border-focus:       {color-interactive}
input-border-error:       {color-error}
input-text:               {color-text-primary}
input-placeholder:        {color-text-tertiary}
input-label:              {color-text-primary}
input-helper:             {color-text-secondary}
input-error-text:         {color-error}
input-radius:             {radius-md}
```

### Accessibility

- Always pair with `<label>` element linked via `for`/`id`
- Error messages linked via `aria-describedby`
- Required fields: `aria-required="true"` and visual indicator
- Error state: `aria-invalid="true"`

---

## Select / Dropdown

### Variants

Same as Input Field (outlined, filled).

### States

Same as Input Field plus:
- **Open** — dropdown menu visible, trigger shows active/open state
- **Option hover** — highlighted option in dropdown list
- **Option selected** — checkmark or highlight on selected option

### Anatomy

```
[Label]
[Selected Value / Placeholder] [Chevron Icon]
  +---------------------+
  | Option 1            |  <- hover highlight
  | Option 2 checkmark  |  <- selected
  | Option 3            |
  | --- Group Label --- |  <- optional grouping
  | Option 4            |
  +---------------------+
[Helper Text / Error Message]
```

### Accessibility

- Use `listbox` pattern or native `<select>` depending on customization needs
- Arrow keys navigate options
- `Enter` selects, `Escape` closes
- Type-ahead: typing characters jumps to matching option
- `aria-expanded` on trigger, `aria-selected` on options

---

## Checkbox

### States

| State | Visual |
|-------|--------|
| **Unchecked** | Empty box with border |
| **Checked** | Filled box with checkmark icon |
| **Indeterminate** | Dash icon (for parent checkboxes with mixed children) |
| **Disabled** | Reduced opacity for any of the above states |
| **Focus** | Focus ring around the checkbox |
| **Error** | Error border color, error message below |

### Token Mapping

```
checkbox-border:           {color-border-default}
checkbox-border-checked:   {color-interactive}
checkbox-bg-checked:       {color-interactive}
checkbox-icon:             {color-text-on-primary}
checkbox-label:            {color-text-primary}
checkbox-size-sm:          16px
checkbox-size-md:          20px
checkbox-radius:           {radius-sm}
```

### Accessibility

- Use `<input type="checkbox">` or `role="checkbox"`
- `Space` toggles state
- Indeterminate: `aria-checked="mixed"`
- Group related checkboxes with `<fieldset>` and `<legend>`

---

## Radio Button

Similar to Checkbox but:
- Circular shape, filled dot when selected
- Only one option selectable per group
- No indeterminate state
- Group with `role="radiogroup"`, individual items with `role="radio"`
- Arrow keys navigate within group

---

## Card

### Variants

| Variant | Use Case |
|---------|----------|
| **Content** | Static information display — article preview, profile summary |
| **Interactive** | Clickable — navigates to detail view, selectable |
| **Media** | Image or video header with content below |

### Anatomy

```
+----------------------------+
| [Media / Image]            |  <- optional
+----------------------------+
| [Header / Title]           |
| [Subtitle / Meta]          |  <- optional
|                            |
| [Body Content]             |
|                            |
| [Footer / Actions]         |  <- optional
+----------------------------+
```

### Token Mapping

```
card-bg:              {color-bg-surface}
card-border:          {color-border-default}
card-border-radius:   {radius-lg}
card-shadow:          {shadow-sm}
card-shadow-hover:    {shadow-md}       # interactive variant only
card-padding:         {spacing-6}
card-header-text:     {color-text-primary}
card-body-text:       {color-text-secondary}
card-gap:             {spacing-4}
```

### Accessibility

- Interactive cards: wrap in `<a>` or `<button>`, or use `role="link"` / `role="button"`
- Card title should be a heading element (`h3`, `h4`) for document outline
- Media: `alt` text on images

---

## Modal / Dialog

### Anatomy

```
[Overlay — semi-transparent backdrop]
  +----------------------------+
  | [Header]    [Close X]      |
  +----------------------------+
  |                            |
  | [Body Content]             |
  |                            |
  +----------------------------+
  |         [Footer Actions]   |
  +----------------------------+
```

### Sizes

| Size | Max Width |
|------|-----------|
| **sm** | 400px |
| **md** | 560px |
| **lg** | 720px |
| **full** | 100vw - margins |

### Token Mapping

```
modal-bg:              {color-bg-surface}
modal-overlay:         rgb(0 0 0 / 0.5)
modal-border-radius:   {radius-xl}
modal-shadow:          {shadow-xl}
modal-padding:         {spacing-6}
modal-header-text:     {color-text-primary}
modal-header-border:   {color-border-default}
modal-footer-border:   {color-border-default}
```

### Accessibility

- `role="dialog"` with `aria-modal="true"`
- `aria-labelledby` pointing to the header
- Focus trap: tab cycles within the modal
- `Escape` closes the modal
- Return focus to trigger element on close

---

## Navigation Bar

### Anatomy

```
+----------------------------------------------+
| [Logo] [Nav Items...] [Actions / Avatar]     |
+----------------------------------------------+
```

### Token Mapping

```
navbar-bg:             {color-bg-surface}
navbar-border:         {color-border-default}
navbar-height:         {spacing-16} (64px)
navbar-shadow:         {shadow-sm}
navbar-text:           {color-text-primary}
navbar-text-active:    {color-interactive}
navbar-padding-x:      {spacing-6}
```

### Responsive Behavior

- Desktop: horizontal nav items
- Mobile: hamburger menu with slide-out drawer or dropdown

---

## Breadcrumb

### Anatomy

```
Home / Category / Subcategory / Current Page
```

Separator: `/` or `>` or chevron icon.

### Token Mapping

```
breadcrumb-text:          {color-text-secondary}
breadcrumb-text-current:  {color-text-primary}
breadcrumb-text-hover:    {color-interactive}
breadcrumb-separator:     {color-text-tertiary}
breadcrumb-font-size:     {font-size-sm}
```

### Accessibility

- `<nav aria-label="Breadcrumb">`
- Current page: `aria-current="page"`
- Separator is decorative — `aria-hidden="true"`

---

## Tabs

### Variants

| Variant | Visual |
|---------|--------|
| **Underline** | Active tab has bottom border indicator |
| **Pill** | Active tab has filled background |
| **Enclosed** | Tabs look like folder tabs, content area bordered |

### States

| State | Visual |
|-------|--------|
| **Default** | Muted text, no indicator |
| **Hover** | Slightly highlighted |
| **Active** | Bold text, indicator visible |
| **Focus** | Focus ring |
| **Disabled** | Reduced opacity |

### Token Mapping

```
tab-text:              {color-text-secondary}
tab-text-active:       {color-text-primary}
tab-text-hover:        {color-text-primary}
tab-indicator:         {color-interactive}
tab-bg-active:         {color-bg-surface}     # pill variant
tab-padding-x:         {spacing-4}
tab-padding-y:         {spacing-2}
```

### Accessibility

- `role="tablist"` on container
- `role="tab"` on each tab, `role="tabpanel"` on content
- `aria-selected="true"` on active tab
- Arrow keys navigate between tabs
- `Tab` key moves focus from tab to panel content

---

## Toast / Notification

### Variants

| Variant | Use Case | Color |
|---------|----------|-------|
| **Info** | General information | `color-info` (blue) |
| **Success** | Action completed | `color-success` (green) |
| **Warning** | Caution needed | `color-warning` (amber) |
| **Error** | Action failed | `color-error` (red) |

### Anatomy

```
+--------------------------------------+
| [Icon] [Title]                [X]    |
|        [Description]                 |
|        [Action Link]                 |
+--------------------------------------+
```

### Token Mapping

```
toast-bg:              {color-bg-surface}
toast-border-radius:   {radius-lg}
toast-shadow:          {shadow-lg}
toast-padding:         {spacing-4}
toast-title:           {color-text-primary}
toast-description:     {color-text-secondary}
toast-icon-info:       {color-info}
toast-icon-success:    {color-success}
toast-icon-warning:    {color-warning}
toast-icon-error:      {color-error}
```

### Accessibility

- `role="alert"` for errors, `role="status"` for info/success
- Auto-dismiss: minimum 5 seconds, respect `prefers-reduced-motion`
- Dismissible: close button always available
- Stack position: consistent corner, newest on top or bottom

---

## Table

### Anatomy

```
+--------------------------------------+
| Col 1 ^v  | Col 2 ^v  | Col 3 ^v   |  <- sortable headers
+--------------------------------------+
| Cell      | Cell      | Cell        |
| Cell      | Cell      | Cell        |  <- alternating row bg (optional)
| Cell      | Cell      | Cell        |
+--------------------------------------+
|            Pagination                |
+--------------------------------------+
```

### Token Mapping

```
table-header-bg:       {color-bg-muted}
table-header-text:     {color-text-primary}
table-header-font:     {font-weight-semibold}
table-row-bg:          {color-bg-surface}
table-row-bg-alt:      {color-bg-muted}        # striped rows
table-row-bg-hover:    {color-bg-muted}
table-row-bg-selected: {color-primary-50}
table-border:          {color-border-default}
table-cell-padding:    {spacing-3} {spacing-4}
table-text:            {color-text-primary}
```

### Accessibility

- Use `<table>`, `<thead>`, `<tbody>`, `<th scope="col">` elements
- Sortable headers: `aria-sort="ascending"` / `"descending"` / `"none"`
- Selectable rows: `aria-selected`
- Caption or `aria-label` describing the table's content

---

## Pagination

### Anatomy

```
[Prev] [1] [2] [3] [...] [10] [Next]
```

### Token Mapping

```
pagination-text:           {color-text-secondary}
pagination-text-active:    {color-text-on-primary}
pagination-bg-active:      {color-interactive}
pagination-bg-hover:       {color-bg-muted}
pagination-border-radius:  {radius-md}
pagination-size:           {spacing-10} (40px square)
```

### Accessibility

- `<nav aria-label="Pagination">`
- Current page: `aria-current="page"`
- Disabled prev/next: `aria-disabled="true"`

---

## General Component Principles

1. **Every visual property maps to a token** — no raw hex codes, pixel values, or font names in component specs
2. **States are complete** — default, hover, focus, active, disabled at minimum; loading and error where applicable
3. **Sizes scale with tokens** — small, medium, large map to spacing and font size tokens
4. **Accessibility is specified** — ARIA roles, keyboard interaction, focus management for every interactive component
5. **Responsive behavior noted** — how the component adapts across breakpoints (detailed in [responsive-design.md](responsive-design.md))
6. **Atomic Design level declared** — every component is classified as atom, molecule, or organism
7. **Usage guidelines included** — when to use, when not to use, with do/don't examples for common mistakes
