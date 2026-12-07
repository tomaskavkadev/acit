---
name: status
description: >
  Use when the user wants a quick overview of all active outcomes, needs to see
  project status at a glance, or wants to check blockers and progress percentages.
  Also use when the user says "what's going on", "show me the dashboard", or
  "list my projects". Triggers on /acit:status.
allowed-tools: Read, Grep, Glob
license: MIT
compatibility: Claude Code, Codex CLI, Antigravity CLI. Optional tools are used when installed.
metadata:
  acit-domain: core
  acit-tier: fast
  acit-side-effects: none
effort: low
context: fork
agent: Explore
---

# status — Outcome Dashboard


## Overview

Scans every outcome workspace under `.acit/outcomes/` and renders a single status
dashboard so the AC can see where all work stands at a glance.

---

## When NOT to Use

- **Detailed progress with metrics vs targets** → use `/acit:checkpoint` (status is a glance; checkpoint is a report)
- **Resume working on a project** → use `/acit:run` (status is read-only; run resumes orchestration)
- **Financial tracking** → use `/acit:fn-track` (status shows project status, not financial data)
- **Single outcome deep-dive** → use `/acit:checkpoint <outcome-name>` (scoped reporting)

## Workflow

| Step | Action | Description |
|------|--------|-------------|
| 1 | **Discover** | Glob `.acit/outcomes/*/metadata.json` to find all outcome directories |
| 2 | **Load** | For each outcome, read `metadata.json` and `STATE.md` (if present) |
| 3 | **Compute** | Derive acceptance-criteria fulfillment %, blockers, domain progress |
| 4 | **Render** | Print the dashboard table to the user |

---

## Step 1 — Discover Outcomes

Run:

```
Glob .acit/outcomes/*/metadata.json
```

If no outcomes exist, report:

> No outcomes found in `.acit/outcomes/`. Create one with `/acit:outcome`.

Then stop.

---

## Step 2 — Load Outcome Data

For each discovered outcome directory, read two files:

1. **`metadata.json`** — structured data: name/slug, status, acceptance criteria,
   domain progress, timestamps.
2. **`STATE.md`** (optional) — free-form cross-session state: current phase,
   decisions, blockers, notes.

### Expected `metadata.json` fields

These fields align with what `outcome` writes in Phase 5:

| Field | Type | Description |
|-------|------|-------------|
| `id` | string | Outcome identifier (e.g. `YYYYMMDD-slug`) |
| `title` | string | Human-readable outcome name |
| `status` | string | One of: `defined`, `planning`, `in-progress`, `blocked`, `done`, `abandoned` |
| `created_at` | string | ISO 8601 timestamp |
| `deadline` | string | ISO 8601 target date |
| `owner` | string | Who is accountable |
| `metric` | object | `{ name, baseline, target, stretch, unit }` |
| `acceptance_criteria_count` | number | Total number of acceptance criteria |
| `risk_count` | number | Total number of identified risks |

Additionally, if present (set by downstream skills during execution):

| Field | Type | Description |
|-------|------|-------------|
| `acceptance_criteria` | array | Objects with `id`, `description`, `met` (boolean) |
| `domains` | array | Objects with `name`, `progress` (0-100), `notes` |
| `blockers` | array | Strings describing current blockers |

If a field is missing, display `—` in the dashboard.

### Expected `STATE.md` sections

| Section | What to extract |
|---------|----------------|
| `## Position` | Current phase and task |
| `## Blockers` | Active blockers (supplements `metadata.json` blockers) |
| `## Notes` | Recent observations |

---

## Step 3 — Compute Derived Values

For each outcome, compute:

- **AC Fulfillment %** — if `acceptance_criteria` array is present, count where
  `met == true` divided by total. Otherwise, use `acceptance_criteria_count` as
  the total with 0 met. If neither exists, show `—`.
- **Domain Progress** — summarize each domain as `name: progress%`. If the
  outcome has a single domain, show its progress directly.
- **Blockers** — merge blockers from `metadata.json` and `STATE.md`. Deduplicate.
  If none, show `none`.

---

## Step 4 — Render Dashboard

Print the dashboard as a Markdown table:

```
## Outcome Dashboard

| Outcome | Status | AC Fulfillment | Domain Progress | Blockers |
|---------|--------|----------------|-----------------|----------|
| <title> | <status> | <X/Y (Z%)>  | <domain summaries> | <blockers or "none"> |
| ...     | ...    | ...            | ...             | ...      |
```

**Formatting rules:**

- Sort outcomes: `in-progress` first, then `blocked`, then `planning`, then
  `done`, then `abandoned`.
