---
name: context
description: >
  Use when the user wants to set up or update the Company Brain, needs to define
  company vision, mission, personas, or strategic priorities, or when the Company
  Brain is empty and AI validation returns "Alignment: UNKNOWN". Also use when
  the user says "set up my company context", "update my strategy", or before
  a first /acit:run. Triggers on /acit:context.
disable-model-invocation: true
argument-hint: ""
license: MIT
compatibility: Claude Code, Codex CLI, Antigravity CLI. Optional tools are used when installed.
metadata:
  acit-domain: core
  acit-tier: balanced
  acit-side-effects: none
effort: medium
---

# context — Company Brain Setup & Maintenance

## Overview

The Company Brain is the strategic context that makes AI validation work. Without it, the `strategy-alignment` agent returns `Alignment: UNKNOWN`, and the core "AI Validates" principle from the AC framework doesn't function.

This skill creates and maintains `.acit/company-brain/` — 5 required core files plus optional brand manual sections. Core setup takes 15-20 minutes. Brand manual can be added incrementally. It's designed to be conversational, not bureaucratic.

```
/acit:context             # Create or update Company Brain
```

## When NOT to Use

- **Project-specific outcome** → use `/acit:outcome` (Company Brain is org-level, not project-level)
- **Market research** → use `/acit:bp-validate` (Company Brain is internal strategy, not market data)
- **Quick edit to one field** → edit `.acit/company-brain/` files directly (this skill is a full guided flow)
- **Already have a complete Company Brain** → only re-run if strategy has materially changed

## Workflow

| Phase | Name | Mode | Description |
|-------|------|------|-------------|
| 1 | **Check** | Autonomous | Verify `.acit/company-brain/` exists and assess completeness |
| 2 | **Create or Update** | Interactive | Guide AC through each section, one at a time |
| 3 | **Validate** | Autonomous | Check completeness, flag gaps, confirm readiness |

---

## Phase 1: Check Current State

**Goal:** Understand what already exists before asking questions.

### Steps

1. **Check directory** — Does `.acit/company-brain/` exist?
2. **If exists:** Read all files, assess completeness per the schema (see [../shared-references/company-brain-schema.md](../shared-references/company-brain-schema.md))
3. **If not:** Create the directory

### Present State to AC

**If new (no Company Brain):**
```
Company Brain is empty. This is required before /acit:run can proceed.

I'll walk you through the core sections first (15-20 min), one at a time:
1. Vision — what you're building toward
2. Mission — what you do and for whom
3. Personas — who your target users are
4. Priorities — what matters right now
5. Red lines — what you won't do

Optional core: Strategy — your current thesis (can add later).

After core sections, I'll offer Brand Manual sections (all optional):
  Voice & Tone, Visual Identity, Value Proposition, Tagline,
  Competitive Positioning, Communication Guidelines, Product Principles.

These enhance content, design, and marketing skills when present.

Ready to start?
```

**If existing (has some files):**
```
Company Brain status:

Core (required):
  vision.md       ✓ present
  mission.md      ✓ present
  personas.md     ✗ missing
  priorities.md   ✓ present (last reviewed: 2026-02-15 — may be stale)
  red-lines.md    ✗ missing

Optional core:
  strategy.md     — not present

Brand Manual:
  voice-tone.md             — not present
  visual-identity.md        — not present
  value-proposition.md      — not present
  tagline.md                — not present
  competitive-positioning.md — not present
  communication-guidelines.md — not present
  product-principles.md     — not present

Completeness: Minimal (3/5 required core files)

Would you like to:
1. Fill in missing core sections (personas, red-lines) — required for /acit:run
2. Review and update existing sections
3. Set up Brand Manual sections (optional, enhances content/design/marketing)
4. Start fresh (overwrite everything)
```

---

## Phase 2: Create or Update (Interactive)

**Goal:** Populate each file through guided conversation.

### Section Order

For new Company Brains, go in this order:

**Core (required):** Vision → Mission → Personas → Priorities → Red Lines → Strategy (optional core).

**Brand Manual (optional):** After core sections are complete, offer brand manual:
```
Core sections complete! Now for the Brand Manual (all optional).

These enhance content, design, and marketing skills:
 7. Voice & Tone — how your brand sounds
 8. Visual Identity — how your brand looks
 9. Value Proposition — why customers choose you
10. Tagline — your elevator pitch
11. Competitive Positioning — how you differentiate
12. Communication Guidelines — messaging do's and don'ts
13. Product Principles — what guides product decisions

Want to set up any? (Say "all", pick numbers, or "skip")
```

