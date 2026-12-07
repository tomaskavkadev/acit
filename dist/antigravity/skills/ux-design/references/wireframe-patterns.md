# Wireframe Patterns Reference

Conventions for creating text-based ASCII/markdown wireframes with annotations, layout grids, and component notation.

---

## ASCII Wireframe Conventions

### Box Drawing Characters

| Character | Use |
|-----------|-----|
| `┌ ┐ └ ┘` | Corners of containers |
| `─` | Horizontal borders |
| `│` | Vertical borders |
| `├ ┤ ┬ ┴ ┼` | Border intersections |
| `[ ]` | Interactive elements (buttons, links, tabs) |
| `( )` | Non-interactive labels or badges |
| `< >` | Icons or visual indicators |
| `...` | Truncated content |
| `═` | Section dividers (emphasis) |

### Container Notation

```
┌─── Container Name ──────────────────┐
│                                     │
│  Content here                       │
│                                     │
└─────────────────────────────────────┘
```

### Nested Containers

```
┌─── Outer Container ─────────────────┐
│                                     │
│  ┌─── Inner A ────┐  ┌── Inner B ─┐│
│  │                 │  │            ││
│  │  Content        │  │  Content   ││
│  │                 │  │            ││
│  └─────────────────┘  └────────────┘│
│                                     │
└─────────────────────────────────────┘
```

---

## Component Notation

### Text Elements

```
# Page Title                          — H1 heading
## Section Heading                    — H2 heading
### Subsection                        — H3 heading

Lorem ipsum dolor sit amet...         — Body text
(Muted helper text)                   — Secondary/muted text
```

### Interactive Elements

```
[Button Label]                        — Primary button
[Secondary Action]                    — Secondary button (outline)
[✕]                                   — Close / dismiss button
[▼ Dropdown Label]                    — Dropdown / select
[☐ Checkbox Label]                    — Unchecked checkbox
[☑ Checkbox Label]                    — Checked checkbox
[○ Radio Option]                      — Unselected radio
[● Radio Option]                      — Selected radio
[🔍 ___________________]              — Search input
[_____________________]               — Text input
[_______________▼]                    — Select input
[Toggle: ON ●───]                     — Toggle switch (on)
[Toggle: ───● OFF]                    — Toggle switch (off)
```

### Data Display

```
┌──────────────────────────────────────┐
│ Name          │ Status    │ Actions  │ — Table header
├──────────────────────────────────────┤
│ Project Alpha │ (Active)  │ [Edit]   │ — Table row
│ Project Beta  │ (Draft)   │ [Edit]   │
│ Project Gamma │ (Archived)│ [View]   │
└──────────────────────────────────────┘
  Showing 1-3 of 42          [< 1 2 3 >]  — Pagination
```

### Cards

```
┌─── Card ────────────────────────────┐
│  <Icon> Card Title          (Badge) │
│                                     │
│  Description text goes here with    │
│  enough detail to be useful.        │
│                                     │
│  Key: Value     Key: Value          │
│                                     │
│             [Primary] [Secondary]   │
└─────────────────────────────────────┘
```

### Navigation

```
[Logo]     [Nav Item] [Nav Item] [Nav Item]     [Avatar ▼]
─────────────────────────────────────────────────────────
```

```
Breadcrumbs: Home > Section > Current Page
```

### Notifications

```
┌─ ✓ Success ─────────────────────[✕]─┐
│  Your changes have been saved.       │
└──────────────────────────────────────┘

┌─ ⚠ Warning ─────────────────────[✕]─┐
│  Storage is nearly full (90%).       │
│  [Manage Storage]                    │
└──────────────────────────────────────┘

┌─ ✗ Error ───────────────────────[✕]─┐
│  Failed to save changes.             │
│  [Retry]                             │
└──────────────────────────────────────┘
```

---

## Layout Grid Patterns

### 12-Column Grid Reference

```
|  1  |  2  |  3  |  4  |  5  |  6  |  7  |  8  |  9  | 10  | 11  | 12  |
```

Common column spans:

| Layout | Columns | Use |
|--------|---------|-----|
| Full width | 12 | Hero sections, full-width content |
| Content + sidebar | 8 + 4 | Main content with supporting sidebar |
| Content + sidebar | 9 + 3 | Content-heavy with narrow sidebar |
| Two equal columns | 6 + 6 | Comparison, side-by-side |
| Three equal columns | 4 + 4 + 4 | Card grids, feature lists |
| Four equal columns | 3 + 3 + 3 + 3 | Dashboard widgets, thumbnails |
| Centered content | 2 + 8 + 2 | Article pages, forms |
| Narrow centered | 3 + 6 + 3 | Login forms, simple dialogs |

