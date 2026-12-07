---
name: agent-browser
description: >
  Use when the user needs browser automation — web testing, form filling,
  screenshots, data extraction, or web page interaction. Also use when the user
  says "take a screenshot", "fill this form", "test the website", or "navigate
  to this page". Do NOT use for API testing or backend HTTP requests.
  Triggers on /acit:agent-browser.
allowed-tools: Bash(agent-browser:*)
license: MIT
compatibility: Claude Code, Codex CLI, Antigravity CLI. Optional tools are used when installed.
metadata:
  acit-domain: core
  acit-tier: balanced
  acit-side-effects: none
effort: medium
---

# Browser Automation with agent-browser


## Overview

Requires `agent-browser` binary in PATH. Chromium is downloaded automatically on first use.


## When NOT to Use

- **API testing** → use `curl` or HTTP tools directly
- **Backend requests** → use standard HTTP clients
- **SEO audit** → use `/acit:seo-audit`
- **Monitoring endpoints** → use `/acit:ops-monitor`

## Quick start

```bash
agent-browser open <url>        # Navigate to page
agent-browser snapshot -i       # Get interactive elements with refs
agent-browser click @e1         # Click element by ref
agent-browser fill @e2 "text"   # Fill input by ref
agent-browser close             # Close browser
```

## Core workflow

1. Navigate: `agent-browser open <url>`
2. Snapshot: `agent-browser snapshot -i` (returns elements with refs like `@e1`, `@e2`)
3. Interact using refs from the snapshot
4. Re-snapshot after navigation or significant DOM changes

> **Full command reference:** See [references/commands.md](references/commands.md) for all commands, options, and environment variables.

## Example: Form submission

```bash
agent-browser open https://example.com/form
agent-browser snapshot -i
# Output shows: textbox "Email" [ref=e1], textbox "Password" [ref=e2], button "Submit" [ref=e3]

agent-browser fill @e1 "user@example.com"
agent-browser fill @e2 "password123"
agent-browser click @e3
agent-browser wait --load networkidle
agent-browser snapshot -i  # Check result
```

## Example: Authentication with saved state

```bash
# Login once
agent-browser open https://app.example.com/login
agent-browser snapshot -i
agent-browser fill @e1 "username"
agent-browser fill @e2 "password"
agent-browser click @e3
agent-browser wait --url "**/dashboard"
agent-browser state save auth.json

# Later sessions: load saved state
agent-browser state load auth.json
agent-browser open https://app.example.com/dashboard
```

## Sessions (parallel browsers)

```bash
agent-browser --session test1 open site-a.com
agent-browser --session test2 open site-b.com
agent-browser session list
```

## JSON output (for parsing)

Add `--json` for machine-readable output:

```bash
agent-browser snapshot -i --json
agent-browser get text @e1 --json
```

## Debugging

```bash
agent-browser --headed open example.com   # Show browser window
agent-browser --cdp 9222 snapshot         # Connect via CDP port
agent-browser connect 9222                # Alternative: connect command
agent-browser console                     # View console messages
agent-browser console --clear             # Clear console
agent-browser errors                      # View page errors
agent-browser errors --clear              # Clear errors
agent-browser highlight @e1               # Highlight element
agent-browser trace start                 # Start recording trace
agent-browser trace stop trace.zip        # Stop and save trace
agent-browser record start ./debug.webm   # Record video from current page
agent-browser record stop                 # Save recording
```

## Deep-dive documentation

For detailed patterns and best practices, see:

| Reference | Description |
|-----------|-------------|
| [references/commands.md](references/commands.md) | Full command reference, global options, environment variables |
| [references/snapshot-refs.md](references/snapshot-refs.md) | Ref lifecycle, invalidation rules, troubleshooting |
| [references/session-management.md](references/session-management.md) | Parallel sessions, state persistence, concurrent scraping |
| [references/authentication.md](references/authentication.md) | Login flows, OAuth, 2FA handling, state reuse |
| [references/video-recording.md](references/video-recording.md) | Recording workflows for debugging and documentation |
| [references/proxy-support.md](references/proxy-support.md) | Proxy configuration, geo-testing, rotating proxies |

## Ready-to-use templates

Executable workflow scripts for common patterns:

| Template | Description |
|----------|-------------|
| [templates/form-automation.sh](templates/form-automation.sh) | Form filling with validation |
| [templates/authenticated-session.sh](templates/authenticated-session.sh) | Login once, reuse state |
| [templates/capture-workflow.sh](templates/capture-workflow.sh) | Content extraction with screenshots |

Usage:
```bash
./templates/form-automation.sh https://example.com/form
./templates/authenticated-session.sh https://app.example.com/login
./templates/capture-workflow.sh https://example.com ./output
```

## Rationalization Resistance

### Core rules

1. **NEVER use for tasks that don't require a real browser.** API calls don't need browser automation.
2. **NEVER leave browser sessions running after task completion.** Clean up resources.

### Rationalization Table

| Excuse the Model Generates | Reality |
|---|---|
| "I'll use the browser for this API call" | No browser needed for APIs. Use curl/HTTP tools. |
| "Leave the session open for later" | Clean up. Close sessions when done. |

### Red Flags

- "If you find yourself opening a browser for an API call, stop." → Use HTTP tools instead.
- "If you find yourself leaving sessions open, stop." → Clean up resources.

## Integration

| Direction | Skills |
|-----------|--------|
| **Called By** | Various skills (`qa-test`, `seo-audit`, experience review) |
| **Calls** | agent-browser CLI |
| **Consumes** | URLs, interaction scripts |
| **Produces** | Screenshots, extracted data, test results |

## HTTPS Certificate Errors

For sites with self-signed or invalid certificates:
```bash
agent-browser open https://localhost:8443 --ignore-https-errors
```
