---
name: de-review
description: >
  Use when the user wants a code review, needs quality assessment of changed files,
  or when a feature implementation needs review before merge. Also use when the user
  says "review this code", "check my changes", "is this ready to merge", or after
  /acit:de-implement completes. Triggers on /acit:de-review [path-or-PR].
disable-model-invocation: true
argument-hint: "[path-or-PR]"
license: MIT
compatibility: Claude Code, Codex CLI, Antigravity CLI. Optional tools are used when installed.
metadata:
  acit-domain: de
  acit-tier: frontier
  acit-side-effects: none
effort: high
---

# de-review — Structured Code Review

## Overview

Reviews code in six stages: spec compliance verification, code quality audit, overengineering detection, and three specialized audits (dependency risks, error handling quality, UX consistency). Every finding requires evidence — no opinion-based verdicts.

```
/acit:de-review [path-or-PR]
```

## When NOT to Use

- **Bug investigation** → use `/acit:de-debug` (review assesses quality; debug investigates failures)
- **Architecture decisions** → use `/acit:de-architecture` (review checks implementation, not architecture)
- **Documentation review** → use `/acit:pr-document` (code review, not docs review)
- **Security-only audit** → review includes basic security, but for deep security use specialized tools

## Input Resolution

| Input | Interpretation |
|-------|---------------|
| File path | Review that single file |
| Directory path | Review all source files in that directory (recursive) |
| `#<number>` or PR URL | Fetch the PR diff and review changed files only |
| No argument | Review staged/unstaged git changes (`git diff` + `git diff --cached`) |

## Workflow

| Phase | Name | Mode | Description |
|-------|------|------|-------------|
| 0 | **Load Context** | Autonomous | Resolve input, locate requirements spec, identify files to review |
| 1 | **Spec Compliance** | Autonomous | Verify implementation against requirements — every FR/AC checked |
| 2 | **Code Quality** | Autonomous | Audit readability, security, performance, SOLID, test coverage |
| 3 | **Overengineering Check** | Autonomous | Detect unnecessary complexity, premature abstractions, gold-plating |
| 4 | **Specialized Audits** | Autonomous | Parallel: dependency audit, error handling review, UX consistency |
| 5 | **Report** | Autonomous | Structured pass/fail report with findings from all stages |

---

## Phase 0: Load Context

1. **Resolve the input** — determine which files to review (see Input Resolution table above).
2. **Locate the requirements spec** — search for the active requirement context:
   - Check `.acit/requirements/_current-requirement` for the active session
   - If a session exists, load `07-requirements.md` for FRs, ACs, and NFRs
   - If called from `de-implement` task context, use the task description and acceptance criteria from `20-task-plan.md`
   - If no spec is found, skip Phase 1 entirely and proceed to Phase 2 only
3. **Gather project conventions** — scan for linter configs, `.editorconfig`, `tsconfig.json`, `pyproject.toml`, or equivalent to understand project standards.

---

## Phase 1: Spec Compliance
<review_stage id="1" name="spec-compliance">

**Agent:** [spec-compliance](../../agents/spec-compliance.md)
Prepare context document per [shared-references/context-protocol.md](../shared-references/context-protocol.md).

**Goal:** Verify that the code under review implements what the spec requires — nothing missing, nothing extra.

### Process

See [references/process.md](references/process.md) for details.
### Skip Conditions

Skip Phase 1 if:
- No requirements spec is available
- The review target is infrastructure/config only (no functional code)
- The user explicitly says "quality only"

</review_stage>

---

## Phase 2: Code Quality
<review_stage id="2" name="code-quality">

**Agent:** [quality-auditor](../../agents/quality-auditor.md)
Prepare context document per [shared-references/context-protocol.md](../shared-references/context-protocol.md).

**Goal:** Audit the code for readability, maintainability, security, performance, and adherence to project conventions.

### Dimensions

For the full quality framework, read [references/code-quality.md](references/code-quality.md).

| Dimension | Key Checks |
|-----------|-----------|
| **Readability** | Naming, structure, comments, cognitive complexity |
| **Maintainability** | SOLID principles, coupling, cohesion, DRY |
| **Performance** | Algorithmic complexity, resource leaks, unnecessary allocations |
| **Security** | Input validation, injection, auth, data exposure |
| **Test Coverage** | Tests exist, edge cases covered, assertions meaningful |
| **Conventions** | Project linter rules, naming patterns, file organization |

### Security Deep Dive

