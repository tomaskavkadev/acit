---
name: con-copy
description: >
  Use when the user needs UX microcopy, CTA writing, meta descriptions, error messages,
  or content briefs for features. Also use when the user says "write the button text",
  "draft the error messages", or "create meta descriptions".
  Triggers on /acit:con-copy <feature-or-page>.
disable-model-invocation: true
argument-hint: "<feature-or-page>"
license: MIT
compatibility: Claude Code, Codex CLI, Antigravity CLI. Optional tools are used when installed.
metadata:
  acit-domain: con
  acit-tier: balanced
  acit-side-effects: none
effort: medium
---

# con-copy — UX Copy & Microcopy

## Overview

Produces the words inside the product: UX microcopy, CTAs, error messages, empty states, tooltips, meta descriptions, and content briefs. Different from `mk-content` (which writes marketing content like blog posts). This is the "words that users see in the interface" skill.

## When NOT to Use

- **Blog posts / marketing content** → use `/acit:mk-content` (marketing, not product copy)
- **Email sequences** → use `/acit:mk-email` (email campaigns, not in-app copy)
- **Content governance / tone definition** → use `/acit:con-strategy` (system design, not writing)
- **Full page content / landing pages** → use `/acit:mk-content` (longer-form marketing)
- **Documentation / SOPs** → use `/acit:pr-document` (technical writing, not UX copy)

## Workflow

| Phase | Name | Mode | Description |
|-------|------|------|-------------|
| 1 | **Load Context** | Autonomous | Read UX design, spec, tone-of-voice guide |
| 2 | **Copy Criteria** | Interactive | AC approves tone, length constraints, CTA goals |
| 3 | **Draft Copy** | Autonomous | Write microcopy, CTAs, meta descriptions, error messages |
| 4 | **Editorial Review** | Autonomous | Agent: `content-editor` proofreads and checks style guide |
| 5 | **Copy Review** | Interactive | AC reviews and approves final copy |

## Phase Details

### Phase 1 — Load Context

1. Read UX design spec from `ux-design` if available
2. Read feature spec from `pm-spec` if available
3. Read tone-of-voice guide from `con-strategy` if available
4. Read design system component specs from `ds-system` if available
5. Identify all copy touchpoints: labels, buttons, headings, descriptions, error messages, empty states, tooltips

### Phase 2 — Copy Criteria

Present to AC for approval:

1. **Tone** — which tone variant applies (per tone matrix from `con-strategy`)
2. **Length constraints** — max characters per element type (labels, descriptions, CTAs)
3. **CTA goals** — what action each CTA drives (sign up, learn more, upgrade)
4. **Terminology** — confirm key terms with AC (product names, feature names, actions)
5. **Audience** — who reads this copy (new users, power users, admins)

### Phase 3 — Draft Copy

Write copy for each touchpoint identified in Phase 1:

- **Labels & headings** — clear, concise, action-oriented
- **Descriptions** — explain what things do, not what they are
- **CTAs** — start with a verb, state the benefit (not "Submit" but "Create account")
- **Error messages** — say what happened, why, and what to do next (never blame the user)
- **Empty states** — explain what will appear here and how to get started
- **Tooltips** — one sentence, adds info not visible elsewhere
- **Meta descriptions** — 120-160 chars, includes primary keyword, has CTA
- **Loading states** — set expectations ("Loading your dashboard...")

Organize as a copy deck: one table per page/component with element, copy text, and notes.

### Phase 4 — Editorial Review

**Agent:** [content-editor](../../agents/content-editor.md)

Prepare context document per [../shared-references/context-protocol.md](../shared-references/context-protocol.md) including:
- Draft copy deck from Phase 3
- Tone-of-voice guide
- Content type: microcopy
- Target audience

The agent produces: annotated copy with style violations, readability assessment, tone consistency check.

### Phase 5 — Copy Review

Present final copy deck to AC:

1. Complete copy organized by page/component
2. Editorial review annotations resolved
3. Any flags or open questions from editorial review
4. Recommended next: hand off to `de-implement` for integration

## Workflow Protocol

- Announce each completed phase before starting the next one
- If no tone-of-voice guide exists, recommend running `/acit:con-strategy` first — but proceed with AC-provided tone direction
- Never silently skip editorial review; if `content-editor` cannot run, note the limitation
- End with approved copy deck and recommended next command(s)
- Reference [../shared-references/workflow-protocol.md](../shared-references/workflow-protocol.md)

## Constraints

1. **Product copy only** — does not write marketing content, blog posts, or documentation
2. **Tone-of-voice compliance** — all copy must align with approved tone guide
3. **Brevity** — microcopy should be as short as possible while remaining clear
4. **No design decisions** — does not decide font sizes, colors, or layout; only writes text content
5. **Accessibility** — copy must use plain language, avoid jargon without definition, and support screen readers
6. **AC-gated** — copy criteria must be approved before drafting; final copy must be approved before handoff

## Rationalization Resistance

### Iron Laws

1. **NEVER ship copy without editorial review** even for "simple" labels. Consistency matters.
2. **NEVER assume terminology.** Product names, feature names, and action verbs must be confirmed with AC.

### Rationalization Table

| Excuse the Model Generates | Reality |
|---|---|
| "It's just button text, doesn't need review" | Inconsistent button text creates cognitive load. Review everything. |
| "The error message is obvious" | Obvious to developers, not to users. Test with the AC. |
| "We can refine copy later" | Copy debt compounds. Ship it right the first time. |

### Red Flags

- "If you find yourself designing layouts or choosing fonts, STOP." → That's `ux-design` or `ds-system`.
- "If you find yourself writing blog posts, STOP." → That's `mk-content`.

## Integration

| Direction | Skills |
|-----------|--------|
| **Called By** | `run` (build loop), `mk-content` |
| **Calls** | — |
| **Consumes** | `ux-design` spec, `con-strategy` tone guide, `pm-spec` requirements |
| **Produces** | Copy deck (microcopy, CTAs, meta descriptions, error messages) |

## Session Artifacts

| Artifact | Location | Created By | Consumed By |
|----------|----------|------------|-------------|
| Copy deck | `.acit/outcomes/<slug>/copy-deck.md` | Phase 3/5 | `de-implement`, `qa-test` |
| Editorial annotations | Conversation context | Phase 4 | Phase 5 |

## References

- **[Content Editor Agent](../../agents/content-editor.md)** — Proofreading and style guide compliance
- **[Workflow Protocol](../shared-references/workflow-protocol.md)** — Phase transition contracts and completion format
- **[Context Protocol](../shared-references/context-protocol.md)** — Agent context document structure
- **[Escalation Protocol](../shared-references/escalation-protocol.md)** — When to escalate to AC
