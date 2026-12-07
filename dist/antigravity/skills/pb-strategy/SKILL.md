---
name: pb-strategy
description: >
  Use when the user wants to build a personal brand strategy, needs positioning
  and platform selection, or wants a thought leadership roadmap. Also use when the
  user says "build my personal brand" or "how should I position myself".
  Triggers on /acit:pb-strategy <topic-or-niche>.
argument-hint: "<topic-or-niche>"
license: MIT
compatibility: Claude Code, Codex CLI, Antigravity CLI. Optional tools are used when installed.
metadata:
  acit-domain: pb
  acit-tier: balanced
  acit-side-effects: none
effort: medium
---

# pb-strategy -- Personal Brand Strategy Builder

## Overview

Builds a comprehensive personal brand strategy through a structured interview and planning process. The AC describes their goals, expertise, and target audience; the skill proposes acceptance criteria; and upon approval, produces positioning, platform strategy, and thought leadership deliverables.


## When NOT to Use

- **Single post** → use `/acit:pb-post`
- **Company marketing** → use `/acit:mk-strategy`
- **Content writing** → use `/acit:mk-content`

## Workflow

| Phase | Name | Mode | Description |
|-------|------|------|-------------|
| 1 | **Interview** | Interactive | Gather goals, expertise, audience, current presence, aspirations |
| 2 | **Acceptance Criteria** | Interactive | Propose measurable criteria for the strategy deliverable; AC approves or adjusts |
| 3 | **Positioning** | Autonomous | Define unique positioning, messaging framework, competitive differentiation |
| 4 | **Platform Selection** | Autonomous | Select platforms, define audience/format/cadence per platform |
| 5 | **Content Pillars** | Autonomous | Design content pillars aligned with positioning and platforms |
| 6 | **Thought Leadership** | Autonomous | Create thought leadership plan: speaking, publishing, community |
| 7 | **Delivery** | Autonomous | Compile final strategy document and present to AC |

---

<brand_dimension>

## Phase 1: Interview

**Goal:** Understand who the AC is, what they want to be known for, and where they are starting from.

Ask 5-7 questions, one at a time, covering:

| Dimension | Focus |
|-----------|-------|
| **Professional identity** | Current role, years of experience, domain expertise |
| **Goals** | What do you want personal branding to achieve? (career advancement, consulting pipeline, community influence, hiring magnet, etc.) |
| **Target audience** | Who should pay attention? (hiring managers, peers, potential clients, community members) |
| **Current presence** | Existing platforms, follower counts, content history, what has worked |
| **Unique angle** | What perspective or experience sets you apart from others in your niche? |
| **Constraints** | Time budget per week for content, comfort level with video/audio, ghostwriting stance |
| **Aspirations** | Where do you want to be in 12 months? What does "success" look like? |

**UX rules:**
- One question at a time with 2-5 numbered options plus "Other (please specify)"
- Mark one option `[default -- brief reason]`
- Show progress summary every 2-3 questions
- Accept numbered responses or free text
- Adapt follow-ups based on previous answers

</brand_dimension>

---

<brand_dimension>

## Phase 2: Acceptance Criteria

**Goal:** Propose concrete, measurable acceptance criteria for the strategy deliverable. The AC must approve before work continues.

Based on the interview, propose 5-8 acceptance criteria. Examples:

- Strategy covers at least 3 platforms with specific cadence
- Positioning statement is under 2 sentences and clearly differentiates from competitors
- Content pillars map to stated expertise areas
- Thought leadership plan includes at least 2 speaking/publishing channels
- 90-day quick-start action plan is included

Present the proposed criteria and ask:

> "Here are the proposed acceptance criteria for your personal brand strategy. Approve, adjust, or add more?"

**Do not proceed to Phase 3 until the AC explicitly approves.**

</brand_dimension>

---

<brand_dimension>

## Phase 3: Positioning

**Goal:** Define the AC's unique positioning in their market.

For detailed frameworks and techniques, read [references/positioning.md](references/positioning.md).