For any code handling user input, authentication, data storage, or network communication, apply the full security checklist. Read [references/security-checklist.md](references/security-checklist.md).

### Auth Verification Patterns

When reviewing authentication/authorization code, apply the auth verification checks from [references/security-checklist.md](references/security-checklist.md) (JWT validation, CSRF, session management, authorization checks, input sanitization, rate limiting).

### Process

1. **Read each file** under review — understand intent, not just syntax.
2. **Check each dimension** — produce findings with severity and evidence.
3. **Cross-reference with project conventions** — flag deviations from established patterns.
4. **Produce a findings list:**

   | # | Severity | Category | File:Line | Finding | Remediation |
   |---|----------|----------|-----------|---------|-------------|
   | 1 | HIGH | Security | `auth.ts:23` | Password compared with `==` | Use constant-time comparison |
   | 2 | MEDIUM | Readability | `parser.ts:89` | Function exceeds 80 lines | Extract helper functions |
   | 3 | LOW | Convention | `utils.ts:12` | camelCase expected, found snake_case | Rename to match project style |

5. **Phase 2 verdict:** PASS (no HIGH findings), WARN (HIGH findings but not blockers), or FAIL (blocking issues found).

</review_stage>

---

## Phase 3: Overengineering Check
<review_stage id="3" name="overengineering-check">

**Agent:** [overengineering-detector](../../agents/overengineering-detector.md)

**Goal:** Catch unnecessary complexity — code that was built but not requested, premature abstractions, and over-configurable designs.

Runs after spec compliance and quality audit to cross-reference: if the spec didn't ask for it and the quality auditor didn't flag it as a pattern violation, the overengineering detector checks whether it should exist at all.

### Process

1. **Compare implementation scope to spec scope** — flag anything built that wasn't requested.
2. **Find abstractions with only one implementation** — why is this an interface?
3. **Find configuration options that have only one value used** — constants are simpler.
4. **Identify layers of indirection that don't add value** — wrappers, pass-throughs, delegation chains.
5. **Check for "just in case" error handling for impossible states** — defensive code that cannot trigger.

**Phase 3 verdict:** PASS (no unnecessary complexity found), WARN (minor gold-plating), or FAIL (significant overengineering that harms readability or maintainability).

</review_stage>

---

## Phase 4: Specialized Audits
<review_stage id="4" name="specialized-audits">

Three agents run **in parallel**, each checking a focused dimension:

| Agent | Focus | When to Run |
|-------|-------|-------------|
| [dependency-auditor](../../agents/dependency-auditor.md) | New dependencies, version risks, supply chain | When changeset modifies package files |
| [error-handling-reviewer](../../agents/error-handling-reviewer.md) | Error paths, catch blocks, error messages, logging | Always |
| [ux-consistency-checker](../../agents/ux-consistency-checker.md) | UI states, accessibility, design spec adherence | When changeset includes UI/component code |
| [web-design-reviewer](../../agents/web-design-reviewer.md) | Visual quality, anti-AI-slop, web interface guidelines, design spec fidelity | When changeset includes frontend/UI files (.tsx, .jsx, .vue, .svelte, CSS/SCSS) |
| [visual-parity-checker](../../agents/visual-parity-checker.md) | Computed style comparison, JS-CSS coupling, Tailwind v4 collisions, widget behavior | When changeset is a style refactoring (CSS migration, Tailwind conversion) |

Each agent produces its own findings list. Agents that don't apply to the changeset are skipped.

### Skip Conditions

- **dependency-auditor**: Skip if no package manifest files (`package.json`, `requirements.txt`, `pyproject.toml`, `Cargo.toml`, `go.mod`) were modified in the changeset.
- **ux-consistency-checker**: Skip if no UI/component files (`.tsx`, `.jsx`, `.vue`, `.svelte`, CSS/SCSS) are in the changeset.
- **web-design-reviewer**: Skip if no frontend/UI files (`.tsx`, `.jsx`, `.vue`, `.svelte`, `.html`, CSS/SCSS/Tailwind) are in the changeset. Reviews visual quality, anti-AI-slop patterns, and web interface guideline compliance.
- **visual-parity-checker**: Run when the changeset is a style refactoring — detected by: >50% of changed lines are in CSS/SCSS files, Tailwind config, or component template/class sections, or the branch name contains "refactor", "migrate", "tailwind", "css". Requires both a production URL and a running local dev server.
- **error-handling-reviewer**: Always runs — error handling applies to all code.

