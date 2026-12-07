---
name: pr-document
description: >
  Use when the user needs to create or update documentation — SOPs, runbooks,
  tutorials, or knowledge base articles. Also use when the user says "write docs",
  "document this process", or "create a runbook".
  Triggers on /acit:pr-document <subject>.
argument-hint: "<subject>"
license: MIT
compatibility: Claude Code, Codex CLI, Antigravity CLI. Optional tools are used when installed.
metadata:
  acit-domain: pr
  acit-tier: balanced
  acit-side-effects: none
effort: medium
---

# pr-document — Documentation Authoring


## Overview

Create structured, high-quality documentation by gathering context from the codebase, existing docs, and the user, then producing documentation that follows established frameworks and templates.

## Quick Start

```
/acit:pr-document <subject>
```

Where `<subject>` describes what to document (e.g., `deployment process`, `authentication flow`, `incident response`).


## When NOT to Use

- **Marketing content** → use `/acit:mk-content`
- **Code review** → use `/acit:de-review`
- **Process mapping** → use `/acit:pr-map`

## Workflow

| Phase | Name | Mode | Description |
|-------|------|------|-------------|
| 1 | **Identify** | Autonomous | Analyze subject, scan codebase and existing docs, determine documentation type |
| 2 | **Propose Criteria** | Interactive | Present documentation type, outline, and acceptance criteria to AC for approval |
| 3 | **Gather** | Autonomous | Collect information from code, configs, existing docs, and related files |
| 4 | **Write** | Autonomous | Draft documentation following the appropriate template and standards |
| 5 | **Review** | Interactive | Present draft to AC for feedback, iterate until accepted |

## Phase Details

### Phase 1: Identify Documentation Need

Analyze the subject to determine:

1. **Documentation type** — Which category fits best (classified by Diataxis framework):

<doc_type>

   - **SOP** (Standard Operating Procedure) — Repeatable process with defined steps. Diataxis: **how-to** (task-oriented)
   - **Runbook** — Operational procedure for incidents, deployments, maintenance. Diataxis: **how-to** (task-oriented)
   - **Knowledge Base** — Conceptual explanation of a system, feature, or architecture. Diataxis: **explanation** (understanding-oriented)
   - **Tutorial** — Learning-oriented, step-by-step walkthrough for newcomers. Diataxis: **tutorial** (learning-oriented)
   - **How-to** — Task-oriented guide for achieving a specific goal. Diataxis: **how-to** (task-oriented)
   - **Explanation** — Understanding-oriented discussion of concepts and design decisions. Diataxis: **explanation** (understanding-oriented)
   - **Reference** — Information-oriented technical description (API, config, schema). Diataxis: **reference** (information-oriented)
   - **API Reference** — OpenAPI/Swagger for REST, AsyncAPI for event-driven, gRPC proto documentation. Diataxis: **reference** (information-oriented)

</doc_type>

2. **Scope** — What the document covers and what it explicitly excludes
3. **Audience** — Who will read this (developers, ops, new hires, end users)
4. **Developer journey stage** — Where in the developer journey this fits:
   - **Onboarding** — "first 5 minutes" experience, getting started
   - **Productive** — daily workflows, common tasks
   - **Advanced** — deep dives, architecture, extending the system
5. **Existing material** — Search for related docs, comments, READMEs, and code

Use `Grep`, `Glob`, and `Read` to scan the codebase for relevant context. Check for existing documentation in `docs/`, `README.md`, inline comments, and configuration files. For documentation-as-code projects, also check for auto-generated docs (e.g., from JSDoc, Sphinx, Swagger).
### Phase 2: Propose Acceptance Criteria

Present to the AC:

1. **Recommended documentation type** with rationale and Diataxis classification
2. **Proposed outline** — section headers and brief descriptions
3. **Acceptance criteria** — what "done" looks like:
   - Required sections present
   - Accuracy verified against code
   - Appropriate level of detail for audience
   - Follows project conventions
4. **Target location** — where the document will live in the project
5. **Documentation quality targets** — freshness, coverage, findability

Wait for AC approval before proceeding. Incorporate any adjustments to type, scope, or outline.

### Phase 3: Gather Information

With approved criteria, collect all material needed:

- Read source code for the systems being documented
- Extract configuration details, environment variables, dependencies
- Identify error paths, edge cases, and prerequisites
- Note any gaps where AC input will be needed during writing
- For API docs, extract endpoint definitions, request/response schemas, error codes

For documentation standards, templates, and API documentation guidelines, read [references/documentation-standards.md](references/documentation-standards.md).

### Phase 4: Write Documentation

Draft the document using the appropriate template from the standards reference. Follow these principles:

- **Lead with purpose** — first paragraph states what the document helps the reader accomplish
- **Be concrete** — use actual values, real paths, and working examples from the codebase
- **Prefer examples over explanations** — show, then explain
- **Mark unknowns** — use `[TODO: ...]` for anything requiring AC input rather than guessing
- **Keep sections focused** — one concept per section, use cross-references for related topics
- **Documentation-as-code** — write docs alongside source, use version control, enable automated generation where possible

