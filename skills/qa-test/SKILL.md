---
name: qa-test
description: >
  Use when the user needs QA validation of implemented features, wants automated
  and manual testing, or needs a release recommendation. Also use when the user
  says "test this", "is it ready to ship", or "run QA".
  Triggers on /acit:qa-test <feature>.
argument-hint: "<feature>"
license: MIT
compatibility: Claude Code, Codex CLI, Antigravity CLI. Optional tools are used when installed.
metadata:
  acit-domain: qa
  acit-tier: balanced
  acit-side-effects: none
effort: medium
---

# qa-test — QA Validation

## Overview

Takes an implemented feature and runs it through a rigorous QA pipeline. First builds a test strategy and scenario set, then executes functional and non-functional tests through two specialist agents. Every test result requires evidence — no unverified pass/fail claims. Delivers a release recommendation: Ship, Fix, or Block.

---

## Quick Start

```
/acit:qa-test <feature>
```

## When NOT to Use

- **Bug investigation** → use `/acit:de-debug`
- **Code review** → use `/acit:de-review`
- **SEO audit** → use `/acit:seo-audit`
- **Monitoring production** → use `/acit:ops-monitor`

## Workflow

| Phase | Name | Mode | Description |
|-------|------|------|-------------|
| 1 | **Load Context** | Autonomous | Read spec, UX design, BI instrumentation, implemented code, test infrastructure |
| 2 | **Test Criteria** | Interactive | AC approves coverage targets, test types, environments |
| 3 | **Test Strategy & Scenarios** | Autonomous | Build approach + prioritized test cases: functional, integration, E2E, perf, a11y, security |
| 4 | **Strategy Review** | Interactive | AC approves or adjusts the test plan |
| 5 | **Functional Testing** | Autonomous | Agent: `functional-tester` executes scenarios with 5-step evidence gate |
| 6 | **Non-Functional Testing** | Autonomous | Agent: `non-functional-tester` runs perf, accessibility, security checks |
| 7 | **QA Report** | Interactive | Pass/fail matrix, blocking issues, release recommendation (Ship / Fix / Block) |

---

## Phase 1: Load Context

Gather everything needed to build a test strategy:

1. **Locate the feature spec** — search for the active requirement context:
   - Check `.acit/requirements/_current-requirement` for the active session
   - Load `07-requirements.md` for FRs, ACs, and NFRs
   - Load `05-ux-design.md` for UX expectations and user flows
   - Load `06-bi-instrumentation.md` for analytics tracking requirements
2. **Read the implementation** — examine the code produced by `de-implement`:
   - Load `20-task-plan.md` for the implementation task breakdown
   - Read all implemented source files to understand what was built
   - Identify the tech stack, frameworks, and existing test infrastructure
3. **Inventory existing tests** — find what test coverage already exists:
   - Locate test files (unit, integration, E2E)
   - Identify test framework and configuration
   - Note any CI pipeline test configuration

---

## Phase 2: Test Criteria

Present proposed acceptance criteria for the QA validation to the AC. For the acceptance criteria format, read [../shared-references/acceptance-criteria-pattern.md](../shared-references/acceptance-criteria-pattern.md).

Draft criteria covering:

- **Coverage targets** — what percentage of FRs must have passing tests
- **Test types required** — which test categories apply to this feature (unit, integration, E2E, performance, accessibility, security)
- **Environment requirements** — what environments tests run against
- **Pass thresholds** — minimum pass rate, maximum allowed critical failures
- **Non-functional targets** — performance benchmarks, WCAG compliance level, security scan results

Present as a numbered checklist and end with: "Approve, adjust, or reject?"

No testing begins until AC approval. If AC adjusts thresholds, confirm the updated criteria before proceeding.

---

## Phase 3: Test Strategy & Scenarios

Build the test strategy and generate prioritized test scenarios.

### 3.1 Test Strategy

For the test pyramid, prioritization framework, and environment strategy, read [references/testing-strategy.md](references/testing-strategy.md).

Define:

- **Test approach** — which layers of the test pyramid apply and why
- **Risk-based prioritization** — rank features/components by risk (likelihood x impact)
- **Test data strategy** — how test data is created, managed, and cleaned up
- **Environment plan** — where each test type runs

### 3.2 Test Scenarios

See [references/3-2-test-scenarios.md](references/3-2-test-scenarios.md) for details.
### 3.3 Output

Save the test strategy and scenario set to `11-qa-plan.md` in the session directory.

---

## Phase 4: Strategy Review

Present the test strategy and scenario list to the AC for review:

1. **Strategy summary** — test approach, coverage targets, environment plan
2. **Scenario count by category** — how many tests per category and priority level
3. **Risk coverage** — which high-risk areas have P0 test cases
4. **Estimated execution scope** — what will be tested and what is explicitly excluded

The AC may:
- **Approve** — proceed to execution
- **Adjust** — add/remove scenarios, change priorities, modify thresholds
- **Request deeper coverage** — ask for more scenarios in specific areas

