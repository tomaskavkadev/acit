# Accessibility Testing Checklist

WCAG 2.1 AA compliance testing guide. Covers automated scanning, manual testing procedures, browser-based verification with `agent-browser`, and common violation patterns.

---

## Automated Testing Tools

### Recommended Tools

| Tool | Type | What It Catches | Limitations |
|------|------|----------------|-------------|
| **axe-core** | Library/CLI | ~57% of WCAG issues; structure, ARIA, contrast | Cannot test keyboard nav, reading order, or cognitive load |
| **pa11y** | CLI | Similar to axe; configurable runners (axe, htmlcs) | Same limitations as axe |
| **Lighthouse** | Browser/CLI | Accessibility score + specific violations | Subset of axe checks; broad scoring can mask specific issues |
| **eslint-plugin-jsx-a11y** | Linter | Catches a11y issues in JSX at build time | React-specific; static analysis only |

### Running Automated Scans

```bash
# axe-core via CLI
npx axe <url> --rules wcag2a,wcag2aa

# pa11y
npx pa11y <url> --standard WCAG2AA

# Lighthouse
npx lighthouse <url> --only-categories=accessibility --output=json
```

### Interpreting Results

- **Critical:** Prevents access entirely (missing alt text on functional images, no keyboard access to controls)
- **Serious:** Major barriers (low contrast on body text, missing form labels)
- **Moderate:** Significant but not blocking (missing landmarks, incorrect heading order)
- **Minor:** Best practice violations (redundant ARIA roles on native elements)

Automated tools catch roughly 30-50% of WCAG violations. The rest require manual testing.

---

<test_category name="perceivable">

## WCAG 2.1 AA Checklist — Perceivable (Principle 1)

#### 1.1.1 Non-text Content

| Check | How to Test | Pass | Fail |
|-------|------------|------|------|
| Images have alt text | Inspect `<img>` elements | Meaningful alt text describes purpose | Missing alt, alt="" on informative images |
| Decorative images are hidden | Check decorative `<img>` | `alt=""` or `role="presentation"` | Decorative image has descriptive alt |
| Icons convey meaning | Check icon-only buttons/links | ARIA label or visually hidden text | No accessible name |
| Charts/graphs | Check complex images | Text alternative or long description | Data only available as image |
| CAPTCHAs | Check CAPTCHA implementations | Alternative method available | Only visual CAPTCHA |

#### 1.3.1 Info and Relationships

| Check | How to Test | Pass | Fail |
|-------|------------|------|------|
| Headings use heading elements | Inspect heading hierarchy | `<h1>`-`<h6>` in logical order | Styled text used instead of heading elements |
| Lists use list elements | Inspect grouped items | `<ul>`, `<ol>`, `<dl>` | Styled divs/spans mimicking lists |
| Tables have headers | Inspect data tables | `<th>` with `scope` attributes | Data in tables without headers |
| Form inputs have labels | Inspect form controls | `<label for="">` or `aria-labelledby` | Placeholder-only labels |
| Landmarks used | Inspect page structure | `<main>`, `<nav>`, `<header>`, `<footer>` | No landmarks; entire page in single `<div>` |

#### 1.3.2 Meaningful Sequence

| Check | How to Test | Pass | Fail |
|-------|------------|------|------|
| Reading order matches visual order | Disable CSS, read content | Content order makes sense | Content is out of logical order |
| Tab order matches visual order | Tab through page | Focus follows visual layout | Focus jumps around unexpectedly |

#### 1.4.1 Use of Color

| Check | How to Test | Pass | Fail |
|-------|------------|------|------|
| Color is not the only indicator | Review status indicators, errors | Text/icon/pattern supplements color | Red = error with no other cue |
| Links distinguished from text | Check link styling | Underline or non-color indicator | Links only differ by color |

#### 1.4.3 Contrast (Minimum)