### Grid Annotation

Mark column spans in wireframes:

```
┌─────────────────────────────────────────────────────┐
│                    (cols 1-12: header)               │
├────────────┬────────────────────────────────────────┤
│            │                                        │
│ (cols 1-3) │         (cols 4-12: main)              │
│  sidebar   │                                        │
│            │                                        │
└────────────┴────────────────────────────────────────┘
```

---

## Annotation Syntax

### Inline Annotations

Place annotations directly in the wireframe using comment notation:

```
┌─────────────────────────────────────┐
│ [Save Changes]                      │  ← Primary CTA, disabled until form valid
│ [Cancel]                            │  ← Returns to previous screen, no save
└─────────────────────────────────────┘
```

### Annotation Block

For detailed notes, add a numbered annotation block below the wireframe:

```
┌──────────────────────────────┐
│  [1] ________________        │
│  [2] ________________        │
│  [3] [▼ Select...]          │
│                              │
│         [4: Submit]          │
└──────────────────────────────┘

ANNOTATIONS:
[1] Full name — required, max 100 chars, validates on blur
[2] Email — required, validates email format, checks uniqueness on blur
[3] Role selector — options loaded from API, default "Member"
[4] Submit — disabled until all required fields valid, shows spinner on click
```

### Data Annotations

Specify where content comes from:

```
# {user.displayName}'s Dashboard       — Dynamic: from user profile API
(Member since {user.createdAt})         — Dynamic: formatted date

┌─── Recent Activity ─────────────────┐
│ {activities[0..4]}                   │  — API: GET /activities?limit=5
│                                     │
│ [View All Activity]                 │  — Navigates to /activity
└─────────────────────────────────────┘
```

---

## State Annotations

### Component State Variants

Show multiple states of the same component:

```
--- Button States ---

Default:   [Save Changes]
Hover:     [Save Changes] (highlighted)
Loading:   [⟳ Saving...]  (disabled)
Success:   [✓ Saved]      (auto-revert to Default after 2s)
Disabled:  [Save Changes] (grayed, not clickable)

--- Input States ---

Default:   [_________________________]  Label above
Focus:     [_________________________]  Blue border, label floats
Error:     [_________________________]  Red border
           ⚠ This field is required     Error message below
Disabled:  [_________________________]  Gray background
```

### Screen State Variants

Document full-screen states separately:

```
=== User List: Loading ===
┌─────────────────────────────────┐
│ ████████████  ██████  ████████  │  — Skeleton row
│ ████████████  ██████  ████████  │
│ ████████████  ██████  ████████  │
└─────────────────────────────────┘

=== User List: Empty ===
┌─────────────────────────────────┐
│                                 │
│        <People Icon>            │
│    No users found               │
│    Add your first team member   │
│       [+ Add User]              │
│                                 │
└─────────────────────────────────┘

=== User List: Error ===
┌─────────────────────────────────┐
│                                 │
│        <Warning Icon>           │
│    Could not load users         │
│    Check your connection        │
│         [Retry]                 │
│                                 │
└─────────────────────────────────┘
```

---

## Responsive Layout Notation

### Side-by-Side Comparison

Show the same screen at different breakpoints:

```
=== Dashboard: Desktop (>= 1024px) ===

┌────────────────────────────────────────────────────┐
│ [Logo]    [Dashboard] [Projects] [Settings] [User] │
├──────────┬─────────────────────────────────────────┤
│ Sidebar  │  ┌──────────┐ ┌──────────┐ ┌─────────┐ │
│          │  │ Widget A  │ │ Widget B  │ │Widget C │ │
│ • Item 1 │  └──────────┘ └──────────┘ └─────────┘ │
│ • Item 2 │                                         │
│ • Item 3 │  ┌────────────────────────────────────┐ │
│          │  │ Main Content Area                   │ │
│          │  │                                     │ │
│          │  └────────────────────────────────────┘ │
└──────────┴─────────────────────────────────────────┘


=== Dashboard: Tablet (768-1023px) ===

┌──────────────────────────────────────┐
│ [☰]  [Logo]               [User]    │
├──────────────────────────────────────┤
│  ┌────────────┐ ┌────────────┐      │
│  │ Widget A    │ │ Widget B    │      │
│  └────────────┘ └────────────┘      │
│  ┌────────────┐                     │
│  │ Widget C    │                     │
│  └────────────┘                     │
│  ┌──────────────────────────────┐   │
│  │ Main Content Area             │   │
│  └──────────────────────────────┘   │
└──────────────────────────────────────┘


=== Dashboard: Mobile (< 768px) ===

┌──────────────────────┐
│ [☰]  [Logo]   [User] │
├──────────────────────┤
│ ┌──────────────────┐ │
│ │ Widget A          │ │
│ └──────────────────┘ │
│ ┌──────────────────┐ │
│ │ Widget B          │ │
│ └──────────────────┘ │
│ ┌──────────────────┐ │
│ │ Widget C          │ │
│ └──────────────────┘ │
│ ┌──────────────────┐ │
│ │ Main Content      │ │
│ └──────────────────┘ │
├──────────────────────┤
│ [Home][Search][Menu] │
└──────────────────────┘
```

