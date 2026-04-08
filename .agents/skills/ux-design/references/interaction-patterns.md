# Interaction Patterns Reference

Common UI patterns for navigation, forms, feedback, states, and responsive behavior.

---

## Navigation Patterns

### Tabs

Use when switching between related views within the same context.

**When to use:** 2-7 peer-level sections, user needs quick switching, content is not sequential.

**Behavior:**
- Active tab is visually distinct
- Tab content loads without page navigation
- Keyboard: Arrow keys switch tabs, Tab key moves into tab content
- URL updates to reflect active tab (deep-linkable)
- Content area height should not cause page jump when switching

**States:**
| State | Visual Treatment |
|-------|-----------------|
| Default | Inactive style, clickable |
| Active | Highlighted, visually connected to content |
| Hover | Subtle highlight on inactive tabs |
| Focus | Focus ring visible |
| Disabled | Grayed out, not clickable, aria-disabled |

### Breadcrumbs

Use for hierarchical navigation showing the user's location.

**When to use:** 3+ levels of hierarchy, user needs to backtrack, pages have a clear parent-child relationship.

**Behavior:**
- Shows current location in the hierarchy
- Each ancestor is a clickable link
- Current page is the last item, not a link
- Separator between items (typically `/` or `>`)
- Mobile: collapse to show parent only, or truncate middle items

### Sidebar Navigation

Use for persistent navigation to primary sections.

**When to use:** Application with 5+ primary sections, user switches between sections frequently, sufficient viewport width.

**Behavior:**
- Active section is highlighted
- Expandable sub-sections for hierarchical content
- Collapsible on narrow viewports (hamburger menu or icon-only mode)
- Scroll independently of main content if sidebar is long
- Current section remains visible when scrolling

**Responsive strategy:**
| Viewport | Behavior |
|----------|----------|
| Desktop (>= 1024px) | Full sidebar visible |
| Tablet (768-1023px) | Icon-only sidebar or collapsible |
| Mobile (< 768px) | Hidden, toggle with hamburger |

### Search

Use as an alternative navigation method for content-rich applications.

**Behavior:**
- Accessible via keyboard shortcut (Cmd/Ctrl + K)
- Debounce input (300ms recommended)
- Show results as user types (autocomplete)
- Results grouped by category when multiple content types exist
- Empty query shows recent searches or suggestions
- "No results" state includes alternative suggestions

---

## Form Patterns

### Inline Validation

Validate fields as the user interacts with them.

**Timing:**
| Event | Action |
|-------|--------|
| On blur (leaving field) | Validate the field; show error if invalid |
| On input (while typing) | Only validate after the field has been blurred once and had an error |
| On submit | Validate all fields; focus first error field |

**Error display:**
- Error message appears directly below the field
- Error icon appears inside or adjacent to the field
- Field border changes to error color
- Error text uses a distinct color with sufficient contrast
- Error message describes the specific problem and suggests a fix

**Pattern:**
```
┌─────────────────────────────┐
│ Email address               │ ← Label
├─────────────────────────────┤
│ user@example                │ ← Input (error border)
└─────────────────────────────┘
  ⚠ Enter a complete email    ← Error message
    address (e.g., name@company.com)
```

### Progressive Disclosure

Show fields conditionally based on user input.

**When to use:** Optional details that most users skip, fields that depend on a prior selection, advanced options that add complexity.

**Behavior:**
- Hidden fields animate smoothly into view
- Focus moves to the first new field when disclosed
- Hiding fields does not lose entered data (preserve in case user toggles back)
- Trigger is clear (checkbox, radio, "Show advanced" link)

### Multi-step Forms (Wizards)

Break long forms into sequential steps.

**Structure:**
```
[Step 1: Account] → [Step 2: Profile] → [Step 3: Preferences] → [Review]
```

**Behavior:**
- Progress indicator shows current step and total steps
- "Back" and "Next" buttons on every step
- "Cancel" exits the wizard with a confirmation if data has been entered
- Each step validates before advancing
- Final step shows a review of all entered data
- Data persists if the user navigates back
- Optional: save progress for resumption later

### Form Layout Rules

