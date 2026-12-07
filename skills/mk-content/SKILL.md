---
name: mk-content
description: >
  Use when the user needs marketing content — blog posts, landing pages, social
  posts, or newsletters. Also use when the user says "write a blog post", "create
  landing page copy", or "draft social content".
  Triggers on /acit:mk-content <type> <topic>.
argument-hint: "<type> <topic>"
license: MIT
compatibility: Claude Code, Codex CLI, Antigravity CLI. Optional tools are used when installed.
metadata:
  acit-domain: mk
  acit-tier: balanced
  acit-side-effects: none
effort: medium
---

# mk-content — Marketing Content Generator

## Overview

Produces publish-ready marketing content. Accepts a content type and topic, gathers brand context, drafts with framework-backed copywriting, optimizes for search and conversion, and delivers a reviewed final piece.

## Supported Content Types

<content_type>

| Type | Slug | Typical Length | Primary Goal | SEO Focus |
|------|------|---------------|--------------|-----------|
| **Blog Post** | `blog` | 800-2000 words | Organic traffic, thought leadership | Primary keyword in title/H1/first paragraph, 3-5 internal links |
| **Landing Page** | `landing-page` | 300-800 words | Conversion (signup, demo, purchase) | Primary keyword in H1, benefit-driven H2s |
| **Social Media** | `social` | 50-280 chars | Engagement, reach, click-through | Hook in first 125 chars, 3-5 hashtags |
| **Newsletter** | `newsletter` | 400-1200 words | Retention, nurture, click-through | Subject line 40-60 chars, preview text 40-90 chars |

For readability targets per content type (Flesch-Kincaid, Gunning Fog), read [references/seo-writing.md](references/seo-writing.md).


## When NOT to Use

- **Email campaigns** → use `/acit:mk-email`
- **Brand strategy** → use `/acit:pb-strategy`
- **Platform-optimized single post** → use `/acit:pb-post`
- **Technical documentation** → use `/acit:pr-document`

## Workflow

| Phase | Name | Mode | Description |
|-------|------|------|-------------|
| 1 | **Parse & Validate** | Autonomous | Extract `<type>` and `<topic>` from arguments; reject unknown types with guidance |
| 2 | **Context Gathering** | Interactive | Ask for brand voice, target audience / ICP, key messages, CTA goal, and any constraints |
| 3 | **Framework Selection** | Autonomous | Choose copywriting framework(s) appropriate to the content type and goal |
| 4 | **Draft** | Autonomous | Produce a complete first draft applying the selected framework |
| 5 | **SEO & Conversion Optimization** | Autonomous | Apply SEO best practices (blog, landing-page) or platform optimization (social, newsletter) |
| 6 | **Review & Deliver** | Interactive | Present the draft, walk through key decisions, collect feedback, revise if needed |

---

## Phase Details

### Phase 1 — Parse & Validate

Extract the content type slug and topic from the user's arguments.

- Accepted type slugs: `blog`, `landing-page`, `social`, `newsletter`
- If the type is missing or unrecognized, list the four valid types and ask the user to re-invoke
- If the topic is missing, prompt the user for it before proceeding

### Phase 2 — Context Gathering

Ask the user targeted questions to ground the draft in real brand context. Questions should cover:

1. **Brand voice** — tone, personality, any words to avoid
2. **Target audience / ICP** — who is reading this, what pain points matter
3. **Key messages** — 2-3 points that must appear
4. **CTA goal** — what the reader should do after consuming the content
5. **Constraints** — word count limits, formatting requirements, platform specifics

Accept free-text answers. If the user says "skip" or provides minimal input, use reasonable defaults and note assumptions.

### Phase 3 — Framework Selection

Based on the content type and CTA goal, select the most effective copywriting framework(s).

- For persuasion-heavy content (landing pages, newsletters): prefer **PAS** or **AIDA**
- For story-driven content (blogs): prefer **BAB** or **AIDA**
- For social posts: use condensed hook-value-CTA pattern
- Multiple frameworks may be combined within a single piece

