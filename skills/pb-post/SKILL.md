---
name: pb-post
description: >
  Use when the user needs a platform-optimized social media post for LinkedIn,
  Twitter/X, or other platforms. Also use when the user says "write a LinkedIn
  post", "draft a tweet", or "create a social post about".
  Triggers on /acit:pb-post <platform> <topic>.
argument-hint: "<platform> <topic>"
license: MIT
compatibility: Claude Code, Codex CLI, Antigravity CLI. Optional tools are used when installed.
metadata:
  acit-domain: pb
  acit-tier: balanced
  acit-side-effects: none
effort: medium
---

# pb-post — Platform-Optimized Social Post Drafting

## Overview

Produces a single, publish-ready social media post tailored to a specific platform and topic. The workflow ensures brand consistency, platform-native formatting, and engagement optimization before presenting the draft for approval.

## Quick Start

```
/acit:pb-post <platform> <topic>
```

Where `<platform>` is one of: `linkedin`, `twitter`, `instagram`, `facebook`, `threads`, `bluesky`, `mastodon`, `tiktok` (caption), or `youtube` (community post). The `<topic>` is a free-text description of the post subject.


## When NOT to Use

- **Full content strategy** → use `/acit:mk-content`
- **Email content** → use `/acit:mk-email`
- **Brand strategy** → use `/acit:pb-strategy`

## Workflow

| Phase | Name | Mode | Description |
|-------|------|------|-------------|
| 1 | **Load Brand Context** | Autonomous | Read brand strategy, voice guidelines, and audience profile |
| 2 | **Select Platform Format** | Autonomous | Load platform-specific constraints, lengths, and formatting rules |
| 3 | **Draft Post** | Autonomous | Write the post body: hook, value section, CTA, hashtags |
| 4 | **Optimize** | Autonomous | Trim to character limits, refine hook, adjust hashtags, add emoji cadence |
| 5 | **Review** | Interactive | Present the final draft to the user for approval, edits, or regeneration |

---

## Phase 1 — Load Brand Context

1. Check for a brand strategy file at `brand/strategy.md` (project root). If it exists, read it for voice, tone, audience, and positioning.
2. If no brand file is found, ask the user three quick questions:
   - What is the brand voice? (e.g., professional, casual, witty)
   - Who is the target audience?
   - Any topics or phrases to avoid?
3. Store answers in memory for the session so subsequent posts reuse them.

## Phase 2 — Select Platform Format

For platform-specific formats, lengths, best practices, and hashtag strategies, read [references/platform-formats.md](references/platform-formats.md).

Select the entry matching the user's `<platform>` argument. Extract:
- Character / length limits
- Structural template (hook pattern, body style, CTA placement)
- Hashtag count and placement rules
- Engagement tactics native to that platform
- Optimal posting cadence (informational only — include in review output)

If the platform is not recognized, list supported platforms and ask the user to pick one.

## Phase 3 — Draft Post

Using brand context (Phase 1) and platform format (Phase 2), compose the post:

1. **Hook** — First line grabs attention. Use a pattern from the platform's hook library (question, bold claim, stat, story opener). The hook must work in previews and truncated feeds.
2. **Value Body** — Deliver the core message. Match the platform's preferred structure (short paragraphs for LinkedIn, single-flow for Twitter, visual-caption pairing for Instagram).
3. **Call to Action** — Close with a clear, platform-appropriate CTA (comment prompt, link click, share request, save reminder).
4. **Hashtags** — Apply the platform's hashtag strategy (count, placement, mix of broad and niche).
5. **Formatting** — Apply line breaks, emoji cadence, and whitespace rules per platform norms.

## Phase 4 — Optimize

Run a self-review pass against the platform constraints:

- **Length check** — Verify the post fits within the character or word limit. Trim if needed without losing the hook or CTA.
- **Hook strength** — Confirm the first line is a standalone scroll-stopper. Rewrite if weak.
- **Readability** — Short sentences, active voice, no jargon unless the audience expects it.
- **Hashtag audit** — Correct count, relevance, no banned or spammy tags.
- **Brand alignment** — Cross-check tone and vocabulary against brand voice from Phase 1.
- **Algorithm alignment** — Verify the post incorporates platform-specific algorithmic signals from Phase 2.

## Phase 5 — Review

Present the final post to the user in a clear format:

```
## Draft Post — [Platform]

[The post text exactly as it would appear on the platform]

---

**Platform:** <platform>
**Characters:** <count> / <limit>
**Hashtags:** <count>
**Best posting window:** <time range from platform data>
**Hook pattern used:** <pattern name>
**Algorithm note:** <key signal being targeted>
**Visual suggestion:** <recommended visual format, if applicable>
**Cross-post potential:** <which platforms this could be adapted to, with brief notes>
```
Offer three options:
1. **Approve** — Post is ready.
2. **Edit** — User provides specific changes; return to Phase 4.
3. **Regenerate** — Start fresh from Phase 3 with a different hook pattern.

