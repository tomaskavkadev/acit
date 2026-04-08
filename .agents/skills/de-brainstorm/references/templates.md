# Brainstorm Session File Templates

All files are created under `.acit/requirements/YYYYMMDD-HHMMSS-slug/`.

## Session File Structure

```
.acit/requirements/YYYYMMDD-HHMMSS-slug/
  metadata.json
  01-initial-request.md
  02-discovery-questions.md
  03-discovery-answers.md
  04-analysis.md
  05-expert-questions.md
  06-expert-answers.md
  07-requirements.md
```

## metadata.json

```json
{
  "id": "<slug>",
  "slug": "<slug>",
  "session_id": "YYYYMMDD-HHMMSS-slug",
  "topic": "<user-provided topic>",
  "originalRequest": "<verbatim user request>",
  "status": "active",
  "phase": "setup",
  "created_at": "<ISO 8601 timestamp>",
  "completed_at": null,
  "progress": {
    "discovery": { "generated": false, "answered": 0, "total": 0 },
    "analysis": { "status": "pending" },
    "expert": { "generated": false, "answered": 0, "total": 0 }
  },
  "contextFiles": [],
  "relatedFeatures": [],
  "recommendedSkill": null,
  "skillRationale": null,
  "files": {
    "initial_request": "01-initial-request.md",
    "discovery_questions": "02-discovery-questions.md",
    "discovery_answers": "03-discovery-answers.md",
    "analysis": "04-analysis.md",
    "expert_questions": "05-expert-questions.md",
    "expert_answers": "06-expert-answers.md",
    "requirements": "07-requirements.md"
  }
}
```

### Status values

| Status | Meaning |
|--------|---------|
| `active` | Session in progress |
| `completed` | All phases done, ready for implementation |
| `abandoned` | User stopped mid-session |
| `implementing` | Set by `de-implement` when work begins (adds `implementation_progress`) |
| `done` | Set by `de-implement` when implementation completes |

### Phase values

Update `phase` as work progresses: `"setup"` → `"discovery"` → `"analysis"` → `"expert"` → `"requirements"` → `"completed"`.

## 01-initial-request.md

```markdown
# Initial Request

**Date:** <YYYY-MM-DD HH:MM>
**Request:** <user's original request, verbatim>
```

Captured immediately on `/brainstorm` invocation. Preserves the exact phrasing for traceability.

## 02-discovery-questions.md

```markdown
# Discovery Questions — <topic>

Session: `<session_id>`
Generated: <YYYY-MM-DD>

## Q1: <Question Title>

<Question text that makes sense for THIS request>

1. <Option 1> [default — <brief reason>]
2. <Option 2>
3. <Option 3>
4. Other (please specify)

## Q2: <Question Title>

<Question text>

1. <Option 1>
2. <Option 2> [default — <brief reason>]
3. Other (please specify)

<!-- 5-7 questions total, dynamically generated -->
```

Questions are generated dynamically using sequential thinking based on the user's request. Each question has 2-5 numbered options with one marked `[default — reason]`.

## 03-discovery-answers.md

```markdown
# Discovery Answers — <topic>

Session: `<session_id>`
Date: <YYYY-MM-DD>

## Q1: <Question Title>

**Selected:** <option number or "Other">
**Answer:** <full answer text>

## Q2: <Question Title>

**Selected:** <option number>
**Answer:** <full answer text>

<!-- Repeat for all questions -->

## Key Themes

- <theme 1>
- <theme 2>
- <theme 3>
```

"Key Themes" is synthesized after all questions are answered.

## 04-analysis.md

```markdown
# Codebase Analysis — <topic>

Session: `<session_id>`
Date: <YYYY-MM-DD>

## Analysis Summary

<2-3 paragraph executive summary of findings>

## Architecture Overview

<High-level structure — technology stack, patterns used>

## Similar Features Found

- `<file-path>` — <what it does, why similar>
- <Include code snippets showing patterns>

## Patterns to Follow

```<language>
// From <file-path>:<line-number>
<relevant code snippet>
```
<Explanation of pattern and why it's relevant>

## Files to Modify/Create

- `<path>` — <what changes needed>
- `<path>` — <what to add>

## Integration Points

<How this feature connects to existing code>

## Best Practices Research

<External best practices found via Context7/Perplexity>

## Technical Constraints

- <constraint or risk identified during analysis>
- <constraint or risk identified during analysis>
```

Omit any section that produced no relevant findings.

## 05-expert-questions.md

```markdown
# Expert Questions — <topic>

Session: `<session_id>`
Generated: <YYYY-MM-DD>

> These questions reference actual files and patterns found in Phase 3 analysis.

## Q1: <Question Title>

<Question text referencing actual findings>

1. <Option 1> [default — <reason citing analysis>]
2. <Option 2>
3. <Option 3>

**Why this matters:**
<Explanation based on Phase 3 findings — cite files, patterns discovered>

## Q2: <Question Title>

<Question text>

1. <Option 1>
2. <Option 2> [default — <reason>]

**Why this matters:**
<Explanation>

<!-- 5-7 questions total -->
```

## 06-expert-answers.md