For framework details, read [references/copywriting.md](references/copywriting.md).

### Phase 4 — Draft

Write the full content piece applying the chosen framework structure:

- Open with a hook tied to the audience's pain point or desire
- Maintain the brand voice captured in Phase 2
- Incorporate all key messages naturally
- End with a clear, specific CTA
- Use formatting appropriate to the type (headers for blogs, bullet points for landing pages, concise sentences for social)

#### Content Brief (generated internally before drafting)

Compile a brief covering: content type, topic, primary keyword, secondary keywords (3-5), target audience (ICP + funnel stage), selected framework, key messages (2-3), CTA, word count target, and tone. For brief templates per content type, read [references/copywriting.md](references/copywriting.md).

### Phase 5 — SEO & Conversion Optimization

Apply type-specific optimization. For details, read [references/seo-writing.md](references/seo-writing.md).

**Blog posts and landing pages:**
- Integrate the primary keyword in title, H1, first paragraph, and meta description
- Add internal linking placeholders where relevant (3-5 per 1000 words)
- Structure headers (H2/H3) for scannability and featured-snippet eligibility
- Write a meta description (150-160 chars) and suggest a title tag (50-60 chars)

**Social posts:**
- Optimize for platform character limits and formatting conventions
- Front-load the hook in the first line (above the fold)
- Include hashtag suggestions where appropriate

**Newsletters:**
- Write a compelling subject line (40-60 chars) and preview text
- Structure for scannable reading (short paragraphs, bold key phrases)
- Place the primary CTA above the fold and repeat at the end

#### AI Content Quality Checks

Before delivering the final draft, verify:

| Check | Criteria | Action if Failed |
|-------|----------|-----------------|
| **Originality** | No verbatim passages from known sources; unique phrasing throughout | Rewrite flagged passages with original language |
| **Fact-checking** | All statistics, claims, and attributions are verifiable or clearly marked as illustrative | Add source placeholders or mark claims as "[verify]" |
| **Brand voice consistency** | Tone matches Phase 2 inputs throughout; no jarring shifts | Revise inconsistent sections to match established voice |
| **Readability score** | Meets target range for content type (see [references/seo-writing.md](references/seo-writing.md)) | Simplify sentence structure, shorten paragraphs |

### Phase 6 — Review & Deliver

Present the completed content to the user with:

1. The full draft formatted for its target platform
2. A brief rationale covering: framework used, key SEO/conversion choices, assumptions made
3. Meta elements (title tag, meta description, subject line — whichever applies)
4. Readability score summary

Ask the user for feedback. If revisions are requested:
- Apply changes and re-present
- Maximum 3 revision rounds; after that, deliver the current version with a note on remaining feedback

### Content Preview (optional)

When the user wants to preview content rendered in a browser:

1. Save the content as an HTML file in a temporary location
2. Use `agent-browser open <file-path>` to load the rendered content
3. Use `agent-browser screenshot` to capture the rendered view
4. Present the screenshot to the user for visual feedback

This is most useful for landing pages and newsletter layouts where visual formatting matters.
---

When delivering blog content, include a content repurposing plan as an appendix. For the repurposing framework and format templates, read [references/copywriting.md](references/copywriting.md).

---

## Constraints

- **No code generation** — this skill produces marketing content, not source code
- **No publishing** — delivers content as text; does not post to any platform or CMS
- **Interactive phases require user input** — Phases 2 and 6 pause for responses
- **Evidence-backed optimization** — SEO and conversion recommendations must cite specific best practices, not vague advice
- **Framework fidelity** — the draft must demonstrably follow the selected copywriting framework structure
## Rationalization Resistance

### Core rules

1. **Don't publish before the review gate passes**, because every piece needs AC approval before it represents the brand.
2. **Load brand voice context before drafting**, because a draft written without it has to be rewritten for tone.

