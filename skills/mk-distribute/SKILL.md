---
name: mk-distribute
description: >
  Use when the user needs social media scheduling, newsletter compilation, or
  cross-channel content distribution. Also use when the user says "distribute
  this content", "schedule social posts", or "compile the newsletter".
  Triggers on /acit:mk-distribute <content-or-campaign>.
disable-model-invocation: true
argument-hint: "<content-or-campaign>"
license: MIT
compatibility: Claude Code, Codex CLI, Antigravity CLI. Optional tools are used when installed.
metadata:
  acit-domain: mk
  acit-tier: balanced
  acit-side-effects: publishes
effort: medium
---

# mk-distribute — Content Distribution

## Overview

Plans and produces a cross-channel distribution schedule for marketing content. Takes existing content from mk-content and adapts it natively for each target platform, compiles newsletters, coordinates timing, and delivers an AC-approved distribution package ready for execution.

```
/acit:mk-distribute <content-or-campaign>
```

## When NOT to Use

- **Content creation** -> use `/acit:mk-content`
- **Marketing strategy** -> use `/acit:mk-strategy`
- **Email sequences** -> use `/acit:mk-email`
- **Personal brand posts** -> use `/acit:pb-post`

## Workflow

| Phase | Name | Mode | Description |
|-------|------|------|-------------|
| 1 | **Load Content** | Autonomous | Read content from mk-content, channel plan from mk-strategy |
| 2 | **Distribution Plan** | Interactive | Select channels, schedule, format adaptations per channel |
| 3 | **Social Scheduling** | Autonomous | Generate platform-native posts for each channel |
| 4 | **Newsletter Compilation** | Autonomous | Compile newsletter with content summaries and CTAs |
| 5 | **Cross-Channel Sync** | Autonomous | Ensure consistent messaging, timing coordination |
| 6 | **Distribution Review** | Interactive | AC approves distribution schedule |

## Phase Details

### Phase 1 — Load Content

<distribution_phase>

Gather source material and channel strategy:
- **Source content**: load from `mk-content` outputs (blog posts, landing pages, assets)
- **Channel plan**: load from `mk-strategy` for target channels and audience segments
- **Tone guide**: load from `con-strategy` for consistent brand voice across channels
- **Previous distribution data**: check for past performance to inform scheduling
- **Content calendar**: identify any existing schedule to avoid conflicts

If source content is not available, ask AC to provide the content or redirect to `mk-content`.

</distribution_phase>

### Phase 2 — Distribution Plan

<distribution_phase>

Define the distribution strategy with AC input:
- **Channel selection**: which platforms receive this content (LinkedIn, Twitter/X, newsletter, etc.)
- **Format adaptation plan**: how content transforms per channel (not just link drops)
- **Scheduling**: optimal posting times per platform based on audience data
- **Sequencing**: order of distribution across channels (e.g., blog first, social 24h later)
- **Audience targeting**: segment-specific messaging variations if applicable

Present the distribution plan to AC for approval before generating platform-specific content.

</distribution_phase>

### Phase 3 — Social Scheduling

<distribution_phase>

Generate platform-native posts for each selected channel:
- **Platform-native format**: respect each platform's character limits, formatting, and norms
- **Hook adaptation**: rewrite hooks for each platform's consumption pattern
- **Hashtag strategy**: platform-appropriate hashtags (count, placement, relevance)
- **Visual suggestions**: recommended image/video format per platform
- **CTA adaptation**: adjust call-to-action for platform context (comment vs click vs share)

Every platform gets unique content. Cross-posting identical text is prohibited.

</distribution_phase>

### Phase 4 — Newsletter Compilation

<distribution_phase>

Compile newsletter content from source material:
- **Subject line**: 40-60 characters, compelling and specific
- **Preview text**: 40-90 characters, complements the subject line
- **Content summaries**: concise teasers for each piece with read-more CTAs
- **Primary CTA**: above the fold and repeated at the end
- **Section structure**: scannable layout with clear visual hierarchy