```markdown
# Expert Answers — <topic>

Session: `<session_id>`
Date: <YYYY-MM-DD>

## Q1: <Question Title>

**Selected:** <option number or "Other">
**Answer:** <full answer text>

## Q2: <Question Title>

**Selected:** <option number>
**Answer:** <full answer text>

<!-- Repeat for all questions -->

## Design Decisions

| Decision | Rationale | Alternatives Considered |
|----------|-----------|------------------------|
| <decision> | <why> | <what else was considered> |
```

## 07-requirements.md

```markdown
# <Feature Name> — Requirements

Session: `<session_id>`
Created: <YYYY-MM-DD>
Status: draft

---

## Overview

<2-3 paragraph summary combining original request, discovery answers, analysis findings, and expert decisions>

---

## Implementation Strategy

### Recommended Skill

**Skill:** `<skill-name>`

**Rationale:**
This requirement involves <reason based on analysis>:
- Files to modify: <list from Phase 3>
- Task type: <feature/bugfix/refactor/documentation/optimization>
- Context: <brief explanation of why this skill fits>

**To implement:** Run `/acit:de-implement <slug>` which will automatically invoke the `<skill-name>` skill.
**Override:** Edit this section before running `/acit:de-implement` to use a different approach.

### Implementation Notes

- <key implementation consideration from analysis>
- <suggested approach or pattern to follow>
- <dependency or prerequisite to address first>

---

## Functional Requirements

### FR-1: <requirement title>

<description>

**Source:** Discovery Q<N> / Analysis / Expert Q<N>
**Priority:** Must-P1 / Must-P2 / Should / Could
**Artifacts:**
- `<file-path>` — <what this file contains>
- `<test-file-path>` — <tests for this FR>

### FR-2: <requirement title>

<description>

**Source:** <traceability>
**Priority:** <level>
**Artifacts:**
- `<file-path>` — <what this file contains>

<!-- Each FR must map to 1-3 atomic tasks. Split FRs covering 4+ tasks into sub-FRs (FR-2a, FR-2b). -->
<!-- Must-P1 = critical path (MVP). Must-P2 = important but engine functions without it. -->

---

## FR Dependency Graph

<!-- Show which FRs must be implemented before others, grouped into layers -->

```
Layer 0 (no dependencies):   FR-1 (loading), FR-5 (events)
Layer 1 (depends: Layer 0):  FR-2 (sequential), FR-4 (adapters)
Layer 2 (depends: Layer 1):  FR-3 (parallel), FR-6 (shell executor)
...
```

---

## Non-Functional Requirements

### NFR-1: <requirement title>

<description>

**Source:** <traceability>

---

## Technical Implementation

### Architecture Decision

<Based on expert Q&A — chosen approach with rationale>

### Files to Modify

- **`<file-path>`**
  - What to change: <description>
  - Pattern to follow: <reference to similar code>

- **`<file-path>`**
  - What to create: <description>

### Patterns to Follow

```<language>
// From <similar-feature-file>:<line-number>
<code snippet showing pattern to follow>
```
**Apply this pattern for:** <explanation>

### Similar Features for Reference

- **`<file-path>`** — <what it does similarly, line numbers>

---

## Testing Strategy

<Based on how similar features are tested>

- Unit tests: <approach based on codebase patterns>
- Integration tests: <if needed>
- Test files: <where to add tests>

---

## Edge Cases & Constraints

### Edge Cases to Handle

- <edge case from discovery/expert phases>

### Technical Constraints

- <constraint from codebase analysis>

### Security Considerations

- <if applicable>

---

## Out of Scope

- <explicitly excluded item>

<!-- Open Questions section intentionally omitted — all questions must be resolved in Phase 4.
     If questions remain, go back and ask the user before finalizing the spec. -->

---

## Acceptance Criteria

<!-- Each criterion must be testable with a single command or check. Split compound criteria. -->

- [ ] <Functional criterion from requirements>
- [ ] <Implementation criterion from expert decisions>
- [ ] <Integration criterion from analysis>
- [ ] <Testing criterion>

## Implementation Checklist

<!-- Grouped by dependency layer — not a flat list. Each layer shows which FRs it addresses. -->

### Layer 0: Foundation (no dependencies)

- [ ] <Scaffolding task> — FR setup
- [ ] <Types/schemas task> — FR-1

### Layer 1: Core (depends: Layer 0)

- [ ] <Core module task> — FR-2
- [ ] <Core module task> — FR-4

### Layer 2: Features (depends: Layer 1)

- [ ] <Feature task> — FR-3
- [ ] <Feature task> — FR-6

<!-- Continue for all layers. This feeds directly into /acit:de-implement task decomposition. -->

---

## Traceability Matrix

| Req ID | Discovery | Analysis | Expert QA |
|--------|-----------|----------|-----------|
| FR-1   | Q2        | Serena   | Q1        |
| FR-2   | Q4        | tldr     | —         |
| NFR-1  | —         | osgrep   | Q3        |

---

## References

- **Codebase Analysis:** `04-analysis.md`
- **Similar Features:** <file paths with what to learn>
- **Best Practices:** <links from research>
```

## _current-requirement

A plain text file at `.acit/requirements/_current-requirement` containing the folder name of the active session:

```
YYYYMMDD-HHMMSS-slug
```

Updated at Phase 1 setup. Cleared (file deleted) when session completes or is abandoned. Used by `/continue-implement` to quickly find the active session.
