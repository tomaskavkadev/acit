# Accessibility Guidelines Reference

WCAG 2.1 key criteria for UX design evaluation, organized by the four principles: Perceivable, Operable, Understandable, Robust.

## Conformance Levels

| Level | Meaning | When to Target |
|-------|---------|----------------|
| **A** | Minimum accessibility — removes the most critical barriers | Legal baseline in most jurisdictions |
| **AA** | Standard accessibility — addresses the most common barriers | Default target for most projects |
| **AAA** | Enhanced accessibility — highest level of accommodation | Required for government, healthcare, or when AC specifies |

AA is the default unless the AC specifies otherwise in Phase 2 criteria.

---

## Perceivable

Users must be able to perceive the information presented.

### 1.1.1 Non-text Content (A)

All non-text content has a text alternative that serves the equivalent purpose.

**Design implications:**
- Every image requires alt text describing its purpose
- Decorative images use empty alt (`alt=""`) to be skipped by screen readers
- Charts and graphs need text summaries of the data they convey
- Icons used as buttons need accessible labels
- CAPTCHAs must provide an alternative (audio, logic-based)

**Checklist:**
- [ ] All informative images have descriptive alt text
- [ ] Decorative images are marked as decorative
- [ ] Icon buttons have accessible labels
- [ ] Complex visuals (charts, diagrams) have text alternatives

### 1.3.1 Info and Relationships (A)

Information, structure, and relationships conveyed through presentation are programmatically determinable.

**Design implications:**
- Headings follow a logical hierarchy (H1 > H2 > H3, no skipped levels)
- Tables use proper header cells
- Form fields are associated with their labels
- Lists use semantic list markup
- Related content is grouped with appropriate landmarks

**Checklist:**
- [ ] Heading hierarchy is logical and sequential
- [ ] Data tables have header rows/columns defined
- [ ] Form fields have associated labels (not just placeholder text)
- [ ] Content sections use appropriate ARIA landmarks

### 1.3.4 Orientation (AA)

Content does not restrict its view and operation to a single display orientation unless a specific orientation is essential.

**Checklist:**
- [ ] All screens function in both portrait and landscape

### 1.4.1 Use of Color (A)

Color is not used as the only visual means of conveying information.

**Design implications:**
- Error states use icons or text in addition to red color
- Required fields use markers beyond color (asterisk, text)
- Status indicators use shapes or labels alongside colors
- Links are distinguishable from body text without relying solely on color

**Checklist:**
- [ ] Error states use icon + color, not color alone
- [ ] Required fields have non-color indicators
- [ ] Status badges include text labels, not just colored dots
- [ ] Links have underlines or non-color differentiation

### 1.4.3 Contrast (Minimum) (AA)

Text and images of text have a contrast ratio of at least 4.5:1 (3:1 for large text).

**Thresholds:**

| Text Type | Minimum Ratio |
|-----------|--------------|
| Normal text (< 18pt / < 14pt bold) | 4.5:1 |
| Large text (>= 18pt / >= 14pt bold) | 3:1 |
| UI components and graphical objects | 3:1 |

**Common failures:**
- Gray placeholder text on white background (often < 3:1)
- Light colored text on pastel backgrounds
- Disabled state text that is unreadable
- Text over images without sufficient overlay

**Checklist:**
- [ ] Body text meets 4.5:1 contrast ratio
- [ ] Large text and headings meet 3:1 contrast ratio
- [ ] Interactive UI components meet 3:1 against background
- [ ] Placeholder text is supplementary, not the sole label

### 1.4.4 Resize Text (AA)

Text can be resized up to 200% without loss of content or functionality.

**Checklist:**
- [ ] Layout does not break at 200% zoom
- [ ] Text does not overflow containers or get clipped
- [ ] No horizontal scrolling at 200% zoom on standard viewports

### 1.4.11 Non-text Contrast (AA)

UI components and graphical objects have at least 3:1 contrast against adjacent colors.

**Checklist:**
- [ ] Form input borders are visible against background (3:1)
- [ ] Button boundaries are distinguishable
- [ ] Icon contrast meets 3:1 when icons convey meaning
- [ ] Focus indicators are visible against background

### 1.4.13 Content on Hover or Focus (AA)

Additional content triggered by hover or focus is dismissible, hoverable, and persistent.

**Checklist:**
- [ ] Tooltips can be dismissed without moving focus (Escape key)
- [ ] User can hover over tooltip content without it disappearing
- [ ] Tooltip content persists until dismissed, focus moves, or trigger is removed

---

## Operable

Users must be able to operate the interface.

### 2.1.1 Keyboard (A)

All functionality is operable through a keyboard interface.

**Design implications:**
- Every interactive element must be reachable via Tab key
- Custom components (dropdowns, sliders, modals) need keyboard equivalents
- Drag-and-drop must have keyboard alternative
- Hover-only interactions need keyboard equivalents