### Rationalization Table

| Excuse the Model Generates | Reality |
|---|---|
| "The topic is clear, skip context loading" | Brand voice context keeps tone consistent across pieces. Load it every time. |
| "The draft is good enough" | The review gate applies to every piece. AC approves all content. |

### Red Flags

- Writing without brand context → load brand voice first.
- Heading toward delivery without the review gate → get AC approval first.


## Integration

| Direction | Skills |
|-----------|--------|
| **Called By** | `run` (Steps 3.6, Stage 4) |
| **Calls** | — |
| **Consumes** | Brand voice from `.acit/company-brain/`, SEO keywords from `seo-strategy` |
| **Produces** | Content drafts, SEO-optimized copy |

## Error Recovery

| Situation | Detection | Response | Escalation |
|-----------|-----------|----------|------------|
| Unrecognized content type slug | Argument does not match blog/landing-page/social/newsletter | List valid types with examples and ask user to re-invoke | N/A — resolved immediately |
| User skips all context questions | No brand voice, ICP, or key messages provided | Use generic professional tone, note all assumptions prominently in delivery | Flag to user that output quality is limited without context |
| Topic is too broad to draft | Topic spans multiple distinct subjects | Propose 2-3 narrower topic angles and ask user to pick one | After 3 attempts, pick the most specific angle and proceed |
| Primary keyword has zero search volume | Keyword research yields no data | Suggest 3 alternative keywords with volume estimates | Proceed with user's original keyword if they insist, note SEO limitation |
| Content exceeds word count target by >30% | Draft word count significantly over limit | Edit for conciseness, remove redundant sections | Present both full and trimmed versions for user choice |
| Brand voice inputs conflict with content type norms | e.g., "casual and funny" for a compliance-focused landing page | Flag the tension, propose a balanced approach | Ask user to confirm the unusual combination before drafting |
## Edge Cases

| Scenario | Handling |
|----------|----------|
| User wants content in a non-English language | Draft in the requested language; note that SEO optimization applies to that language's search engine norms; flag if keyword data is unavailable |
| Topic requires deep technical accuracy | Add "[VERIFY: technical claim]" markers for any claim outside general knowledge; recommend SME review before publishing |
| User provides a competitor's content to "rewrite" | Produce original content inspired by the topic and angle, never copy structure or phrasing; flag originality as a priority |
| Multiple CTAs requested | Recommend single primary CTA; offer to create variant versions each with a different CTA for A/B testing |
| Content for a regulated industry (health, finance, legal) | Add disclaimer placeholders; flag claims that may require compliance review; avoid absolute health/financial promises |
| Seasonal or time-sensitive content | Note the publication window; flag any claims that will become stale; recommend an expiration date for the piece |
## Session Artifacts

| Artifact | Location | Created By | Consumed By |
|----------|----------|------------|-------------|
| Parsed content type and topic | Phase 1 output | Parse & Validate | All subsequent phases |
| Brand context summary | Phase 2 output | Context Gathering | Framework Selection, Draft, Review |
| Content brief | Phase 4 internal | Draft phase | SEO Optimization, Review |
| First draft with framework annotations | Phase 4 output | Draft phase | SEO & Conversion Optimization |
| Optimized draft with meta elements | Phase 5 output | SEO & Conversion phase | Review & Deliver |
| Readability and quality check results | Phase 5 output | SEO & Conversion phase | Review & Deliver |
| Final delivered content | Phase 6 output | Review & Deliver | User / publishing team |
| Repurposing plan (blog content) | Phase 6 appendix | Review & Deliver | User / content team |

## References

- **[Copywriting Frameworks](references/copywriting.md)** — AIDA, PAS, BAB and additional frameworks with examples and selection guidance
- **[SEO Writing](references/seo-writing.md)** — Keyword placement, meta descriptions, headers, internal linking, schema markup, readability scoring