### Responsive Behavior Notes

After responsive wireframes, add a behavior summary:

```
RESPONSIVE NOTES:
- Sidebar: visible on desktop, hamburger on tablet/mobile
- Widgets: 3-col on desktop, 2-col on tablet, stacked on mobile
- Navigation: top bar on desktop/tablet, bottom bar on mobile
- Tables: horizontal scroll on mobile, full display on desktop
- Modals: centered on desktop/tablet, full-screen sheet on mobile
```

---

## Common Page Templates

### Landing Page

```
┌─────────────────────────────────────────────┐
│ [Logo]        [Features] [Pricing] [Login]  │
├─────────────────────────────────────────────┤
│                                             │
│        # Main Headline                      │
│        Subheadline / value proposition      │
│                                             │
│        [Primary CTA]  [Secondary CTA]       │
│                                             │
├─────────────────────────────────────────────┤
│  ┌───────────┐ ┌───────────┐ ┌───────────┐ │
│  │ Feature 1 │ │ Feature 2 │ │ Feature 3 │ │
│  │           │ │           │ │           │ │
│  │ Desc...   │ │ Desc...   │ │ Desc...   │ │
│  └───────────┘ └───────────┘ └───────────┘ │
├─────────────────────────────────────────────┤
│  Social proof / testimonials                │
├─────────────────────────────────────────────┤
│  [Footer links]           [Copyright]       │
└─────────────────────────────────────────────┘
```

### Dashboard

```
┌─────────────────────────────────────────────┐
│ [Logo]  [Search...]           [🔔] [Avatar] │
├──────────┬──────────────────────────────────┤
│          │  # Dashboard                     │
│ Sidebar  │                                  │
│          │  ┌─────┐ ┌─────┐ ┌─────┐ ┌────┐ │
│ • Active │  │ KPI │ │ KPI │ │ KPI │ │KPI │ │
│ • Item   │  └─────┘ └─────┘ └─────┘ └────┘ │
│ • Item   │                                  │
│ • Item   │  ┌───────────────┐ ┌───────────┐ │
│          │  │ Chart / Graph │ │ Activity  │ │
│ ──────── │  │               │ │ Feed      │ │
│ Settings │  │               │ │           │ │
│ Help     │  └───────────────┘ └───────────┘ │
└──────────┴──────────────────────────────────┘
```

### Form Page

```
┌─────────────────────────────────────────────┐
│ [← Back]            # Create New Item       │
├─────────────────────────────────────────────┤
│                                             │
│     ## Section 1                            │
│                                             │
│     Label                                   │
│     [_____________________________]         │
│                                             │
│     Label                                   │
│     [_____________________________]         │
│                                             │
│     Label              Label                │
│     [______________]   [______________]     │
│                                             │
│     ## Section 2                            │
│                                             │
│     Label                                   │
│     [______________________________|        │
│     |                              |        │
│     |______________________________|        │
│                                             │
│     [☐ I agree to the terms]                │
│                                             │
│              [Cancel]  [Create Item]        │
│                                             │
└─────────────────────────────────────────────┘
```

### List/Detail (Master-Detail)