Produce:
1. **Positioning statement** -- 1-2 sentences: who you help, how, and why you are uniquely qualified
2. **Target audience profiles** -- 2-3 audience segments with demographics, pain points, where they spend time
3. **Messaging framework** -- Core message, supporting messages, proof points, tone of voice
4. **Competitive differentiation** -- What makes this brand distinct vs. 3-5 comparable voices in the space

</brand_dimension>

---

<brand_dimension>

## Phase 4: Platform Selection

**Goal:** Select the right platforms and define a sustainable content plan for each.

For platform-specific guidance, read [references/platform-strategy.md](references/platform-strategy.md).

Produce a platform plan covering at minimum 3 platforms (up to 5+), each with:
- **Why this platform** -- audience alignment rationale
- **Target audience segment** -- which audience profile from Phase 3
- **Content formats** -- post types, lengths, media
- **Cadence** -- publishing frequency (realistic given time constraints from Phase 1)
- **Growth tactics** -- platform-specific engagement strategies
- **Metrics to track** -- leading indicators of traction

Include a priority ranking: primary platform (most effort), secondary, tertiary.

For creator economy positioning (audience types, monetization paths, and content investment per platform), read [references/platform-strategy.md](references/platform-strategy.md).

</brand_dimension>

---

<brand_dimension>

## Phase 5: Content Pillars

**Goal:** Design 3-5 content pillars that align positioning with platform strategy.

Each pillar includes:
- **Pillar name and description** -- the recurring theme
- **Why it matters** -- connection to positioning and audience pain points
- **Content ideas** -- 5-10 specific post/article/episode ideas per pillar
- **Platform mapping** -- which platforms each pillar appears on and in what format
- **Ratio guidance** -- suggested mix (e.g., 40% educational, 30% opinion, 20% personal story, 10% promotional)

</brand_dimension>

---

<brand_dimension>

## Phase 6: Thought Leadership

**Goal:** Create a thought leadership roadmap beyond regular content.

For detailed planning frameworks, read [references/thought-leadership.md](references/thought-leadership.md).

Produce:
1. **Speaking opportunities** -- conferences, podcasts, webinars, meetups; how to pitch
2. **Publishing strategy** -- guest posts, industry publications, own blog/newsletter; topic pipeline
3. **Community engagement** -- communities to join/lead, mentoring, open source, collaborations
4. **Authority building** -- certifications, awards, case studies, testimonials to pursue
5. **90-day quick-start plan** -- prioritized first actions across all channels

For thought leadership calendar (quarterly cadence), speaking pipeline (CFP strategy, conference tiers), authority building strategy (signals, media relationships), and personal brand metrics (reach, engagement, authority, attribution), read [references/thought-leadership.md](references/thought-leadership.md).

</brand_dimension>

---

## Phase 7: Delivery

**Goal:** Compile and present the complete strategy.

Assemble all phases into a single strategy document structured as:

```
# Personal Brand Strategy: <AC Name / Brand>

## Executive Summary
## Positioning
## Platform Strategy
## Content Pillars
## Thought Leadership Roadmap
## 90-Day Quick-Start Plan
## Acceptance Criteria Verification
```

Verify each acceptance criterion from Phase 2 is met. Present the strategy and ask:

> "Here is your complete personal brand strategy. All acceptance criteria have been verified. Review and let me know if any section needs adjustment."

---

## Output Format

Present the final strategy as a structured document with the sections listed above. Each section should be self-contained and actionable. Include:
- Tables for platform plans, content calendars, and metrics
- Templates for bios, pitch emails, and CFP submissions
- Checklists for the 90-day quick-start plan
- Verification matrix mapping each acceptance criterion to its fulfillment
## Constraints

- **Interactive phases (1, 2) require AC participation** -- never assume answers
- **Acceptance Criteria Gate** -- Phase 2 approval is mandatory before proceeding
- **Evidence over claims** -- positioning and differentiation must cite specific expertise and experience from the interview
- **Realistic cadence** -- never propose a publishing schedule exceeding the AC's stated time budget
- **No generic advice** -- every recommendation must tie back to interview answers
- **Max 3 revision rounds** per section before asking AC to prioritize
- **Length follows the reader** — no filler sections and no repeated summaries; the document is as long as the AC needs to act on it.
## Rationalization Resistance

### Core rules