For each brand manual section the AC selects, ask: "Quick version (3-5 key points) or detailed (full guidelines with examples)?" This controls the depth of questioning and output.

Brand manual files go to `.acit/company-brain/brand/<file>.md`.

For updates, go directly to the sections the AC wants to change.

### How to Guide Each Section

For each section:

1. **Explain what it is** — one sentence
2. **Give an example** — a concrete, realistic example (not the template placeholders)
3. **Ask the question** — open-ended, let the AC answer in their own words
4. **Draft the content** — write it in the file's format based on their answer
5. **Confirm** — "Here's what I wrote. Approve, revise, or skip?"
6. **Save** — Write to `.acit/company-brain/<file>.md`

### Section Prompts

For the conversational prompts used in each section (Vision, Mission, Personas, Priorities, Red Lines, Strategy, and all Brand Manual sections), read [references/section-prompts.md](references/section-prompts.md).

### UX Rules

- **One section at a time** — never dump all questions at once
- **Accept any format** — bullet points, paragraphs, fragments. You reshape it.
- **If the AC says "skip"** — note that the section is skipped, move to the next one. Don't push.
- **If the AC gives a vague answer** — ask ONE follow-up to make it concrete. Don't interrogate.
- **Show what you wrote** — always confirm before saving

---

## Phase 3: Validate Completeness

**Goal:** Confirm the Company Brain is ready for use.

### Steps

1. **Check all core files** — list which exist and which are missing
2. **Check brand manual files** — list which exist in `brand/` subdirectory
3. **Assess completeness level** — per the schema (Empty / Minimal / Good / Complete / Comprehensive)
4. **Flag stale files** — if `priorities.md` was last reviewed >30 days ago, suggest updating
5. **Present summary:**

```
Company Brain updated!

Core:
  vision.md       ✓ saved
  mission.md      ✓ saved
  personas.md     ✓ saved (2 personas)
  priorities.md   ✓ saved (3 priorities)
  red-lines.md    ✓ saved (3 constraints)
  strategy.md     — skipped (add later with /acit:context)

Brand Manual:
  voice-tone.md   ✓ saved (quick)
  visual-identity.md — skipped
  value-proposition.md ✓ saved
  tagline.md      — skipped
  competitive-positioning.md — skipped
  communication-guidelines.md — skipped
  product-principles.md ✓ saved (3 principles)

Completeness: Complete (5/5 core + 3 brand sections)

The strategy-alignment agent can now validate outcomes against your context.
Content, design, and marketing skills will use your brand context.
You're ready to run /acit:run.
```

If completeness is below Good (missing core files):
```
Completeness: Minimal — missing [N] core files.

/acit:run requires Good completeness (all 5 core files).
Missing: [list missing core files]

These must be filled before workflow can proceed.
Continue filling them now?
```

---

## Constraints

- **Conversational, not bureaucratic** — this should feel like a quick strategy chat, not a form
- **One section at a time** — never present all questions at once
- **Accept "skip" for optional sections** — brand manual sections and strategy can be deferred. Core sections (vision, mission, personas, priorities, red-lines) should be strongly encouraged since they're required for `/acit:run`.
- **Writes only to `.acit/company-brain/` and `.acit/company-brain/brand/`** — no other files are created or modified
- **Preserves existing content** — when updating, show current content first, then ask what to change. Never silently overwrite.
- **No solutioning** — this captures strategy, not product design. If the AC starts describing features, redirect: "Let's capture the strategic context. Feature decisions happen in /acit:run."
- **Examples are mandatory** — every section prompt must include a concrete example. Blank templates produce blank answers.
## Rationalization Resistance

### Iron Laws

1. **NEVER pre-fill Company Brain sections with guesses.** Every field comes from the AC's explicit input.
2. **NEVER mark the Company Brain as complete** without validating all required sections are present and non-empty.

### Rationalization Table

| Excuse the Model Generates | Reality |
|---|---|
| "I can infer the mission from the codebase" | Company Brain captures strategic intent, not implementation. Ask the AC. |
| "The AC seems busy, I'll fill in defaults" | Empty is better than wrong. Leave sections empty and note them as gaps. |
| "One section is enough to proceed" | Partial brains cause UNKNOWN alignment downstream. Push for completeness. |

### Red Flags

