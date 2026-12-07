# Browser-Based Testing with agent-browser

When the feature under test has a web UI (detected by presence of HTML/JSX/TSX/Vue/Svelte files in the changeset or UX spec referencing screens/pages), use the `agent-browser` CLI for all browser-based testing rather than Playwright, Puppeteer, Cypress, or Selenium, so screenshots and snapshots are captured the same way in every run.

## Navigation and Interaction

```bash
# Open a page
agent-browser open http://localhost:3000/login

# Take snapshot with interactive element references
agent-browser snapshot -i

# Interact by element reference
agent-browser click @e1
agent-browser fill @e2 "user@example.com"
agent-browser fill @e3 "password123"
agent-browser click @e4

# Check for errors after interaction
agent-browser errors
agent-browser console
```

## Device Emulation and Responsive Testing

```bash
# Set device for mobile testing
agent-browser set device "iPhone 14"
agent-browser open http://localhost:3000/dashboard
agent-browser snapshot -i

# Reset to desktop
agent-browser set device "Desktop"
```

## Visual Regression

```bash
# Full-page screenshot for visual comparison
agent-browser screenshot --full
```

## Network and API Verification

```bash
# Monitor API calls made by the UI
agent-browser network requests --filter api

# Verify specific API responses
agent-browser network requests --filter /api/users
```

## Trace Recording

```bash
# Record a session for replay analysis
agent-browser trace start
# ... perform interactions ...
agent-browser trace stop
```

## Standard Workflow

1. **Start the local dev server** — Run the project's dev command (e.g., `npm run dev`) in the background
2. **Navigate to the feature** — `agent-browser open http://localhost:<port>/<route>`
3. **Execute user flows** — Follow the key user flows from the UX spec:
   - Fill forms, click buttons, navigate between pages using `agent-browser` commands
   - Take snapshots (`agent-browser snapshot -i`) to verify element presence and state
   - Check for console errors (`agent-browser errors`) after each major interaction
4. **Verify states** — Test each specified UI state:
   - Loading states: trigger async operations, snapshot during load
   - Error states: submit invalid data, verify error messages appear
   - Empty states: test with no data, verify empty state renders
   - Success states: complete a flow, verify success feedback
5. **Mobile testing** — Use `agent-browser set device` to test key flows on mobile viewports
6. **Visual regression** — Capture `agent-browser screenshot --full` for baseline comparisons
7. **Accessibility spot-check** — Use snapshot output to verify:
   - Interactive elements have visible labels
   - Forms have associated labels for inputs
   - Focus order follows logical sequence (tab through the form)
8. **Evidence capture** — Record findings with `agent-browser snapshot` output as evidence

## Skip Conditions

Skip browser testing if:
- No web UI exists (pure backend/CLI feature)
- Dev server cannot be started (missing config, build errors)
- The AC explicitly requests "skip browser tests"

## Cleanup

Always `agent-browser close` after testing, and stop the dev server.