1. **Run the interview phase before anything else**, because brand strategy depends on understanding the person.
2. **Base positioning on competitive differentiation analysis**, because positioning that isn't differentiated doesn't stand out.

### Rationalization Table

| Excuse the Model Generates | Reality |
|---|---|
| "Standard personal brand template" | Interview the AC. Every brand is unique. |
| "Positioning is obvious" | Differentiation requires analysis. Obvious = undifferentiated. |

### Red Flags

- Skipping the interview → interview first.
- Proposing generic positioning → differentiate.


## Integration

| Direction | Skills |
|-----------|--------|
| **Called By** | `run` (Stage 4) |
| **Calls** | — |
| **Consumes** | AC interview responses |
| **Produces** | Brand strategy doc, platform plan, content pillars |

## Error Recovery

| Situation | Detection | Response | Escalation |
|-----------|-----------|----------|------------|
| AC cannot articulate unique angle | Phase 1 "unique angle" question gets vague responses | Offer 5 specific differentiator prompts based on role and experience | Propose a positioning hypothesis for AC to react to (easier than creating from scratch) |
| AC's time budget is < 2 hours/week | Phase 1 constraints reveal very limited time | Recommend single-platform strategy with repurposing, not multi-platform | Suggest ghostwriting or content batching as alternatives |
| No existing presence or audience | Phase 1 shows zero followers, no content history | Focus on foundation-building (profile optimization, first 30 pieces) before growth tactics | Set 90-day goals at "establish presence" level, not "grow audience" |
| Competitive differentiation is weak | Phase 3 analysis shows positioning overlaps heavily with competitors | Propose niche-down (narrower audience or more specific outcome) | Ask AC to identify 2-3 experiences only they have had |
| AC rejects acceptance criteria 3+ times | Revision counter reaches 3 in Phase 2 | Summarize disagreements, propose a "minimum viable strategy" scope | Offer to deliver a positioning-only output and revisit the full strategy later |
| Platform mismatch with audience | Phase 4 analysis shows target audience is not on AC's preferred platforms | Present data showing audience distribution, recommend audience-first platform choice | Let AC override with acknowledgment that growth may be slower |
## Edge Cases

| Scenario | Handling |
|----------|----------|
| **AC wants to remain anonymous or pseudonymous** | Adapt positioning to brand name instead of personal name; skip photo-dependent platforms; focus on content quality over personal story |
| **AC is a team, not an individual** | Design a "company thought leadership" strategy with designated spokespersons; adjust "personal" brand to "corporate voice" |
| **AC is in a regulated industry (finance, health, legal)** | Add compliance review step for all content; note disclaimers required; restrict advice-giving content types |
| **AC wants to pivot from an existing established brand** | Design a transition plan: gradual content shift, audience re-education, updated positioning rollout |
| **AC has very niche expertise (< 1000 potential audience members)** | Optimize for depth over reach; prioritize community leadership, speaking, and publishing over social media volume |
| **AC is non-English or multi-lingual** | Recommend language strategy: primary language for depth, English for reach; platform selection varies by language |
## Session Artifacts

| Artifact | Location | Created By | Consumed By |
|----------|----------|------------|-------------|
| Interview answers | Phase 1 output | Phase 1 (interactive) | All subsequent phases |
| Acceptance criteria | Phase 2 output | Phase 2 (interactive) | Phase 7 verification |
| Positioning statement + framework | Phase 3 output | Phase 3 | Phases 4-7 |
| Platform plan | Phase 4 output | Phase 4 | Phases 5-7 |
| Content pillars | Phase 5 output | Phase 5 | Phases 6-7 |
| Thought leadership roadmap | Phase 6 output | Phase 6 | Phase 7 |
| Complete strategy document | Phase 7 output | Phase 7 | AC review and execution |

## References

- **[Positioning](references/positioning.md)** -- Unique positioning frameworks, audience definition, messaging, competitive differentiation
- **[Platform Strategy](references/platform-strategy.md)** -- Platform-by-platform guide with audience, format, cadence, and growth tactics
- **[Thought Leadership](references/thought-leadership.md)** -- Content pillars, speaking, publishing, community engagement strategies