Keep the document as long as the reader needs to act on it and no longer: leave out filler sections and don't repeat summaries across sections.

### Phase 5: Review

Present the complete draft to the AC:

1. Show the full document
2. Highlight any `[TODO: ...]` items needing input
3. Note any deviations from the approved outline and why
4. Request feedback

Iterate on feedback. Max 3 revision cycles — if still unresolved, escalate specific concerns to the AC for a decision.

## Output

Documentation is written to the location agreed upon in Phase 2. Common locations:

- `docs/<subject>.md` — general documentation
- `docs/runbooks/<name>.md` — operational runbooks
- `docs/sops/<name>.md` — standard operating procedures
- `docs/tutorials/<name>.md` — tutorials and walkthroughs
- `docs/api/<name>.md` — API reference documentation
## Constraints

- **Evidence-based** — all technical claims must be verified against the codebase
- **AC gate** — Phase 2 approval required before writing; Phase 5 approval required before finalizing
- **No fabrication** — mark unknowns with `[TODO: ...]` instead of guessing
- **Max 3 revision cycles** in Phase 5 before escalating
- **Follows project conventions** — match existing documentation style if present
- **Single Diataxis mode** — one document serves one purpose; split if multiple modes are needed
- **Documentation-as-code** — docs live alongside source and are version-controlled
## Rationalization Resistance

### Core rules

1. Gather information from the source before writing documentation, because documentation written from memory drifts from reality.
2. Run the review phase for every document, because the AC confirms accuracy before others rely on it.

### Rationalization Table

| Excuse the Model Generates | Reality |
|---|---|
| "I know enough to write the docs" | Gather information from the source. Memory drifts. |
| "It's just internal docs, skip review" | All docs need AC approval. |

### Red Flags

- "If you find yourself writing without source information, stop." → Gather first.
- "If you find yourself skipping review, stop." → AC approves all documentation.


## Integration

| Direction | Skills |
|-----------|--------|
| **Called By** | User directly |
| **Calls** | — |
| **Consumes** | Codebase, process context |
| **Produces** | Documentation files |

## Error Recovery

| Situation | Detection | Response | Escalation |
|-----------|-----------|----------|------------|
| No existing docs found for subject | `Grep`/`Glob` return empty results | Ask AC to describe the system verbally; build doc from scratch | If AC cannot describe, flag as undocumented system |
| Codebase contradicts existing docs | Code behavior differs from documented behavior | Trust the code; mark doc discrepancy with `[STALE: ...]` | Present both versions to AC for resolution |
| Subject spans multiple Diataxis modes | Outline mixes tutorial steps with reference tables | Split into separate documents with cross-links | Ask AC which mode to prioritize if split is unclear |
| AC rejects outline after 2 iterations | Repeated revision requests in Phase 2 | Ask AC for an example of a document they consider good | Escalate to broader team for documentation standards alignment |
| Cannot verify technical claims | Source code is obfuscated, external, or inaccessible | Mark with `[UNVERIFIED: ...]` and note why | Ask AC for access or alternative verification source |
| Document exceeds reasonable length | Draft grows beyond 500 lines | Split into sub-documents with a hub page linking them | Ask AC to prioritize which sections to keep in main doc |
## Edge Cases

| Scenario | Handling |
|----------|----------|
| Subject is a third-party service with no codebase presence | Document integration points and configuration only; link to vendor docs for internals |
| Multiple conflicting implementations exist | Document the canonical/intended implementation; note alternatives in a "Variants" section |
| System is actively being rewritten | Document current state with `[MIGRATION: ...]` markers; note planned changes in a separate section |
| Audience spans skill levels (new hire to senior) | Use progressive complexity: quick start first, then detailed sections; use collapsible sections if format supports it |
| Documentation must be auto-generated from code | Provide annotated source code templates (JSDoc, docstrings) rather than standalone docs |
| Subject has security-sensitive details | Omit secrets/credentials; use placeholder values; add security review note |
## Session Artifacts

| Artifact | Location | Created By | Consumed By |
|----------|----------|------------|-------------|
| Documentation type analysis | Phase 1 output | Identify phase | Propose Criteria phase |
| Accepted outline + criteria | Phase 2 output | AC approval | Gather + Write phases |
| Source material inventory | Phase 3 output | Gather phase | Write phase |
| Draft document | Phase 4 output | Write phase | Review phase |
| Final document | Agreed location | Review phase | Project consumers |
| TODO/gap list | Inline in draft | Write phase | AC for resolution |

## References

- **[Documentation Standards](references/documentation-standards.md)** — Templates for SOP, runbook, knowledge base, API docs; Diataxis framework guide; documentation quality metrics; content templates
