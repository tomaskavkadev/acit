---
name: de-verify
description: >
  Mandatory completion verification gate. MUST run BEFORE reporting any implementation
  as complete. Checks every planned task against actual deliverables on disk, runs
  browser verification with agent-browser for all user-facing output, and issues
  PASS/FAIL verdict with evidence. Called automatically by de-implement before
  completion output and by run before Stage 3 gate. Also triggers when user says
  "verify the implementation", "check if everything is done", "run the browser",
  "does it actually work", or "test it visually".
argument-hint: "<session-name or outcome-name>"
license: MIT
compatibility: Claude Code, Codex CLI, Antigravity CLI. Optional tools are used when installed.
metadata:
  acit-domain: de
  acit-tier: balanced
  acit-side-effects: none
effort: medium
---

# de-verify — Completion Verification Gate

## Overview

Proves implementation is actually done. Not "should be done" — actually done, with evidence.

Re-reads the plan from disk, checks every task against reality, and runs browser verification for user-facing output. **Calling this skill IS how completion is proven** — no skill may claim "COMPLETE" without a de-verify PASS.

```
/acit:de-verify <name>
```

Where `<name>` matches a requirement session slug, outcome slug, or topic keyword.

## When NOT to Use

- **Mid-implementation progress check** → read task list directly
- **Deep QA with test scenarios** → use `/acit:qa-test` (de-verify is a gate, not a test suite)
- **Code quality review** → use `/acit:de-review` (de-verify checks "does it exist and work", not "is the code good")

## Workflow

| Step | Action | Details |
|------|--------|---------|
| 1 | **Load Plan** | Read tasks.md / 20-task-plan.md / orchestrator-state.md FROM DISK |
| 2 | **Inventory** | For each task, verify the actual deliverable exists and works |
| 3 | **Gap Report** | List tasks not done, deliverables missing, work incomplete |
| 4 | **Browser Verify** | For user-facing output: agent-browser, every page, screenshot, test |
| 5 | **Verdict** | Issue PASS or FAIL with specific evidence |

## Step 1: Load Plan from Disk

Read plan files FROM DISK — not from conversation context. Context may be stale, compressed, or incomplete. This is the whole point: re-ground in reality.

**Session-based work** (invoked from de-implement):
- `.acit/requirements/<session>/20-task-plan.md`
- `.acit/requirements/<session>/STATE.md`
- `.acit/requirements/<session>/metadata.json`

**Outcome-based work** (invoked from run):
- `.acit/outcomes/<slug>/tasks.md`
- `.acit/outcomes/<slug>/orchestrator-state.md`

Extract the complete list of planned tasks with their expected deliverables.

## Step 2: Inventory Check

For EVERY task in the plan:

| Task produces | Verification method |
|---------------|-------------------|
| Source code file | `ls` — file must exist at expected path |
| Component/function | `grep` for the export or definition |
| Config file | Run the build/start command — must succeed |
| API endpoint | Start server, `curl` the endpoint — correct response |
| Test file | Run the test — must pass |
| Content/copy | Read the file — no placeholders, no TODO, no Lorem ipsum |
| Asset (image, font, icon) | `ls` — file must exist at the referenced path |
| Git commit | `git log` — commit must exist |

Mark each task: VERIFIED, MISSING, or PARTIAL (with specific details).

## Step 3: Gap Report

If ANY task is MISSING or PARTIAL:

```
GAPS FOUND — Implementation is NOT complete

MISSING:
- T4: Login form component — src/components/LoginForm.tsx does not exist
- T7: API tests — no test file found for auth endpoints

PARTIAL:
- T5: Navigation — component exists but mobile menu not implemented
- T9: Content — about page contains placeholder "TODO: company description"

Remaining work: 4 tasks need attention before completion can be claimed.
```

If critical deliverables are missing, do NOT proceed to browser verification. The calling skill must fix gaps first and re-invoke de-verify.

## Step 4: Browser Verification

### Skip Conditions (ALL three must be true to skip)

- Project has zero user-facing output (pure backend, library, or CLI)
- No HTML, CSS, JSX, TSX, Vue, Svelte, or Astro files were created or modified
- No dev server or build command exists in the project

**If ANY user-facing output exists, this step is MANDATORY. No exceptions.**

### 4a. Start Dev Server

Find and run the project's dev server command (check `package.json` scripts, `Makefile`, framework-specific commands). If the dev server fails to start, this is a BLOCKING defect — fix before continuing.

### 4b. Navigate Every Page

Use `agent-browser` to visit EVERY page/route in the application. Start from the homepage, follow every navigation link, and check every route defined in the router.

For each page:

```bash
# Navigate to the page
agent-browser open <url>

# Get page structure, look for errors or empty content
agent-browser snapshot

# Screenshot at desktop viewport (1440px)
agent-browser screenshot --full <page>-desktop.png

# Switch to mobile and screenshot
agent-browser set viewport 375 812
agent-browser screenshot --full <page>-mobile.png

# Check for console errors
agent-browser console
```

### 4c. Asset Verification