- "If you find yourself writing values into company-brain files without AC confirmation, STOP." → Present and get approval for every section.
- "If you find yourself skipping the validation phase, STOP." → Incomplete brains silently degrade all downstream skills.

## Error Recovery

| Situation | Detection | Response | Escalation |
|-----------|-----------|----------|------------|
| AC gives very brief answers | 1-3 word responses to section prompts | Ask ONE targeted follow-up to make it concrete. Accept the answer even if brief. | If 3+ sections are single-word, note: "Brief answers are fine — you can expand later with /acit:context." |
| AC wants to skip everything | Skips 3+ sections | Present completeness impact: "With only [N] sections, AI validation will be [limited/non-functional]." Accept if AC confirms. | Don't block — a partial Company Brain is better than none. |
| `.acit/` directory doesn't exist | No `.acit/` in project root | Create `.acit/company-brain/` (and `.acit/` if needed) | N/A |
| Conflicting answers | AC's priorities contradict their red lines or vision | Surface the conflict: "You listed X as a priority but also said you won't do Y, which seems related. Which takes precedence?" | Accept AC's resolution; note the tension in the relevant file. |
| Session interrupted mid-creation | Session ends before all sections are saved | On resume: read `.acit/company-brain/`, identify saved vs. missing sections, continue from the next missing section | Announce: "Resuming Company Brain setup. [N] sections saved, [M] remaining." |
## Edge Cases

| Scenario | Handling |
|----------|----------|
| Company Brain already complete | Show current state, offer to review/update specific sections |
| AC runs `/acit:context` mid-project | Update existing files; the change takes effect for future AI validation in the current project |
| Multiple projects share the same Company Brain | Company Brain is project-wide (`.acit/company-brain/`), not outcome-specific. This is by design — all outcomes share the same strategic context. |
| AC provides conflicting persona descriptions | Note the tension, ask which persona is the primary target. Keep both but mark the primary. |
## Integration

| Direction | Skills |
|-----------|--------|
| **Called By** | `run` (Step P.3), user directly |
| **Calls** | — (interactive, no sub-agents) |
| **Consumes** | `.acit/company-brain/*`, `.acit/company-brain/brand/*` (reads current state) |
| **Produces** | `.acit/company-brain/vision.md`, `mission.md`, `personas.md`, `priorities.md`, `red-lines.md`, `strategy.md`, `brand/*.md` |

## Session Artifacts

| Artifact | Location | Created By | Consumed By |
|----------|----------|------------|-------------|
| `vision.md` | `.acit/company-brain/` | This skill | `strategy-alignment` agent, `outcome`, `pm-discovery` |
| `mission.md` | `.acit/company-brain/` | This skill | `strategy-alignment` agent, `pm-discovery` |
| `personas.md` | `.acit/company-brain/` | This skill | `strategy-alignment` agent, `ur-research`, `ux-design`, `mk-strategy` |
| `priorities.md` | `.acit/company-brain/` | This skill | `strategy-alignment` agent, `outcome`, `pipeline` |
| `red-lines.md` | `.acit/company-brain/` | This skill | `strategy-alignment` agent, `outcome` |
| `strategy.md` | `.acit/company-brain/` | This skill | `strategy-alignment` agent, `retro` |
| `voice-tone.md` | `.acit/company-brain/brand/` | This skill | `mk-content`, `mk-email`, `pb-post`, `sl-outreach` |
| `visual-identity.md` | `.acit/company-brain/brand/` | This skill | `ds-system`, `ux-design` |
| `value-proposition.md` | `.acit/company-brain/brand/` | This skill | `mk-strategy`, `sl-funnel`, `seo-strategy` |
| `tagline.md` | `.acit/company-brain/brand/` | This skill | `mk-content`, `pb-post` |
| `competitive-positioning.md` | `.acit/company-brain/brand/` | This skill | `bp-validate`, `mk-strategy`, `seo-strategy` |
| `communication-guidelines.md` | `.acit/company-brain/brand/` | This skill | `mk-content`, `mk-email`, `cs-onboard` |
| `product-principles.md` | `.acit/company-brain/brand/` | This skill | `de-architecture`, `ux-design`, `pm-spec` |

## References

- **[Section Prompts](references/section-prompts.md)** — Conversational prompts for each Company Brain section
- **[Company Brain Schema](../shared-references/company-brain-schema.md)** — File structure, templates, completeness levels, maintenance guidance