| Check | Threshold | How to Test |
|-------|-----------|------------|
| Normal text (< 18pt) | >= 4.5:1 | Browser devtools, axe, Colour Contrast Analyser |
| Large text (>= 18pt or 14pt bold) | >= 3:1 | Same tools |
| UI components and graphics | >= 3:1 | Check borders, icons, focus indicators |

#### 1.4.4 Resize Text

| Check | How to Test | Pass | Fail |
|-------|------------|------|------|
| Text resizes to 200% | Browser zoom to 200% | Content readable, no overlap | Text clipped, overlapping, or hidden |

#### 1.4.11 Non-text Contrast

| Check | How to Test | Pass | Fail |
|-------|------------|------|------|
| Form control borders | Check input boundaries | >= 3:1 against background | Low contrast borders on inputs |
| Custom focus indicators | Tab to elements | >= 3:1 focus indicator | Faint or invisible focus ring |
| Icons and graphics | Check meaningful icons | >= 3:1 against background | Low contrast icons |

#### 1.4.13 Content on Hover or Focus

| Check | How to Test | Pass | Fail |
|-------|------------|------|------|
| Tooltips dismissible | Hover, press Escape | Tooltip dismissed | No way to dismiss without moving pointer |
| Tooltip hoverable | Move pointer to tooltip | Content stays visible | Tooltip disappears when pointer moves to it |
| Tooltip persistent | Keep trigger focused | Content stays until dismissed | Timeout removes content |

</test_category>

<test_category name="operable">

## WCAG 2.1 AA Checklist — Operable (Principle 2)

#### 2.1.1 Keyboard

| Check | How to Test | Pass | Fail |
|-------|------------|------|------|
| All interactive elements reachable | Tab through entire page | Every button, link, input, control reachable | Custom widgets not keyboard accessible |
| All actions possible via keyboard | Use Enter, Space, arrows | All functionality available | Click-only interactions |
| No keyboard traps | Tab into and out of every component | Can always Tab away | Focus stuck in modal, dropdown, or widget |

#### 2.4.1 Bypass Blocks

| Check | How to Test | Pass | Fail |
|-------|------------|------|------|
| Skip navigation link | Tab on page load | "Skip to main content" link appears | No skip link |
| Skip link works | Activate skip link | Focus moves to main content | Focus does not move or link is broken |

#### 2.4.3 Focus Order

| Check | How to Test | Pass | Fail |
|-------|------------|------|------|
| Focus order is logical | Tab through page | Follows visual reading order | Jumps between unrelated areas |
| Modal focus management | Open modal, Tab | Focus contained in modal | Focus escapes behind modal |
| Dynamic content | Trigger content update | Focus moves to new content or is managed | Focus lost or stays on removed element |

#### 2.4.7 Focus Visible

| Check | How to Test | Pass | Fail |
|-------|------------|------|------|
| Focus indicator visible | Tab through elements | Clear visual focus ring on every element | Focus ring removed (`outline: none`) with no replacement |
| Focus indicator sufficient | Measure contrast | >= 3:1 contrast, >= 2px width | Thin, low-contrast focus ring |

</test_category>

<test_category name="understandable">

## WCAG 2.1 AA Checklist — Understandable (Principle 3)

#### 3.1.1 Language of Page

| Check | How to Test | Pass | Fail |
|-------|------------|------|------|
| `lang` attribute present | Inspect `<html>` | `<html lang="en">` or appropriate code | Missing `lang` attribute |

#### 3.3.1 Error Identification

| Check | How to Test | Pass | Fail |
|-------|------------|------|------|
| Errors described in text | Submit invalid form | Error message explains the problem | Red border only, no text explanation |
| Errors associated with fields | Inspect error elements | `aria-describedby` links error to field | Error text not programmatically linked |

#### 3.3.2 Labels or Instructions

| Check | How to Test | Pass | Fail |
|-------|------------|------|------|
| Required fields indicated | Inspect required fields | `required` attribute or "(required)" text | Required not indicated before submission |
| Input format documented | Check format-sensitive fields | Format hint visible (e.g., "MM/DD/YYYY") | Format expected but not communicated |

</test_category>