For every page, verify:
- **Fonts load** — no fallback system fonts where custom fonts expected
- **Images render** — no broken image icons, no 404s
- **Icons display** — no missing icon placeholders
- **Colors match** — spot-check primary brand colors against design tokens
- **CSS loads** — no unstyled content flashes, no raw HTML layout

### 4d. Functional Spot-Check

Test the primary user journey end-to-end in the browser:
- Can you navigate from homepage to every section?
- Do forms accept input?
- Do interactive elements respond (buttons, dropdowns, modals)?
- Does mobile navigation work (hamburger menu, responsive layout)?

This is a sanity check, not a full QA pass. Full QA is `/acit:qa-test`.

### 4e. Collect Evidence

All screenshots are evidence. The verdict MUST reference specific screenshots for each page verified. Save to `.acit/screenshots/` or outcome directory.

## Step 5: Verdict

### PASS

```
VERIFICATION PASSED

Plan: 12 tasks planned
Verified: 12/12 tasks confirmed with evidence
Browser: All [N] pages rendered correctly on desktop and mobile

Evidence:
- All source files confirmed present
- Dev server starts without errors
- Desktop screenshots: [list pages]
- Mobile screenshots: [list pages]
- Console: 0 errors
- Assets: all fonts, images, icons load correctly
- Primary journey tested: [describe journey]

Blind spots:
- Cross-browser (only tested Chrome)
- [any other limitations]
```

### FAIL

```
VERIFICATION FAILED

Plan: 12 tasks planned
Verified: 9/12 tasks confirmed
Failed: 3 tasks with issues

Failures:
1. [task] — [specific issue with evidence]
2. [task] — [specific issue with evidence]
3. [task] — [specific issue with evidence]

Browser Issues:
- [page]: [issue]
- [page]: [issue]

ACTION REQUIRED: Fix [N] issues and re-run /acit:de-verify
```

## Constraints

1. **NEVER issue PASS without checking every task in the plan.** "Most tasks are done" is FAIL, not PASS.
2. **NEVER issue PASS for user-facing projects without browser screenshots.** "Build passes" proves syntax, not visual output.
3. **NEVER skip browser verification because context is running low.** Verification gets PRIORITY when context is tight. Compress the summary, not the proof.
4. **Evidence over claims.** Every VERIFIED task cites evidence (file path, command output, screenshot). No "should work" or "looks correct."
5. **Re-read the plan from disk.** Do not rely on what you "remember" from earlier in the conversation. Disk is truth.

## Rationalization Resistance

### Iron Laws

1. **NEVER issue PASS without verifying every planned task.** Partial verification = FAIL.
2. **NEVER skip browser verification for user-facing output.** "Build compiles" is not "output renders correctly."
3. **NEVER let the calling skill bypass de-verify.** If de-implement or run tries to skip de-verify, the completion claim is invalid.

### Rationalization Table

| Excuse | Reality |
|---|---|
| "I verified each task during implementation" | Per-task verification during build =/= whole-system verification against the plan. Tasks interact. Verify the whole. |
| "The build passes, so the UI is fine" | Build success = valid syntax. It says nothing about visual output, missing assets, wrong colors, or broken interactions. |
| "Browser verification would take too long" | 5 minutes of screenshots prevents hours of rework. Non-negotiable for user-facing output. |
| "I can see from the code that it works" | Reading code is not running code. Open the browser. |
| "It's just a small change" | Small changes break layouts, hide elements, introduce regressions. Verify. |
| "Context is running low, skip verification" | Verification gets PRIORITY. Skip the recap, not the proof. |
| "I'll let qa-test handle it" | qa-test is deep QA. de-verify is the completion gate. Both serve different purposes. de-verify comes first. |

### Red Flags

- "If you're about to write IMPLEMENTATION COMPLETE without running de-verify, STOP." Run de-verify first.
- "If you're about to skip browser verification for a web project, STOP." Open agent-browser.
- "If you're about to issue PASS without evidence for every task, STOP." Check each task.

## Integration

| Direction | Skills |
|-----------|--------|
| **Called By** | `de-implement` (mandatory before completion output), `run` (mandatory before Stage 3 gate), user (manual verification) |
| **Calls** | `agent-browser` (browser verification) |
| **Consumes** | `tasks.md`, `20-task-plan.md`, `orchestrator-state.md`, `STATE.md`, `metadata.json` |
| **Produces** | Verification verdict (PASS/FAIL) with evidence, screenshots |

## Error Recovery

| Situation | Detection | Response |
|-----------|-----------|----------|
| Dev server won't start | Start command fails | BLOCKING — fix build before verifying. Report as FAIL. |
| agent-browser not available | Command not found | Degrade: start server + curl key routes + check build output. Note reduced verification in verdict blind spots. NEVER claim full PASS without browser evidence. |
| Plan files missing | No tasks.md or 20-task-plan.md found | Cannot verify — ask user which plan to check against |
| Too many pages (>20) | Large application | Screenshot primary journey + sample secondary pages. Note coverage gap in blind spots. |
| Feature requires auth | Login needed to test | Use agent-browser authentication flow, save state, then verify authenticated pages |
