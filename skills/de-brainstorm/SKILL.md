---
name: de-brainstorm
description: >
  Use when the user wants to gather requirements for a feature, needs interactive
  discovery with codebase analysis, or wants to brainstorm what to build before
  implementing. Also use when the user says "what should we build", "let's plan
  this feature", "I have an idea for", or needs requirements before /acit:de-implement.
  Triggers on /acit:de-brainstorm <topic>.
argument-hint: "<topic>"
license: MIT
compatibility: Claude Code, Codex CLI, Antigravity CLI. Optional tools are used when installed.
metadata:
  acit-domain: de
  acit-tier: balanced
  acit-side-effects: none
effort: medium
---

# de-brainstorm — Interactive Requirements Gathering

## Overview

Interactive requirements brainstorming that discovers what to build through codebase analysis and structured questioning. Produces a complete requirements spec for `/acit:de-implement`.

## Operating Mode: Read-Only Analysis

This skill exists to gather requirements, not to implement them. The brainstorming process produces a complete specification that `/acit:de-implement` later turns into code. If this skill were to also modify code, its analysis would be biased toward a premature solution rather than exploring the full design space.

This means: read and analyze existing code, search the codebase, research best practices, ask questions, and create requirement documents in `.acit/requirements/`. Do not write, edit, or create source code files — that is `/acit:de-implement`'s job.

---

## When NOT to Use