## Constraints

- **One post per invocation** — to create multiple posts, run the skill once per platform.
- **No direct publishing** — this skill drafts only; it does not connect to any social API.
- **Brand voice is persistent within a session** — once loaded or gathered, reuse for subsequent calls.
- **Respect platform TOS** — never generate misleading engagement bait, fake urgency, or prohibited content patterns.
- **Under character limits** — the final draft must always fit within the platform's published character limit.
## Rationalization Resistance

### Core rules

1. **Load brand strategy context before drafting**, because every post represents the brand.
2. **Stay within platform character and format limits**, because over-limit posts get truncated or rejected.

### Rationalization Table

| Excuse the Model Generates | Reality |
|---|---|
| "Generic post is fine" | Load brand strategy. Every post represents the brand. |
| "Close enough to the character limit" | Respect platform constraints exactly. |

### Red Flags

- Drafting without brand context → load brand strategy first.
- Ignoring platform constraints → check the platform format rules.


## Integration

| Direction | Skills |
|-----------|--------|
| **Called By** | `run` (Stage 4) |
| **Calls** | — |
| **Consumes** | Brand strategy from `pb-strategy`, `.acit/company-brain/*` |
| **Produces** | Platform-optimized post draft |

## Error Recovery

| Situation | Detection | Response | Escalation |
|-----------|-----------|----------|------------|
| No brand strategy file found | Phase 1 file read fails | Ask user 3 quick brand voice questions; store in session | If user skips questions, use neutral professional tone with explicit disclaimer |
| Post exceeds character limit after drafting | Phase 4 length check fails | Trim value body first, then CTA, then hook — never remove hook entirely | If post cannot be trimmed below limit without losing core message, suggest splitting into thread or series |
| Platform not recognized | Phase 2 lookup fails | List supported platforms and ask user to select | If user insists on unsupported platform, use closest supported platform as template and note limitations |
| Weak hook after 2 rewrites | Phase 4 hook check fails twice | Try a completely different hook pattern category | Ask user to provide the hook angle they prefer |
| Topic conflicts with brand voice | Phase 4 brand alignment check fails | Flag the conflict and suggest tone adjustment | Ask user whether to adjust tone or skip this topic |
| Hashtag research finds banned/flagged tags | Phase 4 hashtag audit | Replace with safe alternatives, note the swap | If multiple hashtags are flagged, ask user for preferred alternatives |
## Edge Cases

| Scenario | Handling |
|----------|----------|
| **Topic is controversial or polarizing** | Flag to user; suggest balanced framing; recommend avoiding absolute statements; offer "take a stand" vs "ask a question" variants |
| **Post is for a product launch or announcement** | Switch to announcement hook pattern; prioritize news + impact over engagement bait; include link CTA (in comment for LinkedIn) |
| **User requests multiple platforms in one invocation** | Draft for the first platform listed; include cross-posting adaptation notes for remaining platforms in review output |
| **Topic has no clear hook angle** | Generate 3 hook options from different pattern categories; let user choose before proceeding to full draft |
| **Brand voice file is outdated or contradicts user input** | Prefer user's current-session input over stale file; note the discrepancy in review output |
| **Post is a reply or comment, not a standalone post** | Adapt formatting: shorter, more conversational, no hashtags; match the tone of the original post being replied to |
## Tool Guidance

- Read `brand/strategy.md` at project root for brand context (Phase 1)
- Read `references/platform-formats.md` for platform constraints and templates (Phase 2)
- Use no external APIs or publishing tools — this skill produces text output only
- For visual content suggestions, describe the layout; do not generate images
## Session Artifacts

| Artifact | Location | Created By | Consumed By |
|----------|----------|------------|-------------|
| Brand voice context | Phase 1 output (session memory) | Phase 1 | Phases 3-5 |
| Platform format constraints | Phase 2 output | Phase 2 | Phases 3-4 |
| Draft post text | Phase 3 output | Phase 3 | Phase 4 |
| Optimized post text | Phase 4 output | Phase 4 | Phase 5 |
| Final review with metadata | Phase 5 output | Phase 5 | User approval |
| Cross-posting adaptation notes | Phase 4/5 output | Phase 4 | User reference |

## References

- **[Platform Formats](references/platform-formats.md)** — Character limits, structural templates, hook patterns, hashtag strategies, engagement tactics, and best posting times for each supported platform
