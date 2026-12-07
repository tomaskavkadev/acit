---
name: de-test
description: >
  Use when the user wants to add tests to existing code, improve test coverage,
  write integration tests, or test edge cases. Also use when the user says
  "write tests", "add tests", "improve coverage", "test this", "what's untested",
  "we need tests for this", or "increase test coverage".
  Triggers on /acit:de-test [scope].
argument-hint: "[scope]"
license: MIT
compatibility: Claude Code, Codex CLI, Antigravity CLI. Optional tools are used when installed.
metadata:
  acit-domain: de
  acit-tier: balanced
  acit-side-effects: none
effort: medium
---

# de-test — Test Generation & Coverage

## Overview

Generates meaningful tests for existing code. Analyzes the target code's behavior, identifies untested paths, and writes tests that verify actual functionality — not just line coverage. Complements `qa-test` which validates feature-level acceptance criteria, not code-level test generation.

Tests are part of the deliverable of any code change, not an optional extra. Whenever this skill runs on code that changed (after `de-implement`, a `de-debug` fix, or a refactor), write or update tests for every behaviour change in scope unless the AC opted out of tests for that work — don't wait to be asked for each one.

```
/acit:de-test [scope]
```

Where `[scope]` can be:
- A file path (e.g., `src/services/auth.ts`) — tests that file
- A directory (e.g., `src/services/`) — finds coverage gaps across the directory
- A symbol name (e.g., `UserService`) — tests that class/function
- Omitted — scans the project for the most impactful untested code

## When NOT to Use

- **Feature-level QA validation** → use `/acit:qa-test` (validates acceptance criteria, not code paths)
- **Debugging a failing test** → use `/acit:de-debug` (diagnose the root cause, not generate more tests)
- **Code review** → use `/acit:de-review` (review checks test quality; this skill generates tests)
- **E2E browser testing** → use `/acit:agent-browser` (browser automation, not unit/integration tests)
- **TDD during implementation** → use `/acit:de-implement` (writes per-task tests inline during build)

## Workflow

| Phase | Name | Mode | Description |
|-------|------|------|-------------|
| 1 | **Discover** | Autonomous | Identify test framework, conventions, and existing patterns |
| 2 | **Analyze** | Autonomous | Read target code, map behavior, identify untested paths |
| 3 | **Plan** | Interactive | Present test plan: what to test, what to skip, edge cases |
| 4 | **Generate** | Autonomous | Write tests following project conventions |
| 5 | **Verify** | Autonomous | Run tests, fix failures, confirm all pass |
| 6 | **Report** | Autonomous | Summarize coverage improvement and remaining gaps |

## Phase Details

### Phase 1 — Discover

- Identify test framework from `package.json`, config files, or language conventions
- Determine test location pattern (co-located vs. separate directory)
- Read 2-3 existing test files to extract: imports, assertion style, mocking approach, setup/teardown, naming
- Identify the run command (`pnpm test`, `pytest`, `go test`, etc.)

### Phase 2 — Analyze

- Use `get_symbols_overview` to map all functions/classes/methods in scope
- Use `find_symbol` with `include_body=True` for key symbol implementations
- Use `find_referencing_symbols` to understand how the code is used (informs realistic test data)
- Identify test-worthy paths: public API, branching logic, error handling, edge cases, integration points
- Skip: private helpers fully exercised via public API, simple getters/setters, framework boilerplate, third-party library behavior

### Phase 3 — Plan

Present a structured test plan before generating. Include:
- Symbols to test with case count and descriptions
- Symbols to skip with reasons
- Edge cases identified
- Target test file path

Wait for user confirmation. Adjust if requested.

### Phase 4 — Generate

- **Test behavior, not implementation** — assert on outputs and side effects, not internal state
- **Arrange-Act-Assert** structure in every test
- **Descriptive names** — `should reject login with expired password` not `test3`
- **Realistic test data** — plausible values, not `foo`/`bar`/`123`
- **Test the sad path** — error cases are more valuable than happy path
- Mock at system boundaries only; prefer DI over module mocking
- Follow the project's existing mocking and assertion patterns from Phase 1

### Phase 5 — Verify

1. Run new tests only — check all pass with exit code 0
2. Run full test suite — ensure no regressions
3. Fix failures: test bug → fix test; code bug → report to user; flaky → redesign

### Phase 6 — Report

Summarize: test file path, pass/fail counts, coverage improvement, discovered issues, remaining gaps.

For detailed procedures, language-specific patterns, and coverage gap analysis strategy, see [references/workflow.md](references/workflow.md).

## Workflow Protocol

- Announce each completed phase before starting the next
- Phase 3 is a hard gate — generate tests only from a user-approved plan
- Never silently skip a phase; present skip impact and get AC confirmation
- End with a "Recommended next" block:

```
Recommended next:
- /acit:de-test <next-gap> — test the next coverage gap
- /acit:de-debug — investigate any bugs discovered through testing
- /acit:de-review — review the code alongside its new tests
```

## Constraints

1. Follow existing test patterns and conventions — don't introduce a new framework
2. Tests must pass before reporting success
3. Never modify production code to make tests pass (report the issue instead)
4. Use the project's existing test runner and assertion library
5. Test files go in the project's conventional test location
6. One assertion per concern (multiple assertions OK if testing one concept)
7. No test interdependence — each test runs in isolation
8. Cover every behaviour change in scope — new behaviour gets new tests, changed behaviour gets updated tests — unless the AC opted out of tests for that work

## Rationalization Resistance

### Core rules

1. **Present a test plan before generating tests**, because the user approves what gets tested.
2. **Leave production code unchanged when a test fails; report the bug instead**, because changing it to make a test pass hides the defect.
3. **Report success only when every test passes**, because a green report with failing tests misleads every later stage; otherwise the report says which tests fail.

### Rationalization Table

| Excuse the Model Generates | Reality |
|---|---|
| "The plan step is overhead for a single file" | Plans prevent wasted work. A 30-second review saves rewriting 8 tests. |
| "I'll just fix this small production code issue to unblock the test" | That's a code change, not a test. Report it. Fixing production code is `de-implement` or `de-debug` scope. |
| "These tests are straightforward, no edge cases needed" | Edge cases are where bugs hide. Include boundary values and error paths. |
| "I'll skip running the full suite, just the new tests passed" | New tests can break existing ones via shared state. Run the full suite. |

### Red Flags

- Writing a test that mocks the unit under test → stop; you'd be testing the mock, not the code.
- Modifying source code alongside test code → stop; report the issue instead of mixing concerns.
- Skipping the plan because the scope is small → stop and present the plan; small scopes get one too.

## Integration

| Direction | Skills |
|-----------|--------|
| **Called By** | `run`, `de-implement` (post-implementation), `de-review` (coverage gaps) |
| **Calls** | `de-debug` (if bug discovered via testing) |
| **Consumes** | Source code, `.acit/codebase-maps/` (for gap analysis when scope omitted) |
| **Produces** | Test files in project's test directory |

## Session Artifacts

| Artifact | Location | Created By | Consumed By |
|----------|----------|------------|-------------|
| Test files | Project's test directory (e.g., `__tests__/`, `tests/`) | This skill (Phase 4) | `de-review`, CI pipeline |

## References

- **[Workflow](references/workflow.md)** — Detailed step-by-step guide with language-specific examples and coverage gap analysis
- **[Barrier Taxonomy](../shared-references/barrier-taxonomy.md)** — Constraint classification: assumed, mutable, temporal, immutable
