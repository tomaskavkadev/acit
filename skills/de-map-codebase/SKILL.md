---
name: de-map-codebase
description: >
  Use when the user needs to understand an existing codebase before working in it,
  wants architecture and pattern analysis of brownfield code, or needs a structured
  codebase context document for onboarding. Also use when the user says "map the codebase",
  "what patterns does this code use", "help me understand this project", "analyze this code",
  "what's the architecture", or "how is this project structured".
  Triggers on /acit:de-map-codebase [path].
disable-model-invocation: true
argument-hint: "[path]"
license: MIT
compatibility: Claude Code, Codex CLI, Antigravity CLI. Optional tools are used when installed.
metadata:
  acit-domain: de
  acit-tier: balanced
  acit-side-effects: none
effort: medium
---

# de-map-codebase — Brownfield Codebase Mapping

## Overview

Produces a structured understanding of an existing codebase — architecture, patterns, conventions, integration points, and concerns. The output serves as grounding context for brainstorming, implementation, or onboarding. Complements `de-architecture` which is greenfield-focused.

```
/acit:de-map-codebase [path]
```

Where `[path]` is an optional directory to scope the analysis (defaults to project root).

## When NOT to Use

- **Designing architecture for a new project** → use `/acit:de-architecture` (greenfield design with ADRs)
- **Already have a current codebase map** → check `.acit/codebase-maps/` first; refresh only if stale
- **Code review of a specific change** → use `/acit:de-review` (change-focused, not codebase-wide)
- **Quick status or progress check** → use `/acit:status` (no deep analysis needed)
- **Implementation** → use `/acit:de-implement` (mapping analyzes; implement builds)

## Workflow

| Phase | Name | Mode | Description |
|-------|------|------|-------------|
| 1 | **Scope** | Interactive | Determine analysis scope (full project or specific path) |
| 2 | **Structure** | Autonomous | Map directory layout, packages, entry points |
| 3 | **Patterns** | Autonomous | Identify architectural patterns, conventions, coding style |
| 4 | **Symbols** | Autonomous | Catalog key interfaces, classes, types, and their relationships |
| 5 | **Integration** | Autonomous | Find integration points, extension mechanisms, plugin patterns |
| 6 | **Concerns** | Autonomous | Note tech debt, anti-patterns, risks, undocumented assumptions |
| 7 | **Output** | Autonomous | Save structured analysis and present summary |

## Phase Details

### Phase 1 — Scope

- If `[path]` is provided, verify it exists and use as analysis root
- If no path, use the project root
- Check `.acit/codebase-maps/` for existing maps — if recent (< 7 days), ask: "A codebase map from <date> exists. Refresh or view existing?"
- Name output after the scoped directory (e.g., `packages-engine.md`) or `full-project.md`

### Phase 2 — Structure

- Map directory tree (skip `node_modules`, `dist`, `.git`, vendor dirs)
- Identify monorepo packages, workspaces, or module boundaries
- Find entry points (`index.ts`, `main.ts`, `app.ts`, route registrations)
- Note config files, build system, and test structure

### Phase 3 — Patterns

- For each area, find **3+ examples** to confirm it's a pattern (not a one-off)
- Areas: naming, error handling, DI/wiring, API responses, state management, config, logging, testing
- Use Serena symbolic tools (`get_symbols_overview`, `search_for_pattern`) for efficient analysis

### Phase 4 — Symbols

- Use `get_symbols_overview` on key directories for top-level exports
- Use `find_symbol` with `depth=1` for important classes/interfaces
- Use `find_referencing_symbols` for heavily-referenced symbols to gauge centrality
- Priority: interfaces/contracts > factories/registries > config types > core services > shared types

### Phase 5 — Integration

- Identify registration points, factory/builder patterns, middleware/plugin chains
- Find event systems, extension via inheritance, cross-module communication
- Document how-to recipes for common integration scenarios (adding a service, route, etc.)

### Phase 6 — Concerns

- Search for `TODO`, `FIXME`, `HACK`, `@deprecated` markers
- Flag missing types (`any`, type assertions), test gaps, circular deps
- Check for security issues (`eval`, `innerHTML`, raw SQL, hardcoded secrets)

### Phase 7 — Output

- Save to `.acit/codebase-maps/<scope-name>.md`
- Include metadata header (date, scope, file count, symbol count, concern count)
- Present concise summary to user with key findings

For detailed procedures, output format examples, and multi-agent strategy, see [references/workflow.md](references/workflow.md).

## Workflow Protocol

- Announce each completed phase before starting the next
- Never silently skip a phase; present skip impact and get AC confirmation
- For large codebases (> 50 files), spawn parallel research agents per [references/workflow.md](references/workflow.md)
- End with a "Recommended next" block:

```
Recommended next:
- /acit:de-brainstorm — gather requirements for a new feature using this map as context
- /acit:de-implement — implement a feature with this codebase map as context
```

## Constraints

1. **Read-only** — never modifies source code, only analyzes
2. Uses Serena symbolic tools for efficient analysis (no full file reads unless necessary)
3. Respects `.gitignore` and standard ignore patterns
4. Scoped analysis when path is provided — doesn't wander into unrelated areas
5. Output is structured for LLM consumption (concise, tabular, with code examples)
6. Confirms patterns with 3+ examples before reporting
7. Flags concerns but does not propose fixes

## Rationalization Resistance

### Iron Laws

1. **NEVER report a pattern from a single example.** One occurrence is coincidence — confirm with 3+.
2. **NEVER read full files when symbolic tools suffice.** Use `get_symbols_overview` and `find_symbol` first.
3. **NEVER skip the Concerns phase** even if the codebase looks clean. Surface what's there; let the AC decide.

### Rationalization Table

| Excuse the Model Generates | Reality |
|---|---|
| "This codebase is small, I can just skim it" | Small codebases still have patterns, integration points, and concerns. Follow the workflow. |
| "I already understand this codebase from prior context" | Prior context may be stale. The map is the deliverable — produce it. |
| "There are no concerns worth flagging" | Every codebase has concerns. Search harder: TODOs, type gaps, test coverage, security. |

### Red Flags

- "If you find yourself reading entire files instead of using symbolic tools, STOP." → Use `get_symbols_overview` first, then targeted reads.
- "If you find yourself merging Phase 7 output into a chat message instead of saving a file, STOP." → The deliverable is a saved codebase map file.

## Integration

| Direction | Skills |
|-----------|--------|
| **Called By** | `run`, `de-brainstorm`, `de-implement` |
| **Calls** | None (read-only analysis) |
| **Consumes** | Source code, config files, project structure |
| **Produces** | `.acit/codebase-maps/<scope-name>.md` |

## Session Artifacts

| Artifact | Location | Created By | Consumed By |
|----------|----------|------------|-------------|
| `<scope-name>.md` | `.acit/codebase-maps/` | This skill (Phase 7) | `de-brainstorm`, `de-implement`, `de-review` |

## References

- **[Workflow](references/workflow.md)** — Detailed step-by-step analysis guide with output format examples and multi-agent strategy
- **[Barrier Taxonomy](../shared-references/barrier-taxonomy.md)** — Constraint classification: assumed, mutable, temporal, immutable