<test_category name="robust">

## WCAG 2.1 AA Checklist — Robust (Principle 4)

#### 4.1.2 Name, Role, Value

| Check | How to Test | Pass | Fail |
|-------|------------|------|------|
| Custom controls have roles | Inspect custom widgets | Appropriate ARIA roles and states | Custom button is a `<div>` with no role |
| Dynamic state communicated | Toggle controls, check ARIA | `aria-expanded`, `aria-selected`, `aria-checked` updated | State changes not reflected in ARIA |

</test_category>

---

## Browser-Based Accessibility Testing with agent-browser

Use `agent-browser` for manual accessibility verification that automated tools cannot perform.

### Keyboard Navigation Test

```bash
# Open the page
agent-browser open http://localhost:3000/page

# Take snapshot to see all interactive elements
agent-browser snapshot -i

# Tab through elements and verify focus order
agent-browser keyboard Tab
agent-browser snapshot -i
# Repeat: check each focused element matches visual order

# Test Enter/Space on buttons
agent-browser keyboard Enter
agent-browser snapshot -i

# Test modal focus trapping
agent-browser click @e5  # Open a modal
agent-browser snapshot -i
agent-browser keyboard Tab
agent-browser keyboard Tab
# Verify focus stays within the modal

# Test skip link
agent-browser open http://localhost:3000/page
agent-browser keyboard Tab  # First tab should reveal skip link
agent-browser snapshot -i
```

### Mobile Accessibility Testing

```bash
# Test touch target sizes on mobile viewports
agent-browser set device "iPhone 14"
agent-browser open http://localhost:3000/page
agent-browser snapshot -i
# Verify interactive elements are at least 44x44px

# Test pinch-to-zoom is not disabled
# Check for <meta name="viewport" content="... maximum-scale=1 ...">
```

### Visual Verification

```bash
# Full-page screenshot for contrast review
agent-browser screenshot --full

# Snapshot to verify labels, headings, and landmarks are present
agent-browser snapshot -i
```

---

## Manual Testing Procedures

### Keyboard Navigation Test (Without agent-browser)

1. Start at the top of the page (refresh, press Tab)
2. Tab through every interactive element — note each one that receives focus
3. Verify: every button, link, form control, and custom widget is reachable
4. Use Enter/Space to activate controls — verify they work
5. Use arrow keys in composite widgets (menus, tabs, radio groups) — verify navigation
6. Open modals/dropdowns — verify focus is trapped inside until dismissed
7. Close modals — verify focus returns to the triggering element
8. Check for skip navigation link at the very first Tab stop

### Screen Reader Test

If a screen reader is available (VoiceOver on macOS, NVDA on Windows):

1. Navigate headings (rotor or heading shortcut) — verify heading hierarchy
2. Navigate landmarks — verify `<main>`, `<nav>`, `<header>`, `<footer>` are announced
3. Navigate forms — verify labels are announced for each input
4. Navigate images — verify alt text is announced
5. Interact with custom widgets — verify ARIA roles and states are announced
6. Check live regions — verify dynamic content updates are announced

### Color and Contrast Test

1. Use browser devtools accessibility pane or Colour Contrast Analyser
2. Check all text against its background
3. Check UI component borders (inputs, buttons) against their backgrounds
4. Check focus indicators against their backgrounds
5. View the page in grayscale — verify information is not lost

---

## Common ARIA Mistakes

| Mistake | Correct Usage |
|---------|--------------|
| `role="button"` on a `<button>` | Redundant — remove the role; native element has implicit role |
| `aria-label` on a non-interactive `<div>` | Only label interactive elements or landmarks |
| `aria-hidden="true"` on focusable element | Hidden elements must not be focusable |
| Missing `aria-expanded` on toggle buttons | Add `aria-expanded="true/false"` to buttons that show/hide content |
| `role="tab"` without `role="tablist"` parent | Tabs must be inside a tablist container |
| `aria-live="assertive"` overused | Use `polite` for most updates; `assertive` only for critical alerts |