**Checklist:**
- [ ] All interactive elements are reachable via Tab
- [ ] All actions can be triggered via Enter or Space
- [ ] Custom widgets have keyboard interaction defined
- [ ] Drag-and-drop has a keyboard-accessible alternative

### 2.1.2 No Keyboard Trap (A)

Users can navigate away from any component using only the keyboard.

**Checklist:**
- [ ] Focus can leave every modal (Escape key closes it)
- [ ] Focus can leave every dropdown/menu
- [ ] No component traps keyboard focus indefinitely
- [ ] Tab cycles through elements and eventually exits the component

### 2.4.1 Bypass Blocks (A)

A mechanism is available to bypass blocks of content that are repeated on multiple pages.

**Checklist:**
- [ ] Skip navigation link is present ("Skip to main content")
- [ ] Skip link becomes visible on focus
- [ ] Main content area has an ID target for the skip link
- [ ] ARIA landmarks define regions (header, nav, main, footer)

### 2.4.3 Focus Order (A)

Focusable components receive focus in an order that preserves meaning and operability.

**Design implications:**
- Tab order follows visual reading order (left-to-right, top-to-bottom for LTR)
- Modals trap focus within themselves when open
- Dynamic content inserted into the page receives focus appropriately
- Focus returns to the trigger element when a modal/dialog closes

**Checklist:**
- [ ] Tab order matches visual layout order
- [ ] Modal focus is trapped within the modal
- [ ] Focus returns to trigger after modal closes
- [ ] Dynamically added content receives appropriate focus

### 2.4.6 Headings and Labels (AA)

Headings and labels describe topic or purpose.

**Checklist:**
- [ ] Every page section has a descriptive heading
- [ ] Form fields have labels that describe what to enter
- [ ] Headings are unique enough to distinguish sections
- [ ] Button labels describe the action (not just "Click here" or "Submit")

### 2.4.7 Focus Visible (AA)

Keyboard focus indicator is visible on all interactive elements.

**Checklist:**
- [ ] Focus ring is visible on all interactive elements
- [ ] Focus style has sufficient contrast (3:1 against background)
- [ ] Custom focus styles are not removed without replacement
- [ ] Focus is visible on both light and dark backgrounds

### 2.5.5 Target Size (AAA) / 2.5.8 Target Size Minimum (AA, WCAG 2.2)

Touch targets are at least 44x44 CSS pixels (AAA) or 24x24 with adequate spacing (AA).

**Checklist:**
- [ ] Touch targets are at least 44x44px on mobile
- [ ] Inline links have adequate tap area (padding or line height)
- [ ] Close buttons and icon buttons meet minimum size
- [ ] Spacing between targets prevents accidental activation

---

## Understandable

Users must be able to understand the information and the operation of the interface.

### 3.1.1 Language of Page (A)

The default human language of each page is programmatically determinable.

**Checklist:**
- [ ] Every page specifies its language (lang attribute)
- [ ] Content in other languages is marked (lang attribute on element)

### 3.2.1 On Focus (A)

Receiving focus does not initiate a change of context.

**Checklist:**
- [ ] Tabbing to an element does not trigger navigation or submission
- [ ] Focus does not cause content to change unexpectedly

### 3.2.2 On Input (A)

Changing a form setting does not automatically cause a change of context unless the user has been advised beforehand.

**Checklist:**
- [ ] Selecting a dropdown value does not auto-navigate
- [ ] Checkbox changes do not trigger page reload
- [ ] If auto-submit is used, the behavior is described beforehand

### 3.3.1 Error Identification (A)

If an input error is detected, the item in error is identified and the error is described in text.

**Checklist:**
- [ ] Error messages identify which field has the error
- [ ] Error is described in text (not just color or icon)
- [ ] Error message is adjacent to the field
- [ ] Error is announced to screen readers (aria-live or role="alert")

### 3.3.2 Labels or Instructions (A)

Labels or instructions are provided when content requires user input.

**Checklist:**
- [ ] Every form field has a visible label
- [ ] Placeholder text is not the only label
- [ ] Required fields are identified before the form
- [ ] Input format instructions are provided (e.g., "MM/DD/YYYY")

### 3.3.3 Error Suggestion (AA)

If an input error is detected and suggestions are known, they are provided to the user.

**Checklist:**
- [ ] Error messages suggest how to fix the problem
- [ ] Format errors show the expected format
- [ ] Validation errors explain what values are acceptable

### 3.3.4 Error Prevention (Legal, Financial, Data) (AA)

For pages that cause legal, financial, or data commitments: submissions are reversible, checked, or confirmed.

**Checklist:**
- [ ] Confirmation step before final submission
- [ ] Review screen shows data before submission
- [ ] Submitted data can be edited/corrected within a time window

---

## Robust

Content must be compatible with current and future user agents, including assistive technologies.

### 4.1.2 Name, Role, Value (A)

For all UI components, the name and role are programmatically determinable; states, properties, and values can be set by the user.

