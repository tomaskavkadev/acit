---
name: con-strategy
description: >
  Use when the user needs a content governance framework, content audit, tone-of-voice
  definition, editorial workflow, or content model design. Also use when the user says
  "define our content strategy", "audit existing content", or "create a style guide".
  Triggers on /acit:con-strategy <brand-or-product>.
argument-hint: "<brand-or-product>"
license: MIT
compatibility: Claude Code, Codex CLI, Antigravity CLI. Optional tools are used when installed.
metadata:
  acit-domain: con
  acit-tier: balanced
  acit-side-effects: none
effort: medium
---

# con-strategy — Content Strategy & Governance

## Overview

Establishes the content governance framework: content audit, content model design, tone-of-voice definition, editorial workflow, and content calendar framework. Operates at the governance level above tactical content creation — defines the system that `mk-content` and `con-copy` execute within.

## When NOT to Use

- **Go-to-market content plan** → use `/acit:mk-strategy` (channel strategy, not governance)
- **Write a blog post / marketing content** → use `/acit:mk-content` (content creation, not system design)
- **UX microcopy / CTA writing** → use `/acit:con-copy` (executes within this skill's governance)
- **CMS setup / migration** → use `/acit:cms-config` (technical CMS work, not strategy)
- **Brand positioning** → use `/acit:pb-strategy` (personal brand, not content system)

## Workflow

| Phase | Name | Mode | Description |
|-------|------|------|-------------|
| 1 | **Content Audit** | Autonomous | Inventory existing content, score quality and relevance |
| 2 | **Content Model** | Interactive | Define content types, taxonomies, relationships |
| 3 | **Tone & Voice** | Interactive | Establish voice attributes, tone matrix, usage examples |
| 4 | **Editorial Workflow** | Autonomous | Define creation/review/publish pipeline and roles |
| 5 | **Calendar Framework** | Autonomous | Cadence, themes, seasonal hooks, format mix |
| 6 | **Governance Document** | Interactive | AC approves content governance framework |

## Phase Details

### Phase 1 — Content Audit

1. Inventory all existing content assets (blog posts, landing pages, docs, social)
2. Score each asset on: relevance (still accurate?), quality (well-written?), performance (traffic/engagement?)
3. Classify: keep, update, consolidate, archive, delete
4. Identify content gaps — topics the audience needs but no content exists for
5. If no existing content (greenfield): note as such, skip to Phase 2

### Phase 2 — Content Model

Present to AC for interactive definition:

1. **Content types** — what kinds of content exist (article, guide, case study, changelog, doc, etc.)
2. **Taxonomies** — how content is categorized (topics, audience segments, funnel stages)
3. **Relationships** — how content connects (series, related content, prerequisite content)
4. **Metadata** — what metadata each type carries (author, publish date, category, tags, SEO fields)
5. **Lifecycle** — how content moves through states (draft → review → published → archived)

### Phase 3 — Tone & Voice

Establish brand voice through interactive session:

1. **Voice attributes** — 3-5 adjectives that define the brand voice (e.g., authoritative, approachable, concise)
2. **Tone matrix** — how tone shifts by context:

| Context | Tone Shift | Example |
|---------|-----------|---------|
| Marketing | More enthusiastic | "Transform how you build products" |
| Documentation | More precise | "Configure the API key in settings.json" |
| Error messages | More empathetic | "Something went wrong. Here's how to fix it." |
| Social media | More conversational | "Just shipped v2.0 — here's what's new" |

3. **Do / Don't examples** — concrete writing samples showing the voice in action
4. **Vocabulary guidelines** — preferred terms, banned terms, jargon policy

### Phase 4 — Editorial Workflow

Define the content production pipeline:

1. **Roles** — who creates, reviews, approves, publishes
2. **Workflow states** — draft → editorial review → approval → publish → archive
3. **Quality gates** — what must pass before content moves to next state
4. **Review criteria** — what reviewers check (accuracy, tone, SEO, accessibility)
5. **Turnaround times** — expected time at each stage

### Phase 5 — Calendar Framework

Design the content cadence structure:

1. **Publication frequency** — how often, per content type
2. **Theme rotation** — recurring themes or content pillars
3. **Seasonal hooks** — industry events, holidays, product milestones
4. **Format variety** — long-form, short-form, visual, interactive mix
5. **Repurposing rules** — how anchor content gets adapted for other channels

### Phase 6 — Governance Document

Present complete governance framework to AC:

- Content model with types and taxonomies
- Tone-of-voice guide with examples
- Editorial workflow with roles and gates
- Calendar framework with cadence rules
- Content audit results (if applicable)

## Workflow Protocol

- Announce each completed phase before starting the next one
- Phase 1 is skippable if no existing content (greenfield project)
- Phases 2, 3, 6 require AC interaction — never proceed without approval
- End with governance document and recommended next command(s)
- Reference [../shared-references/workflow-protocol.md](../shared-references/workflow-protocol.md)

## Constraints

1. **Governance, not creation** — this skill defines the system; it does not write content
2. **AC-gated voice** — tone-of-voice must be approved; never assume brand voice
3. **Audit before strategy** — if content exists, audit it before designing the system
4. **Concrete examples** — every voice/tone guideline must include do/don't examples
5. **No design decisions** — defer all visual/layout decisions to `ux-design` or `ds-system`
6. **Length follows the reader** — no filler sections and no repeated summaries; the document is as long as the AC needs to act on it.

## Rationalization Resistance

### Core rules

1. **Get explicit AC approval on voice attributes instead of assuming the brand voice**, because even a brand that "feels" casual is read differently by each writer.
2. **Define the content model, even for simple blogs**, because every content system has types and relationships.

### Rationalization Table

| Excuse the Model Generates | Reality |
|---|---|
| "We just need blog posts, no need for a content model" | Even blogs have types (tutorial, opinion, news) and taxonomies. |
| "The tone is obvious from the brand" | Obvious to whom? Different team members interpret tone differently. |
| "We can figure out the workflow later" | Undefined workflows lead to bottlenecks and inconsistent quality. |

### Red Flags

- Writing content instead of defining the system → redirect to `mk-content` or `con-copy`.
- Making visual design decisions → defer to `ux-design` or `ds-system`.

## Integration

| Direction | Skills |
|-----------|--------|
| **Called By** | `run`, `pipeline` |
| **Calls** | — |
| **Consumes** | `.acit/company-brain/brand/*`, `mk-strategy` channel plan |
| **Produces** | Content governance doc, content model, tone-of-voice guide, editorial workflow |

## Session Artifacts

| Artifact | Location | Created By | Consumed By |
|----------|----------|------------|-------------|
| Content governance doc | `.acit/outcomes/<slug>/content-governance.md` | Phase 6 | `con-copy`, `mk-content`, `cms-config` |
| Tone-of-voice guide | Embedded in governance doc | Phase 3 | `con-copy`, `mk-content`, `mk-email` |
| Content model | Embedded in governance doc | Phase 2 | `cms-config` |
| Content audit results | Embedded in governance doc | Phase 1 | AC, `mk-strategy` |

## References

- **[Workflow Protocol](../shared-references/workflow-protocol.md)** — Phase transition contracts and completion format
- **[Escalation Protocol](../shared-references/escalation-protocol.md)** — When to escalate to AC