If no newsletter is needed for this distribution, skip this phase and note it.

</distribution_phase>

### Phase 5 — Cross-Channel Sync

<distribution_phase>

Ensure coordination across all channels:
- **Messaging consistency**: core message preserved across all platform adaptations
- **Timing coordination**: no channel conflicts, logical sequencing maintained
- **Link tracking**: UTM parameters or tracking for each channel's links
- **Deduplication**: ensure audiences on multiple channels get complementary, not repetitive, content
- **Contingency**: backup posting times if primary slots are unavailable

</distribution_phase>

### Phase 6 — Distribution Review

Present the complete distribution package to the AC:
1. Distribution schedule with timing per channel
2. Platform-specific posts (each with character count and format notes)
3. Newsletter draft (if applicable)
4. Cross-channel coordination summary
5. Tracking and measurement approach

Offer three options: **Approve**, **Edit** (specific changes), or **Regenerate** (restart a phase).

## Constraints

1. **Platform-native format** — every platform gets content adapted to its norms, not just link drops
2. **Consistent messaging** — core message must be preserved across all channel adaptations
3. **AC-gated schedule** — distribution schedule requires AC approval before execution
4. **Respect platform limits** — character limits, hashtag counts, and formatting rules per platform
5. **No direct publishing** — this skill produces distribution-ready content, not API-connected posting. Sending is also gated by the plugin's PreToolUse guard (`hooks/guard-side-effects.sh`), which asks the user before a send goes out.
6. **No identical cross-posting** — every platform gets unique formatting and hooks

## Rationalization Resistance

### Core rules

1. **Adapt content to each channel instead of cross-posting identical text**, because every platform has its own format limits, norms and audience.
2. **Distribute against a schedule**, because ad-hoc posting loses coordination across channels.

### Rationalization Table

| Excuse the Model Generates | Reality |
|---|---|
| "Same post works everywhere" | Each platform has different norms, limits, and audiences. Adapt. |
| "Just post it when it's ready" | Timing matters. Schedule for optimal engagement windows. |
| "Newsletter can wait" | Newsletter is a distribution channel. Include it or explicitly skip it. |

### Red Flags

- Copying the same text to every platform -> adapt it for each channel.
- Distributing without a timing plan -> create the schedule first.

## Integration

| Direction | Skills |
|-----------|--------|
| **Called By** | `run`, `mk-strategy` |
| **Calls** | `pb-post` (for personal brand channel adaptation) |
| **Consumes** | `mk-content` created content, `mk-strategy` channel plan, `con-strategy` tone guide |
| **Produces** | Distribution schedule, platform-specific posts, newsletter draft |

## Error Recovery

| Situation | Detection | Response | Escalation |
|-----------|-----------|----------|------------|
| No source content available | mk-content outputs not found | Ask AC to provide content or redirect to mk-content | Cannot distribute without content to distribute |
| No channel plan exists | mk-strategy outputs not found | Ask AC which channels to target; use defaults | Note that distribution is ad-hoc without strategy |
| Platform format unknown | Unsupported platform requested | List supported platforms; offer closest alternative | Proceed with general best practices, flag as unoptimized |

## Session Artifacts

| Artifact | Location | Created By | Consumed By |
|----------|----------|------------|-------------|
| Source content inventory | Phase 1 output | Load Content | All subsequent phases |
| Distribution plan | Phase 2 output | Distribution Plan | Phases 3-6 |
| Platform-specific posts | Phase 3 output | Social Scheduling | Distribution Review |
| Newsletter draft | Phase 4 output | Newsletter Compilation | Distribution Review |
| Cross-channel sync report | Phase 5 output | Cross-Channel Sync | Distribution Review |
| Complete distribution package | Phase 6 output | Distribution Review | AC, marketing team |

## References

- **Company Brain** — `.acit/company-brain/*` for brand guidelines and channel preferences