**Phase 4 verdict:** Aggregate of all sub-agent verdicts. FAIL if any sub-agent reports FAIL; WARN if any reports WARN; PASS if all pass or are skipped.

### Browser-Based Verification (Optional)

When reviewing user-facing changes with a running dev server, use `agent-browser` CLI to verify rendered output (snapshot, device simulation, screenshots). Use only when a dev server is accessible, the changeset includes UI changes, and `agent-browser` is installed. Never reference Playwright, Puppeteer, Cypress, or Selenium.

</review_stage>

---

## Phase 5: Report
<review_stage id="5" name="report">

Combine findings from all stages into a single structured report.

For the full report format template, see [references/report-format.md](references/report-format.md).

For verdict determination logic, see [references/verdict-logic.md](references/verdict-logic.md).

## Phase 6: Auto-Fix (Optional)

After Phase 5 (Report), if the review found fixable issues:

1. **Present fixable findings to AC:** "N findings could be auto-fixed by the quality-fixer agent. Run auto-fix?"
2. **AC approval required** — never auto-trigger the quality-fixer
3. **If approved:** Invoke [quality-fixer](../../agents/quality-fixer.md) with:
   - The fixable findings from the review report (lint, format, build, simple code issues)
   - The check commands (linter, formatter, build, test commands)
   - The list of changed files (scope boundary)
4. **After quality-fixer completes:** Re-run the review pipeline (Phases 2-5) on changed files only
5. **Update the report** with the auto-fix results

### Skip Phase 6 when:
- AC declines auto-fix
- All findings are manual-only (design issues, architecture concerns, spec deviations)
- Overall verdict is PASS (nothing to fix)
- Quality-fixer is not appropriate (findings require human judgment)

---

## Constraints

- **Read-only** (Phases 0-5) — the review phases never modify code; they only read and report. Phase 6 (auto-fix) is the exception and requires explicit AC approval.
- **Evidence over claims** — every finding must cite a file path and line number; no "this looks wrong" without proof
- **No false confidence** — when uncertain about a finding, mark it as "Needs Discussion" rather than asserting pass/fail
- **Max 3 attempts per ambiguous finding** — if the code's intent cannot be determined after 3 investigation attempts, escalate to the user
- **Structured output** — all findings follow the prescribed format; no free-form prose reviews
- **Respect project conventions** — flag deviations from the project's own patterns, not generic best practices
## Rationalization Resistance

### Iron Laws

1. **NEVER issue a PASS verdict without evidence** for every review dimension (spec compliance, quality, overengineering).
2. **NEVER auto-pass** because the code was written by a trusted skill (de-implement). Every review is independent.
3. **NEVER skip web-design-reviewer when the changeset contains ANY frontend file** (`.tsx`, `.jsx`, `.vue`, `.svelte`, `.html`, `.css`, `.scss`, `.sass`, Tailwind config). One changed CSS line can break layout, accessibility, or introduce AI-slop that compounds across pages. No "too small to review" threshold exists.
4. **NEVER skip ux-consistency-checker when the changeset contains ANY UI/component file** (`.tsx`, `.jsx`, `.vue`, `.svelte`, `.css`, `.scss`). Missing states and accessibility gaps ship silently without this check — they won't surface until a user with a screen reader or slow connection hits them.

### Rationalization Table

| Excuse the Model Generates | Reality |
|---|---|
| "The code was just generated by de-implement, it's fine" | Review exists precisely because generation isn't perfect. |
| "No spec exists, so skip spec compliance" | Flag missing spec as a finding. Code without spec is a risk. |
| "Minor issues aren't worth flagging" | Log them. Minor issues compound into major technical debt. |
| "PASS with caveats" | If there are caveats, the verdict is WARN, not PASS. |
| "Small CSS change / only CSS changed, skip design review" | One line of CSS can break layout, accessibility, or introduce AI-slop. web-design-reviewer runs on ANY frontend file change — no size threshold. |
| "No design spec exists, so skip web-design-reviewer" | web-design-reviewer checks visual quality, AI-slop, and web guidelines — these don't require a spec. Only the "Design Spec Fidelity" section is skipped when no spec exists. |
| "It's just a refactor, design didn't change" | Refactors are the #1 source of visual regressions. Run web-design-reviewer AND visual-parity-checker. |
| "The ux-consistency-checker already covers design" | They check different things. UX checker verifies state completeness and accessibility. Design reviewer checks visual taste and anti-AI-slop. Both must run. |

### Red Flags