- **Requirements already exist** → use `/acit:de-implement` directly (don't re-brainstorm)
- **Problem framing for stakeholders** → use `/acit:pm-discovery` (brainstorm is dev-focused)
- **Feature specification** → use `/acit:pm-spec` (brainstorm discovers; spec formalizes)
- **Code review or debugging** → use `/acit:de-review` or `/acit:de-debug`
- **Quick task that doesn't need requirements** → use `/acit:triage`

## Quick Start

```
/brainstorm <description>
```

## Workflow

| Phase | Name | Mode | Description |
|-------|------|------|-------------|
| 1 | **Setup** | Autonomous | Create session directory, consult knowledge base for prior learnings, save initial request, initialize metadata |
| 2 | **Discovery** | Interactive | 5-7 dynamically generated questions, one at a time, with numbered options |
| 3 | **Analysis** | Autonomous | Read-only codebase exploration; reuses existing codebase map or produces one for future use |
| 4 | **Expert Questions** | Interactive | 5-7 questions grounded in Phase 3 findings, referencing actual files and symbols |
| 5 | **Requirements** | Autonomous | Synthesize all phases into spec with skill recommendation + spec review gate |

## Workflow Protocol

This skill must behave as a guided requirements workflow, not a one-shot spec generator.

- Announce phase transitions using [../shared-references/workflow-protocol.md](../shared-references/workflow-protocol.md).
- Phase 2 and Phase 4 are hard pauses. Ask one question at a time and do not continue without AC input.
- After Phase 3, summarize what the analysis found before asking expert questions.
- Before Phase 5, state whether any blocking ambiguities remain.
- End with `Recommended next:` so the AC knows whether to move to `/acit:pm-spec` or `/acit:de-implement`.

## Session Output

All files written to `.acit/requirements/YYYYMMDD-HHMMSS-slug/`:

| File | Phase | Content |
|------|-------|---------|
| `metadata.json` | 1-5 | Session tracking, progress, recommended skill |
| `01-initial-request.md` | 1 | User's original request verbatim |
| `02-discovery-questions.md` | 2 | Dynamically generated questions with options |
| `03-discovery-answers.md` | 2 | User responses + key themes synthesis |
| `04-analysis.md` | 3 | Codebase findings, architecture, patterns, constraints |
| `05-expert-questions.md` | 4 | Code-grounded questions with options + "Why this matters" |
| `06-expert-answers.md` | 4 | User responses + design decisions table |
| `07-requirements.md` | 5 | Complete spec with implementation strategy, acceptance criteria, checklist |

## Question Design

Questions are **dynamically generated** — not hardcoded. Each question has:

- 2-5 numbered options
- One option marked `[default — brief reason]`
- "Other (please specify)" option
- For expert questions: "Why this matters" section citing analysis findings

### Archetype-Aware Discovery Packs

When the request has a detected archetype (from the Execution Plan's Scope section, upstream initiative brief, or the request description), supplement the standard discovery dimensions with archetype-specific dimensions from [../shared-references/intake-contract.md](../shared-references/intake-contract.md).

For example:
- **Website / frontend** → ask about design assets, visual style, SEO goals, content scope, audience, and technical targets (responsiveness, accessibility, performance)
- **Backend / API** → ask about interface consumers, compatibility constraints, data model changes, SLA expectations, migration/rollback
- **App / SaaS** → ask about user roles, primary workflows, onboarding, integrations, instrumentation

For **brownfield refactors** (existing codebase being improved), Phase 2 discovery must include: what must be **preserved** vs what can **change**. This prevents scope creep where "refactor" quietly becomes "rebuild."

### Readiness Gate Before Requirements Synthesis

Before Phase 5 synthesizes `07-requirements.md`, verify that no **blocking ambiguities** remain — unanswered questions whose answers would materially change the requirements (see [../shared-references/intake-contract.md](../shared-references/intake-contract.md) for definition). If blocking ambiguities exist, present them to the AC before finalizing. Do not synthesize requirements with unresolved critical questions.

**UX rules:**
- One question at a time
- Accept numbered responses or free text
- Show progress summaries every 2-3 questions
- Support revisions: "back", "change Q2", "restart"
- Adapt follow-ups based on previous answers

### Phase Interaction Model

<phase type="interactive">
Phases 2 (Discovery) and 4 (Expert Questions) require user participation. Questions are presented one at a time with numbered options.
</phase>

<phase type="autonomous">
Phases 1 (Setup), 3 (Analysis), and 5 (Requirements) run without user input. Phase 3 performs read-only codebase analysis.
</phase>

### Brownfield vs Greenfield Detection

During Phase 3 Analysis, detect the project context:

| Signal | Classification | Impact on Questions |
|--------|---------------|-------------------|
| Existing codebase with >50 files | **Brownfield** | Phase 4 asks about integration points, migration strategy, backward compatibility |
| Empty or minimal project | **Greenfield** | Phase 4 focuses on technology choices, architecture patterns, conventions to establish |
| Mixed (new module in existing project) | **Hybrid** | Phase 4 asks about both: how new module integrates with existing code AND new decisions |

For brownfield projects, Phase 3 must identify:
- Existing patterns and conventions to follow
- Integration boundaries with existing code
- Technical debt that affects the new feature
- Test infrastructure and CI patterns to reuse
## Analysis Tools

Phase 3 uses Grep/Read, codegraph (when the repo has a `.codegraph/` index), Serena, and optionally Context7 and the built-in web search (WebSearch / WebFetch) for external research — see [Phases](references/phases.md#phase-3-codebase-analysis-autonomous) for the full tool execution order and rules.

## Skill Detection

Phase 5 analyzes the request context to recommend an implementation skill for `/acit:de-implement`. The recommendation is saved in `07-requirements.md` under "Implementation Strategy" and in `metadata.json` as `recommendedSkill`. The user can override before running `/acit:de-implement`.

At the end of Phase 5, always show a completion summary using the format in [references/phases.md](references/phases.md) and conclude with:

```text
Recommended next:
1. /acit:pm-spec <feature> — formalize the requirements into a product-owned spec
2. /acit:de-implement <slug> — implement directly from the requirement session
```

## Constraints

- **Ask rather than assume** — if the AC's request is vague or has multiple interpretations, ask for clarification before proceeding, because a silently picked default becomes a wrong requirement. Present options instead of choosing for the AC.
- **Locate `.acit/` workspace** — verify an active `.acit/outcomes/<slug>/` workspace exists for this work. If not, ask the AC which outcome this brainstorm belongs to. Log the brainstorm session in the outcome's `tasks.md`.
- **Read-only for source code** — never modifies project source files
- **Writes only to `.acit/requirements/`** — session files and `_current-requirement`
- **Interactive** — Phases 2 and 4 require user participation; Phases 1, 3, and 5 are autonomous
- **Progress tracked via `metadata.json`** in the session directory
- **Brain sync** — after brainstorm completes, update the relevant `.acit/outcomes/<slug>/tasks.md` and `orchestrator-state.md` to reflect that brainstorm was completed for this feature.
- **Workflow close-out required** — always tell the AC what the next command is after requirements are generated
## Rationalization Resistance

### Core rules

1. **Leave code unmodified**, because this skill only gathers requirements; implementation belongs to `/acit:de-implement`.
2. **Run the codebase analysis phase every time**, because even greenfield projects have existing patterns to understand.

### Rationalization Table

| Excuse the Model Generates | Reality |
|---|---|
| "I can see the obvious implementation, let me just code it" | Read-only. This skill gathers requirements; implementation comes later. |
| "The codebase is small, no need to analyze" | Analyze anyway. Small codebases have conventions worth respecting. |
| "The AC answered enough questions" | Complete all phases. Partial requirements lead to partial implementations. |

### Red Flags

- About to write or modify a code file → stop; this skill is read-only.
- Generating requirements without AC input → stop; requirements come from the discovery dialogue.

## Integration

| Direction | Skills |
|-----------|--------|
| **Called By** | `run` (Steps 2.4, 3.1), user directly |
| **Calls** | — (uses codebase analysis tools, no sub-agents) |
| **Consumes** | Codebase (read-only), `.acit/outcomes/<slug>/outcome.md` |
| **Produces** | `.acit/requirements/<session-id>/07-requirements.md`, `metadata.json` |

## Error Recovery

| Situation | Detection | Response | Escalation |
|-----------|-----------|----------|------------|
| Codebase too large for Phase 3 analysis | Analysis exceeds tool limits | Focus analysis on directories most relevant to the topic; use codebase map if exists | Note analysis was partial; recommend follow-up analysis during implementation |
| User gives very brief answers | Multiple 1-2 word responses | Adapt: provide more context with each question; offer detailed defaults | After 3 brief answers, summarize understanding and ask "Is this right?" |
| No codebase exists (pure greenfield) | Phase 3 finds empty project | Skip codebase analysis; focus Phase 4 on technology/architecture decisions | N/A — valid scenario |
| Knowledge base consultation fails | `.acit/knowledge/` doesn't exist or is empty | Proceed without prior learnings; note in metadata | N/A — first-time use is normal |
| User wants to restart mid-session | User says "restart" or "start over" | Preserve previous session; create new session directory | N/A |
## Edge Cases

| Scenario | Handling |
|----------|----------|
| Topic is a bug fix, not a feature | Adjust questions toward debugging context: reproduction steps, expected behavior, recent changes |
| Topic spans multiple features | Break into separate brainstorm sessions; recommend running `/brainstorm` once per feature |
| User already has detailed requirements | Shorten Phase 2; focus Phase 4 on codebase-grounded validation of existing requirements |
| Codebase uses unfamiliar framework | Phase 3 uses Context7 to research framework patterns before Phase 4 questions |
## Session Artifacts

| Artifact | Location | Created By | Consumed By |
|----------|----------|------------|-------------|
| `metadata.json` | `.acit/requirements/<session>/` | This skill | de-implement, de-continue-implement |
| `07-requirements.md` | `.acit/requirements/<session>/` | This skill (Phase 5) | de-implement, de-review, qa-test |
| `04-analysis.md` | `.acit/requirements/<session>/` | This skill (Phase 3) | de-implement (brownfield context) |
| `_current-requirement` | `.acit/requirements/` | This skill | de-review (locates active spec) |

## References

- **[Phases](references/phases.md)** — Detailed execution guide for all 5 phases, UX rules, error recovery
- **[Templates](references/templates.md)** — File structure and templates for all session output files
- **[Workflow Protocol](../shared-references/workflow-protocol.md)** — Canonical phase transition, pause, and completion output contract