- Status uses plain text labels (no emoji).
- AC Fulfillment shows both the fraction and percentage: `3/5 (60%)`.
- Domain Progress shows each domain on a separate line within the cell:
  `frontend: 80%\nbackend: 40%`. If only one domain, show just the percentage.
- Blockers are comma-separated within the cell. Truncate each blocker to
  60 characters if longer.
- After the table, print a one-line summary:
  `**Summary:** X in-progress, Y blocked, Z done out of N total outcomes.`

### View Modes

**Quick view** (default): The table above — one row per outcome with key metrics.
**Detailed view** (when AC requests more detail or uses `/acit:status detailed`):

For each outcome, expand with:
```
### <Outcome Name>
Status: <status>
Stage: <current stage from orchestrator-state.md>
AC Fulfillment: <X/Y (Z%)>
Last Checkpoint: <date from most recent checkpoint, or "None">
Last Updated: <from orchestrator-state.md Last updated field>

Domain Progress:
  <domain>: <progress%> — <status note>
  <domain>: <progress%> — <status note>

Active Blockers:
  - <blocker 1> (age: <days>)
  - <blocker 2> (age: <days>)
  Or: None

Recent Decisions:
  - <last 3 decisions from orchestrator-state.md decisions log>
```
### All-Outcomes Summary Line

After the table (in both views), include:

```
**Summary:** X in-progress, Y blocked, Z done out of N total outcomes.
**Last checkpoints:** <outcome-1>: <date>, <outcome-2>: <date>, ... (or "never" if no checkpoint run)
```

To determine last checkpoint date, search for the most recent checkpoint report or `checkpoint` entry in the outcome's orchestrator-state.md decisions log.

---

## Constraints

- **Read-only** — this skill never writes or modifies any file.
- **No agents** — runs entirely in the main context.
- **No references** — all logic is self-contained in this file.
- **Graceful degradation** — missing files or fields produce `—`, never errors.
- **Fast** — no heavy analysis; just read, compute percentages, and render.
## Rationalization Resistance

### Core rules

1. **Don't modify any files.** Status is read-only, because the AC runs it to inspect state without side effects; suggest the skill that would make a change instead.
2. **Report from the files, not from memory.** Read `.acit/outcomes/` on every invocation, because files may have changed since earlier in the session.

### Rationalization Table

| Excuse the Model Generates | Reality |
|---|---|
| "I already know the project status from earlier" | Files may have changed. Read them again for this report. |
| "The user wants me to fix the blocker I found" | Status reports; it does not fix. Suggest the appropriate skill instead. |
| "No outcomes exist, so I'll create a helpful one" | Report that no outcomes exist and suggest `/acit:run`; status creates no files. |

### Red Flags

- About to write to an `.acit/` file → stop; status is read-only.
- Computing metrics beyond what's in the files → report what exists instead of synthesizing new numbers.

## Integration

| Direction | Skills |
|-----------|--------|
| **Called By** | User directly |
| **Calls** | — (read-only, no sub-agents) |
| **Consumes** | `.acit/outcomes/*/metadata.json`, `.acit/outcomes/*/orchestrator-state.md`, `.acit/outcomes/*/tasks.md` |
| **Produces** | Dashboard output (conversation only, no files) |

## Error Recovery

| Situation | Detection | Response | Escalation |
|-----------|-----------|----------|------------|
| No outcomes directory exists | Glob returns empty | Display: "No outcomes found. Create one with `/acit:outcome`." Exit cleanly. | N/A |
| metadata.json is malformed | JSON parse error | Skip this outcome; display it with all fields as "—"; note parse error | N/A — graceful degradation |
| orchestrator-state.md missing | File not found for an outcome | Display outcome from metadata.json only; stage/step fields show "—" | N/A — graceful degradation |
| Very large number of outcomes (>20) | Count of discovered outcomes | Show quick-view only; suggest filtering by status | N/A |
| Outcome has no acceptance criteria | `acceptance_criteria` field missing or empty array | Display "—" for AC Fulfillment | N/A |
## Edge Cases

| Scenario | Handling |
|----------|----------|
| All outcomes are "done" or "abandoned" | Show the table sorted normally; summary notes "0 in-progress" |
| Outcome directory exists but is empty | Skip it; do not show in dashboard |
| metadata.json exists but orchestrator-state.md doesn't | Show outcome with available metadata; stage info shows "—" |
| AC requests status for a specific outcome | Not supported by this skill; suggest `/acit:checkpoint <name>` for detailed single-outcome view |
| Blocker text exceeds 60 characters | Truncate to 60 characters with "..." suffix |
## Session Artifacts

| Artifact | Location | Created By | Consumed By |
|----------|----------|------------|-------------|
| Dashboard output | Inline (not persisted) | This skill | AC (quick reference) |

This skill creates no persistent files. All output is presented inline.