```
=== List View ===

┌─────────────────────────────────────────────┐
│ # Items           [🔍 Search...] [+ New]    │
├─────────────────────────────────────────────┤
│ [Filter ▼] [Sort ▼]        Showing 1-10/42 │
├─────────────────────────────────────────────┤
│ ┌─────────────────────────────────────────┐ │
│ │ Item Name            (Status)   [→]     │ │
│ │ Brief description...                    │ │
│ └─────────────────────────────────────────┘ │
│ ┌─────────────────────────────────────────┐ │
│ │ Item Name            (Status)   [→]     │ │
│ │ Brief description...                    │ │
│ └─────────────────────────────────────────┘ │
│                                             │
│              [< 1 2 3 ... 5 >]              │
└─────────────────────────────────────────────┘


=== Detail View ===

┌─────────────────────────────────────────────┐
│ [← Back to Items]              [Edit] [Delete]│
├─────────────────────────────────────────────┤
│                                             │
│  # Item Name                     (Status)   │
│  Created: Jan 15, 2026  |  Owner: Jane Doe  │
│                                             │
│  ┌─── Details ──────────────────────────┐   │
│  │                                      │   │
│  │  Key: Value                          │   │
│  │  Key: Value                          │   │
│  │  Key: Value                          │   │
│  │                                      │   │
│  └──────────────────────────────────────┘   │
│                                             │
│  ┌─── Related Items ────────────────────┐   │
│  │ • Related item 1                     │   │
│  │ • Related item 2                     │   │
│  └──────────────────────────────────────┘   │
│                                             │
└─────────────────────────────────────────────┘
```

---

## Wireframe Checklist

Use this checklist when producing wireframes in Phase 5:

**Structure:**
- [ ] Every screen from the user flows has a wireframe
- [ ] Layout grid is indicated (column spans)
- [ ] Component hierarchy is clear (primary, secondary, tertiary)
- [ ] Navigation is visible and consistent across screens

**Annotation:**
- [ ] Every interactive element has behavior annotation
- [ ] Data sources are indicated for dynamic content
- [ ] Validation rules noted for form fields
- [ ] Links/buttons annotate their destination or action

**States:**
- [ ] Loading state wireframed for data-dependent screens
- [ ] Empty state wireframed for list/collection screens
- [ ] Error state wireframed for fallible screens
- [ ] Key component states documented (hover, focus, disabled)

**Responsive:**
- [ ] Mobile layout shown for each primary screen
- [ ] Tablet layout shown if behavior differs from mobile/desktop
- [ ] Responsive behavior notes document layout changes
- [ ] Touch targets meet minimum size on mobile wireframes

---

## Gamification Component Templates

### Progress Bar

```
┌─── Onboarding Progress ────────────────────┐
│                                            │
│  [✓] Create account                       │
│  [✓] Set up profile                       │
│  [●] Connect integrations    ← Current    │
│  [○] Invite team members                  │
│  [○] Complete first project               │
│                                            │
│  ═══════════════════●──────────  60%       │
│                                            │
│  [Skip for now]          [Continue Setup]  │
└────────────────────────────────────────────┘

ANNOTATIONS:
- Progress bar: fills proportionally; percentage label right-aligned
- Steps: completed = checkmark, current = filled circle, future = empty circle
- "Skip for now": does not break progress; step becomes accessible later
- Progress persists across sessions
```

### Streak Indicator

```
┌─── Your Streak ────────────────────────────┐
│                                            │
│  🔥 12 days                                │
│                                            │
│  M  T  W  T  F  S  S                      │
│  ●  ●  ●  ●  ●  ○  ○    ← This week      │
│  ●  ●  ●  ●  ●  ●  ●    ← Last week      │
│                                            │
│  (Best streak: 21 days)                    │
│  [1 freeze available]                      │
│                                            │
└────────────────────────────────────────────┘

ANNOTATIONS:
- ● = active day, ○ = future day, ◐ = frozen day (used a freeze)
- Streak count: large, prominent number
- Weekly calendar: visual history for context
- "Best streak": positive framing, not shame for breaking
- Freeze: reduces anxiety; shown as available count
```

### Achievement Card

```
┌─── Achievement ────────────────────────────┐
│                                            │
│  <Trophy Icon>  Power User                 │
│                                            │
│  Used every feature at least once.         │
│  Earned: March 10, 2026                    │
│                                            │
│  ═══════════════════════════  100%          │
│  5 of 5 features explored                  │
│                                            │
└────────────────────────────────────────────┘

ANNOTATIONS:
- Icon: reflects achievement category (exploration, mastery, milestone)
- Progress bar: shows how close to completion (for in-progress achievements)
- Description: clear criteria, no hidden requirements
- Date earned: provides timeline context
```

### Social Proof Banner

```
┌────────────────────────────────────────────┐
│  <Users Icon> 1,247 teams use this feature │
│  (Updated weekly)                          │
└────────────────────────────────────────────┘

ANNOTATIONS:
- Count must be accurate and auto-updating
- "(Updated weekly)": transparency about data freshness
- Do not use if count is below a meaningful threshold (< 50)
```