Lock the test plan before proceeding to execution.

---

## Phase 5: Functional Testing

**Agent:** [functional-tester](../../agents/functional-tester.md)
Prepare context document per [shared-references/context-protocol.md](../shared-references/context-protocol.md).

**Goal:** Execute all functional, integration, and E2E test scenarios and produce evidence-backed results.

The functional tester uses `agent-browser` for web UI verification when applicable — navigating pages, filling forms, clicking buttons, and checking console errors. This provides "test as a user" validation beyond unit/integration tests.

The functional tester receives:
- The locked test plan from Phase 4
- The implemented code paths
- The existing test infrastructure

### Evidence Gate

Every test result must pass the 5-step evidence gate: (1) Identify the behavior and code location, (2) Run the test, (3) Read the output, (4) Verify actual vs. expected, (5) Claim PASS or FAIL with evidence. No result accepted without all 5 steps.

See [references/non-functional-testing.md](references/non-functional-testing.md) for performance, accessibility, and security testing procedures.

## Phase 7: QA Report

Combine Phase 5 and Phase 6 results into a unified QA report.

For the full report format template, see [references/report-format.md](references/report-format.md).

### Release Recommendation Logic

| Condition | Recommendation |
|-----------|---------------|
| All P0 tests pass, no HIGH non-functional findings | **SHIP** — feature is release-ready |
| P0 tests pass but P1 failures or MEDIUM non-functional findings exist | **FIX** — release after addressing listed issues |
| Any P0 test fails, or any HIGH security/accessibility finding | **BLOCK** — do not release until blocking issues resolved |

### Output

Save the QA report to `25-qa-results.md` in the session directory.

The AC reviews the report and may:
- **Accept** — QA complete, proceed based on recommendation
- **Request retesting** — after fixes, re-run specific test categories
- **Override** — accept risk and proceed despite findings (must document rationale)

---

## Phase 8: Auto-Fix (Optional)

Applies only when the Phase 7 recommendation is **FIX**. Skip if SHIP, BLOCK, AC declines, or failures require manual investigation.

1. **Present fixable findings to AC:** "N test failures could be addressed by the quality-fixer agent. Run auto-fix?" — AC approval required, never auto-trigger
2. **If approved:** Invoke [quality-fixer](../../agents/quality-fixer.md) with the fixable findings, check commands, and changed-file scope boundary
3. **After quality-fixer completes:** Re-run only the failing test scenarios and update the QA report with a recalculated release recommendation

---

## Constraints

- **Evidence over claims** — every test result must cite what was run, what was observed, and what it proves. No "this looks fine" verdicts.
- **5-step evidence gate** — identify, run, read, verify, claim. Skipping steps invalidates the result.
- **AC controls the gate** — no testing begins without AC approval of criteria and strategy.
- **Max 3 retries** — flaky tests get 3 attempts. After 3 failures with inconsistent results, escalate to the AC with all 3 outputs.
- **Read-mostly** — this skill runs tests and reads code. It does not fix bugs, refactor code, or modify production files. Test file creation is permitted only within the test directory.
- **Structured output** — all results follow the prescribed table formats. No free-form prose test reports.
- **No false confidence** — when a test is inconclusive, mark it as INCONCLUSIVE rather than PASS. Uncertainty is reported, not hidden.
- **agent-browser only** — all browser-based testing uses `agent-browser` CLI. Never reference or use Playwright, Puppeteer, Cypress, or Selenium.
- **Contract testing** — API integrations between services must use contract testing (Pact) to verify provider-consumer compatibility.
- **Load testing tool** — use k6 for load and stress testing. Do not use JMeter or Gatling unless the project already uses them.

---

## Rationalization Resistance

### Core rules

1. **Issue a PASS only after both functional and non-functional tests have run**, because a feature that works but is slow, inaccessible, or insecure still fails users.
2. **Pass every test through the evidence gate**, because a result without evidence can't be reviewed or reproduced.

### Rationalization Table

| Excuse the Model Generates | Reality |
|---|---|
| "Functional tests passed, ship it" | Non-functional tests (perf, a11y, security) are required too. |
| "The tests passed, trust me" | Show evidence. Screenshots, logs, or metrics. |

### Red Flags

- "If you find yourself issuing PASS without non-functional tests, stop." → Run all test types.
- "If you find yourself reporting without evidence, stop." → Every claim needs proof.

## Integration

| Direction | Skills |
|-----------|--------|
| **Called By** | `run` (Step 3.11) |
| **Calls** | `functional-tester` (agent), `non-functional-tester` (agent) |
| **Consumes** | Feature spec from `pm-spec`, changed files |
| **Produces** | QA report with PASS/WARN/FAIL verdict |

## Error Recovery