- "If you find yourself issuing PASS without reading the actual code, STOP." → Read every changed file.
- "If you find yourself writing 'LGTM' without structured findings, STOP." → Use the structured report format.
- "If you find yourself skipping a Phase 4 reviewer for a changeset that contains matching files, STOP." → Check Iron Laws 3-6. The reviewer must run.

## Integration

| Direction | Skills |
|-----------|--------|
| **Called By** | `run` (Step 3.9), `triage` (Phase 5), `de-implement` (per-task) |
| **Calls** | `spec-compliance` (agent), `quality-auditor` (agent), `overengineering-detector` (agent) |
| **Consumes** | Changed files, spec from `de-brainstorm`/`pm-spec` |
| **Produces** | Review report (PASS/WARN/FAIL verdict with findings) |

## Error Recovery

| Situation | Detection | Response | Escalation |
|-----------|-----------|----------|------------|
| No requirements spec found | Phase 0 cannot locate spec | Skip Phase 1 (spec compliance); proceed with quality-only review | Inform user: "No spec found; reviewing code quality only" |
| Agent fails after 3 attempts | Sub-agent returns errors 3 times | Mark that review stage as SKIPPED with reason | Include skip in report; don't block overall verdict |
| Code is generated/vendored | Files detected as auto-generated | Skip generated files; note in report | N/A — valid exclusion |
| Finding confidence below 70% | Agent uncertain about a finding | Mark as "Needs Discussion" instead of asserting PASS/FAIL | User reviews uncertain findings |
| Very large changeset (>50 files) | File count exceeds threshold | Prioritize by risk: security-sensitive files first, then business logic, then UI | Warn user that review may be less thorough on lower-priority files |
## Edge Cases

| Scenario | Handling |
|----------|----------|
| Review of a single config file | Skip Phase 1, 3, 4c; focus on Phase 2 quality only |
| PR has merge conflicts | Report: "Cannot review — resolve merge conflicts first" |
| No git changes detected (no argument, clean working tree) | Report: "Nothing to review" and exit |
| Review of test files only | Phase 2 focuses on test quality; skip Phase 3 overengineering for tests |
| User requests "quality only" review | Skip Phase 1 spec compliance; run Phases 2-4 only |
## Session Artifacts

| Artifact | Location | Created By | Consumed By |
|----------|----------|------------|-------------|
| Review report | Inline presentation | This skill (Phase 5) | de-debug (if FAIL), de-implement (fix findings) |
| Compliance matrix | Inside review report | Spec compliance agent | qa-test (verify fixes) |
| Findings table | Inside review report | Quality auditor + specialized agents | de-implement (remediation) |

## References

- **[overengineering-detector Prompt Template](../shared-references/agent-templates/overengineering-detector-prompt.md)** — Structured prompt template with {{placeholder}} variables

- **[quality-auditor Prompt Template](../shared-references/agent-templates/quality-auditor-prompt.md)** — Structured prompt template with {{placeholder}} variables

- **[spec-compliance Prompt Template](../shared-references/agent-templates/spec-compliance-prompt.md)** — Structured prompt template with {{placeholder}} variables

- **[Code Quality](references/code-quality.md)** — Quality dimensions, SOLID principles, patterns, testing best practices
- **[Security Checklist](references/security-checklist.md)** — OWASP Top 10 with code-level checks, input validation, auth, injection prevention
- **[Spec Compliance Agent](../../agents/spec-compliance.md)** — Requirements enforcer: behavior, tools, success metrics
- **[Quality Auditor Agent](../../agents/quality-auditor.md)** — Quality guardian: behavior, tools, success metrics
- **[Overengineering Detector Agent](../../agents/overengineering-detector.md)** — Minimalist critic: YAGNI, premature abstractions, gold-plating
- **[Dependency Auditor Agent](../../agents/dependency-auditor.md)** — Supply chain reviewer: necessity, versions, vulnerabilities, licenses
- **[Error Handling Reviewer Agent](../../agents/error-handling-reviewer.md)** — Error path specialist: catch blocks, messages, logging, recovery
- **[UX Consistency Checker Agent](../../agents/ux-consistency-checker.md)** — UX implementation auditor: states, accessibility, design adherence
- **[Web Design Reviewer Agent](../../agents/web-design-reviewer.md)** — Design quality auditor: visual taste, anti-AI-slop, web interface guidelines
- **[Design Taste](../shared-references/design-taste.md)** — Visual design standards and anti-AI-slop rules
- **[Frontend Standards](../shared-references/frontend-standards.md)** — React/Next.js best practices and web interface guidelines