**Design implications:**
- Custom components need ARIA roles (e.g., `role="tablist"`, `role="dialog"`)
- Dynamic state changes need ARIA attributes (`aria-expanded`, `aria-selected`, `aria-checked`)
- Interactive elements have accessible names

**Checklist:**
- [ ] Custom components have appropriate ARIA roles
- [ ] State changes update ARIA attributes
- [ ] All interactive elements have accessible names
- [ ] Live regions announce dynamic content updates

### 4.1.3 Status Messages (AA)

Status messages are programmatically determinable through role or properties so they can be presented to the user without receiving focus.

**Checklist:**
- [ ] Success/error notifications use `aria-live` regions
- [ ] Form validation results are announced
- [ ] Loading status changes are communicated
- [ ] Search result counts are announced to screen readers

---

## ARIA Landmarks Quick Reference

| Landmark | HTML5 Equivalent | Purpose |
|----------|-------------------|---------|
| `banner` | `<header>` | Site header with logo and global navigation |
| `navigation` | `<nav>` | Navigation links |
| `main` | `<main>` | Primary content area |
| `complementary` | `<aside>` | Supporting content (sidebar) |
| `contentinfo` | `<footer>` | Site footer with copyright and links |
| `search` | — | Search functionality |
| `form` | `<form>` | Form region (when labeled) |
| `region` | `<section>` | Named section of content |

---

## Focus Management Patterns

### Modal Dialog
1. When modal opens: move focus to the first focusable element inside the modal
2. While open: trap focus within the modal (Tab cycles through modal elements only)
3. When modal closes: return focus to the element that triggered it
4. Escape key closes the modal

### Dynamic Content
1. When new content is inserted: move focus to the new content if it is the result of a user action
2. For asynchronous updates (notifications): use `aria-live` region, do not move focus
3. For inline error messages: associate with the field via `aria-describedby`

### Page Navigation
1. After page load: focus on the main heading or skip link
2. After in-page navigation (anchor link): focus on the target section heading
3. After form submission: focus on success message or first error

---

## Evaluation Checklist Summary

Use this condensed checklist during heuristic review:

**Perceivable:**
- [ ] Alt text on all informative images
- [ ] Color not used as sole indicator
- [ ] Contrast ratios met (4.5:1 text, 3:1 large text/UI)
- [ ] Text resizable to 200% without breakage
- [ ] Orientation not restricted

**Operable:**
- [ ] All functions accessible via keyboard
- [ ] No keyboard traps
- [ ] Skip navigation present
- [ ] Focus order logical
- [ ] Focus indicator visible
- [ ] Touch targets adequate (44x44px)

**Understandable:**
- [ ] Page language declared
- [ ] No context changes on focus/input
- [ ] Error messages are specific and actionable
- [ ] All fields have visible labels
- [ ] Confirmation before irreversible actions

**Robust:**
- [ ] Custom components have ARIA roles
- [ ] State changes update ARIA attributes
- [ ] Status messages use live regions

---

## Cognitive Accessibility

Beyond WCAG technical criteria, consider cognitive accessibility for users with cognitive disabilities, attention disorders, or situational impairments:

### Design Principles for Cognitive Accessibility

| Principle | Implementation | Evaluation |
|-----------|---------------|------------|
| **Predictability** | Consistent layout, navigation, and interaction patterns across pages | Does changing pages cause disorientation? |
| **Simplicity** | Plain language, short sentences, clear headings | Can a user with low reading proficiency complete the task? |
| **Focus support** | Minimal visual noise, clear hierarchy, one primary action per screen | Are there competing attention demands? |
| **Error tolerance** | Undo, confirmation, autosave, forgiving input formats | Can users recover from mistakes without data loss? |
| **Memory support** | Visible instructions, persistent context, no cross-page recall requirements | Does the user need to remember information from a different screen? |

### Readability Guidelines

| Metric | Target | How to Check |
|--------|--------|-------------|
| Reading level | 8th grade (Flesch-Kincaid) | Run interface copy through readability checker |
| Sentence length | Max 25 words average | Spot-check labels, error messages, help text |
| Paragraph length | Max 3-4 sentences | Review long-form content areas |
| Jargon | Zero undefined terms | Check every label against user vocabulary |

---

## Automated Accessibility Verification

<tool_guidance>

When a working prototype or deployed interface is available, use agent-browser for automated accessibility checks:

- **Semantic structure:** `agent-browser snapshot` to verify heading hierarchy, ARIA landmarks, and form label associations
- **Responsive accessibility:** `agent-browser set device <device>` then `agent-browser snapshot` to check touch target sizes and layout integrity at each breakpoint
- **Focus order:** Navigate using keyboard simulation to verify tab order matches visual order
- **Visual documentation:** `agent-browser screenshot` to capture evidence of accessibility issues (contrast, spacing, focus indicators)

Automated checks supplement manual review. They catch structural issues (missing alt text, missing labels) but cannot evaluate subjective criteria (quality of alt text, clarity of error messages).

</tool_guidance>