| Situation | Detection | Response | Escalation |
|-----------|-----------|----------|------------|
| Dev server fails to start | Non-zero exit code or timeout after 30s | Check logs, retry with clean install (`npm ci`), try alternate start command | Report to AC with error logs; skip browser tests, continue code-level tests |
| Test suite crashes mid-run | Non-zero exit, partial output | Isolate failing test, run remainder individually | Report partial results + crash details to AC |
| agent-browser cannot connect | Connection refused or timeout | Verify dev server is running, retry with correct port | Skip browser tests with documented reason; fall back to code inspection |
| Dependency install fails | `npm install` / `pip install` errors | Try `npm ci`, clear cache, check Node/Python version | Report to AC; test only what can run without missing deps |
| Flaky test (inconsistent results) | Different PASS/FAIL across 3 runs | Record all 3 results, note variance pattern | Escalate to AC with all outputs and a root-cause hypothesis |
| Missing test framework | No test runner config found | Verify via `package.json` scripts or config files | Use code inspection + manual Bash verification; note absence in report |
| Database unavailable for integration tests | Connection refused or auth failure | Check if containerized DB is configured, try docker compose up | Skip DB-dependent tests; note in report as BLOCKED |
| Out of memory during load test | OOM kill or process crash | Reduce concurrent users, shorten test duration | Report max achieved load level; note environment limitation |
| Accessibility tool not installed | Command not found | Try `npx axe` or `npx pa11y` (no install needed) | Fall back to manual code inspection for ARIA, labels, contrast |
| Security scan finds critical vulnerability | HIGH/CRITICAL CVE in npm audit | Stop remaining tests, document finding immediately | Escalate to AC immediately — do not wait for full suite |

---

## Edge Cases

### Empty Input / No Feature Code
- If the specified feature has no implemented code yet, abort with a clear message: "No implementation found for `<feature>`. Run `de-implement` first."
- If the feature spec exists but has no acceptance criteria, escalate to AC: "Spec `07-requirements.md` has no ACs defined. Cannot generate test scenarios without acceptance criteria."

### Conflicting Context
- If the spec and implementation disagree (e.g., spec says "email required" but implementation allows empty email), test against the spec and report the deviation as a FAIL with a note: "Implementation deviates from spec."
- If multiple spec versions exist, use the one in the active session directory. If ambiguous, ask the AC which version to test against.

### Partial Completion
- If the implementation is only partially complete (some FRs implemented, others not), test what exists and mark unimplemented scenarios as BLOCKED with reason: "Feature not yet implemented."
- If browser tests pass but code-level tests fail (or vice versa), report both results — do not let one override the other.

### No Web UI Present
- If the feature is pure backend/CLI/API, skip all browser-based testing. Do not attempt to start a dev server. Focus on code-level, API, and integration tests.

### Pre-existing Test Failures
- If the existing test suite has failures unrelated to the feature under test, document them separately under "Pre-existing Failures" and exclude them from the release recommendation. Only feature-related test results affect the Ship/Fix/Block verdict.

---

## Session Artifacts

| Artifact | Path | Created By | Consumed By |
|----------|------|------------|-------------|
| QA plan | `11-qa-plan.md` | Phase 3 (this skill) | Phase 5 & 6 agents, `de-review` |
| QA results | `25-qa-results.md` | Phase 7 (this skill) | `ops-deploy`, `de-debug`, `de-review` |
| Test evidence logs | Inline in `25-qa-results.md` | Phase 5 & 6 agents | `de-debug` (for failure analysis) |
| Browser snapshots | Referenced in results tables | `functional-tester` agent | QA report, `de-debug` |

All artifacts are saved in the active session directory (`.acit/requirements/<session>/`).

---

## References

- **[non-functional-tester Prompt Template](../shared-references/agent-templates/non-functional-tester-prompt.md)** — Structured prompt template with {{placeholder}} variables

- **[functional-tester Prompt Template](../shared-references/agent-templates/functional-tester-prompt.md)** — Structured prompt template with {{placeholder}} variables

- **[Testing Strategy](references/testing-strategy.md)** — Test pyramid, test types, risk-based prioritization, coverage targets, test data management, environment strategy
- **[Browser Testing](references/browser-testing.md)** — agent-browser CLI commands, navigation, device emulation, visual regression, standard workflow
- **[Accessibility Checklist](references/accessibility-checklist.md)** — WCAG 2.1 AA testing checklist, automated tools, manual testing procedures, ARIA audit
- **[Security Testing](references/security-testing.md)** — OWASP Top 10 test cases, input validation, auth testing, injection testing, dependency scanning
- **[Performance Benchmarks](references/performance-benchmarks.md)** — Core Web Vitals targets, Lighthouse scoring, load testing, API response times, bundle size monitoring
- **[Functional Tester Agent](../../agents/functional-tester.md)** — Meticulous QA engineer: evidence-backed testing, 5-step gate, zero unverified claims
- **[Non-Functional Tester Agent](../../agents/non-functional-tester.md)** — Performance/accessibility/security specialist: measurable results with thresholds