| Element | Guideline |
|---------|-----------|
| Labels | Above the field (not beside) for mobile compatibility |
| Required indicator | Asterisk (*) with "* Required" note at top of form |
| Help text | Below the label, above the field, in muted style |
| Error text | Below the field, in error color |
| Button alignment | Primary right, secondary (Cancel) left, or both right with primary rightmost |
| Field width | Match expected input length (don't use full width for zip codes) |

---

## Feedback Patterns

### Notifications / Toasts

Temporary, non-blocking messages for status updates.

**When to use:** Confirming an action succeeded, non-critical information updates, background process completion.

**Behavior:**
- Appear at a consistent location (top-right or bottom-center recommended)
- Auto-dismiss after 5-8 seconds for informational messages
- Persist until dismissed for error or action-required messages
- Stackable (new notifications push older ones)
- Include dismiss button (X)
- Screen reader announces via aria-live region

**Types:**
| Type | Use | Auto-dismiss | Example |
|------|-----|-------------|---------|
| Success | Action completed | Yes (5s) | "Settings saved" |
| Info | Status update | Yes (8s) | "3 new messages" |
| Warning | Needs attention | No | "Storage nearly full" |
| Error | Action failed | No | "Failed to save — try again" |

### Modal Dialogs

Focused interaction that blocks the main content.

**When to use:** Confirming destructive actions, collecting a small amount of information, displaying critical information that requires acknowledgment.

**When NOT to use:** Displaying large amounts of content, multi-step processes (use a page instead), non-critical information (use a toast).

**Behavior:**
- Backdrop overlay dims main content
- Focus trapped within modal
- Escape key and backdrop click close the modal (unless it's a confirmation)
- Close button (X) in top-right corner
- Primary action button right-aligned
- Destructive action button in danger/red style
- Focus returns to trigger element on close
- Body scroll locked while modal is open

**Size guidance:**
| Content | Width |
|---------|-------|
| Confirmation | 400-480px |
| Form (small) | 480-560px |
| Content display | 560-720px |
| Maximum | 720px or 80% viewport |

### Loading States

Indicate that content or actions are in progress.

**Types:**
| Duration | Pattern |
|----------|---------|
| < 1s | No indicator needed (action feels instant) |
| 1-3s | Spinner or subtle animation |
| 3-10s | Skeleton screen (preferred) or spinner with label |
| > 10s | Progress bar with percentage or status text |
| Indeterminate | Skeleton screen or pulsing animation |

**Skeleton screens:**
- Mirror the layout of the content that will load
- Use animated placeholder blocks (pulsing gray rectangles)
- Show the page structure immediately; content fills in progressively
- Preferred over spinners because they set expectations for content layout

### Empty States

Displayed when a view has no content to show.

**Components:**
1. Illustration or icon (optional, not decorative only)
2. Heading explaining the empty state
3. Description with context or next steps
4. Call-to-action to create or add content

**Examples:**
```
No projects yet

You haven't created any projects.
Get started by creating your first one.

[+ Create Project]
```

**Variants:**
| Scenario | Message Approach |
|----------|-----------------|
| First use (no data exists) | Welcoming, guide to first action |
| Filtered results (data exists, filter excludes all) | Suggest broadening filter or clearing it |
| Search no results | Suggest alternative terms or show related content |
| Deleted/archived content | Confirm the action, offer undo if applicable |

### Error States

Displayed when something goes wrong.

**Levels:**
| Level | Scope | Pattern |
|-------|-------|---------|
| Field-level | Single input | Inline error below field |
| Form-level | Submission failure | Banner at top of form |
| Section-level | API failure for a component | Error card with retry |
| Page-level | Full page failure | Full-page error with navigation |

**Error message structure:**
1. What happened (clear description)
2. Why it happened (if known and useful)
3. What to do next (specific action)

**Example:**
```
Could not load your projects

We're having trouble connecting to the server.
Check your connection and try again.

[Retry]
```

---

## Responsive Design Patterns

### Breakpoints

Standard breakpoints for responsive layout decisions:

| Name | Width | Common Devices |
|------|-------|----------------|
| Mobile S | < 375px | Small phones |
| Mobile | 375-767px | Standard phones |
| Tablet | 768-1023px | Tablets, small laptops |
| Desktop | 1024-1439px | Standard desktop |
| Desktop L | >= 1440px | Large monitors |

### Layout Adaptation Strategies

| Pattern | Mobile | Tablet | Desktop |
|---------|--------|--------|---------|
| Navigation | Hamburger menu | Collapsed sidebar or bottom tabs | Full sidebar |
| Grid | 1 column | 2 columns | 3-4 columns |
| Tables | Card list or horizontal scroll | Condensed columns | Full table |
| Modals | Full-screen sheet | Centered modal | Centered modal |
| Side panel | Full-screen overlay | Slide-over panel | Inline panel |
| Actions | Bottom sheet or FAB | Toolbar | Inline buttons |

### Touch Target Rules

| Element | Minimum Size | Minimum Spacing |
|---------|-------------|----------------|
| Buttons | 44x44px | 8px between targets |
| Links (inline text) | Use adequate line-height (1.5+) | — |
| Icon buttons | 44x44px (icon can be 24px within) | 8px between targets |
| List items (tappable) | 44px height minimum | — |
| Checkbox/Radio | 44x44px tap area | 8px between options |

---

## State Management Patterns

### Component State Matrix Template

Use this template to define states for every interactive component:

| Component | Default | Hover | Active/Pressed | Focus | Disabled | Loading | Error | Success | Empty |
|-----------|---------|-------|----------------|-------|----------|---------|-------|---------|-------|
| Button | [style] | [style] | [style] | [style] | [style] | [style] | — | — | — |
| Input | [style] | [style] | [style] | [style] | [style] | — | [style] | [style] | [placeholder] |
| Card | [style] | [style] | [style] | [style] | [style] | [skeleton] | [error card] | — | [empty card] |

### Data Display States

Every view that fetches and displays data should define these states:

1. **Loading** — skeleton screen or spinner while data loads
2. **Loaded** — normal display of content
3. **Empty** — no data exists or all data filtered out
4. **Error** — data fetch failed with recovery action
5. **Partial** — some data loaded, some failed (degrade gracefully)
6. **Stale** — data is cached but may be outdated (show timestamp, offer refresh)

---

## Gamification Patterns

### Progress Indicators

Use to show advancement toward a meaningful goal.

**When to use:** Onboarding completion, profile setup, multi-step workflows, learning paths.

**Behavior:**
- Show current step and total steps (e.g., "Step 3 of 5")
- Visual progress bar fills proportionally
- Completed steps are visually marked (checkmark)
- Current step is highlighted; future steps are dimmed
- Percentage display is optional (use for long processes; avoid for short ones)

**Design rules:**
- Progress must be genuine — do not use fake progress that inflates perceived completion
- Allow skipping non-essential steps without breaking the progress indicator
- Provide a way to return to completed steps for editing
- On completion, provide a success moment (confirmation, celebration)

```
┌─── Profile Setup ──────────────────────────┐
│                                            │
│  [✓ Account] → [✓ Profile] → [● Prefs] → [○ Done]  │
│  ═══════════════════════════●─────────     │
│  60% complete                              │
│                                            │
└────────────────────────────────────────────┘
```

### Streak Mechanics

Use to encourage consistent engagement with a valuable activity.

**When to use:** Learning platforms, health apps, productivity tools where regular use creates genuine value.

**Design rules:**
- Streaks should encourage, not punish — missing a day should not feel catastrophic
- Provide "freeze" or "grace period" mechanics to reduce anxiety
- Show streak length but do not over-emphasize it
- Tie streaks to value-creating activities, not mere app opens
- Allow users to disable streak tracking if they prefer

**Ethical boundary:** If breaking a streak causes user distress disproportionate to the activity's value, the mechanic is manipulative.

### Achievement Systems

Use to reward mastery, exploration, and milestones.

**When to use:** Complex products where users discover features over time, learning platforms, community engagement.

**Design rules:**
- Achievements should celebrate genuine accomplishments
- Requirements should be transparent (no hidden criteria unless it is a deliberate "easter egg")
- Avoid inflation — too many achievements dilute their meaning
- Categorize: skill-based, exploration-based, milestone-based
- Make achievements optional — they should not be required for core functionality

### Social Proof Elements

Use to provide context about community behavior.

**When to use:** Product adoption decisions, feature discovery, content quality signals.

**Patterns:**
| Pattern | Example | Ethical Requirement |
|---------|---------|-------------------|
| Usage counts | "Used by 1,200 teams" | Must be accurate and current |
| Activity indicators | "12 comments this week" | Must reflect real activity |
| Ratings/reviews | "4.5 stars from 89 reviews" | Must not filter negative reviews |
| "Others also" | "Teams like yours also use..." | Must be based on real data, not manufactured |

**Anti-patterns to avoid:**
- Fake urgency: "Only 2 left!" when inventory is unlimited
- False scarcity: countdown timers that reset
- Manufactured social pressure: "3 people are viewing this right now"

---

## Customer Experience (CX) Mapping Patterns

### Cross-Feature Transitions

Define how users move between features to ensure experience continuity:

| Transition | Pattern | Context Preservation |
|------------|---------|---------------------|
| Feature A to Feature B | Deep link with context params | Pass relevant state (selected item, filter, search query) |
| Return from sub-task | Back navigation or modal close | Restore scroll position, selection state, unsaved data |
| Cross-device handoff | Session persistence or explicit "Send to device" | Sync in-progress work; show "Continue where you left off" |
| Error recovery across features | Consistent error handling + contextual retry | Do not lose user's work in Feature A because Feature B failed |

### Micro-Interactions for Delight

Small interaction details that create positive emotional responses:

| Moment | Micro-Interaction | Purpose |
|--------|-------------------|---------|
| First successful action | Subtle celebration animation | Positive reinforcement |
| Long wait resolved | "Done!" with brief result summary | Closure and satisfaction |
| Error recovery success | "Back on track" confirmation | Rebuild confidence |
| Milestone reached | Contextual congratulation | Acknowledge investment |
| Repetitive task completed | Efficiency shortcut offered | Respect user's time |

### Onboarding Patterns

| Pattern | Best For | Structure |
|---------|----------|-----------|
| **Progressive onboarding** | Complex products | Reveal features as user needs them; no front-loaded tutorial |
| **Guided tour** | Simple products with non-obvious features | Step-by-step overlay highlighting key UI elements |
| **Checklist onboarding** | Products where setup order matters | Visible checklist with progress; user controls pace |
| **Empty state onboarding** | Content-creation tools | Each empty screen teaches how to fill it |
| **Contextual tips** | Power features | Tooltips appear when user approaches a feature for the first time |
