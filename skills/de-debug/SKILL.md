---
name: de-debug
description: >
  Use when the user encounters a bug, test failure, or unexpected behavior and needs
  systematic root cause analysis. Also use when the user says "something's broken",
  "this test fails", "why is this happening", or "fix this bug".
  Triggers on /acit:de-debug <description>.
disable-model-invocation: true
argument-hint: "<description>"
license: MIT
compatibility: Claude Code, Codex CLI, Antigravity CLI. Optional tools are used when installed.
metadata:
  acit-domain: de
  acit-tier: balanced
  acit-side-effects: none
effort: medium
---

# de-debug — Scientific Debugging

## Overview

Systematic root cause investigation using a scientific method. Instead of guess-fixing, this skill treats every bug as an experiment: reproduce it reliably, observe the actual behavior, form hypotheses ranked by likelihood, test them with minimal interventions, fix the root cause, and verify the fix introduces no regressions.

```
/acit:de-debug <description>
```

Where `<description>` is the bug report, error message, failing test, or unexpected behavior to investigate.

---

## When NOT to Use

- **Complex multi-subsystem bug** → use `/acit:de-diagnose` (3-agent pipeline for hard bugs)
- **Feature implementation** → use `/acit:de-implement` (debugging is for existing broken code)
- **Code review** → use `/acit:de-review` (debugging fixes; review assesses quality)
- **3+ hypotheses already refuted** → escalate to `/acit:de-diagnose`

## Workflow

| Phase | Name | Mode | Description |
|-------|------|------|-------------|
| 1 | **Reproduce** | Autonomous | Establish a reliable, minimal reproduction of the failure |
| 2 | **Observe** | Autonomous | Gather evidence — logs, stack traces, state inspection, bisect |
| 3 | **Hypothesize & Test** | Autonomous | Form ranked hypotheses, test each with minimal experiments |
| 4 | **Fix & Verify** | Autonomous | Apply root cause fix, verify fix works, confirm no regressions |

---

## Phase 1: Reproduce

<investigation_phase id="1" name="reproduce">

**Goal:** Establish a reliable reproduction so every subsequent step has a stable baseline.

### Steps

1. **Parse the failure description** — extract:
   - Error message or unexpected behavior
   - Failing test name, command, or user-reported steps
   - Environment context (branch, recent changes, OS)

2. **Run the failing scenario** — execute the exact command, test, or workflow that triggers the bug:
   - Record the exact command and its full output
   - Note exit codes, error messages, stack traces
   - If the failure is intermittent, run 3-5 times to establish frequency

3. **Minimize the reproduction** — strip away unrelated context:
   - Isolate the smallest input or test case that triggers the failure
   - Identify whether the bug is in a specific file, module, or integration boundary
   - Record the minimal reproduction steps

4. **Establish the baseline** — document:
   - Expected behavior (what should happen)
   - Actual behavior (what does happen)
   - Reproduction reliability (always / intermittent / environment-specific)

### Output

A clear reproduction record:
```
Bug: <one-line summary>
Reproduction: <exact command or steps>
Expected: <what should happen>
Actual: <what does happen>
Reliability: <always / N out of M attempts>
```

### Failure to Reproduce

If the bug cannot be reproduced after 3 attempts:
- Check if it is environment-specific (OS, node version, dependencies)
- Check if it depends on state (database, cache, file system)
- Check if a recent commit fixed it — run `git log --oneline -10`
- If still unreproducible, report findings and ask the user for more context

</investigation_phase>

---

## Phase 2: Observe

<investigation_phase id="2" name="observe">

**Goal:** Gather evidence about the failure without making any changes to the code.

For evidence gathering strategies, see [references/evidence-strategies.md](references/evidence-strategies.md).

### Output

An evidence summary listing all findings, organized by source (stack trace, code inspection, git history, logs).

</investigation_phase>

---

## Phase 3: Hypothesize & Test

<investigation_phase id="3" name="hypothesize-and-test">

**Goal:** Form ranked hypotheses about the root cause and test each with minimal, reversible experiments. Identify the root cause in 3 or fewer hypotheses.

### 3a. Form Hypotheses

Based on Phase 2 evidence, generate up to 3 hypotheses ranked by likelihood:

```
H1 (most likely): <root cause theory> — Evidence: <what supports this>
H2 (possible):    <alternative theory> — Evidence: <what supports this>
H3 (unlikely):    <edge case theory>   — Evidence: <what supports this>
```

Each hypothesis must:
- Explain ALL observed symptoms (not just some)
- Be testable with a specific, minimal experiment
- Point to a specific location in the code (file + function/line)

If a hypothesis involves a perceived constraint ("we can't change X"), classify it per [../shared-references/barrier-taxonomy.md](../shared-references/barrier-taxonomy.md). Assumed constraints may reveal simpler fix paths.

### 3b. Test Hypotheses

For each hypothesis, starting with H1:

1. **Design the experiment** — what is the smallest change or check that confirms or refutes this hypothesis?
   - Read a specific value or state
   - Add a temporary assertion or log (revert after)
   - Run a targeted test with modified input
   - Check a specific condition in the code

2. **Run the experiment** — execute and record the result

3. **Evaluate** — does the result confirm or refute the hypothesis?
   - **Confirmed**: proceed to Phase 4 (Fix & Verify)
   - **Refuted**: record why, move to next hypothesis
   - **Inconclusive**: refine the experiment or gather more evidence

### 3c. Escalation

If all 3 hypotheses are refuted:
- Revisit Phase 2 evidence — look for missed clues
- Expand the investigation scope (check upstream callers, downstream effects)
- Form 1-2 new hypotheses based on expanded evidence
- If still stuck after 5 total hypotheses, escalate to the user with a full evidence report

For complex bug delegation to /acit:de-diagnose, see [references/complex-bug-delegation.md](references/complex-bug-delegation.md).

## Phase 4: Fix & Verify

<investigation_phase id="4" name="fix-and-verify">

**Goal:** Apply the root cause fix, verify it resolves the failure, and confirm no regressions.

### 4a. Design the Fix

- Target the ROOT CAUSE, not the symptom
- Prefer the smallest change that fixes the underlying issue
- If the fix requires structural changes, document why the minimal approach is insufficient
- Check if similar code elsewhere has the same bug (pattern search with Grep or Serena)

### 4b. Apply the Fix

- Make the code change
- If the fix involves multiple files, change them all before testing

### 4c. Verify the Fix

1. **Run the original reproduction** — confirm the bug is fixed
2. **Run the related test suite** — confirm no new failures
3. **Run the broader test suite** — confirm no regressions in other areas
4. **Edge case check** — test boundary conditions related to the fix

Use the 5-step evidence gate for each verification:
1. Identify the verification command
2. Run it
3. Read the full output
4. Verify the output supports the claim
5. State the result with evidence

### 4d. Regression Check

Verify the fix does not introduce new issues:
- Run the full test suite (or the relevant subset if full suite is too slow)
- Check that related functionality still works
- If the fix changes a public interface, check all callers

### 4e. Report

Summarize the debugging session:

```
Root Cause: <one-line summary>
Location: <file:line or function>
Fix: <what was changed and why>
Verification: <test results>
Regression: <test suite results>
```

</investigation_phase>

---

## Constraints

- **Never guess-fix** — every fix must trace to a confirmed root cause hypothesis
- **Root cause in 3 hypotheses** — if 3 fail, expand scope; if 5 total fail, escalate
- **Evidence gate required** — all verification claims need the 5-step evidence process
- **Minimal changes** — fix the root cause with the smallest correct change
- **No symptom patches** — suppress-error, try-catch-ignore, and "just retry" are not fixes
- **Revert experiments** — any temporary debug instrumentation must be removed before the final fix
- **3-attempt rule** — if a fix attempt fails verification 3 times, stop and reassess the hypothesis
## Rationalization Resistance

### Iron Laws

1. **NEVER guess-fix.** Every fix must trace back to a confirmed root cause through the hypothesis-test cycle.
2. **NEVER skip reproduction.** If you can't reproduce it, you can't verify the fix.

### Rationalization Table

| Excuse the Model Generates | Reality |
|---|---|
| "I can see the bug, obvious fix" | Obvious fixes often mask deeper issues. Follow the hypothesis-test cycle. |
| "Can't reproduce, but I know the cause" | No reproduction = no verification. Invest in reproduction first. |
| "The fix works, no need for regression tests" | Fixes that break other things are worse than the original bug. |
| "This is a simple typo/off-by-one" | Even simple bugs need reproduce → observe → hypothesize → fix. |

### Red Flags

- "If you find yourself applying a fix without testing a hypothesis first, STOP." → Hypothesize, then test, then fix.
- "If you find yourself on your 4th hypothesis without progress, STOP." → Escalate to /acit:de-diagnose.

## Integration

| Direction | Skills |
|-----------|--------|
| **Called By** | `run` (Step 3.10), user directly |
| **Calls** | `de-diagnose` (escalation) |
| **Consumes** | Bug description, codebase, test output |
| **Produces** | Fix (code changes + commits), debug evidence log |

## Error Recovery

See [references/error-recovery.md](references/error-recovery.md) for the full error recovery table.

## Edge Cases

See [references/edge-cases.md](references/edge-cases.md) for edge case handling.

## Session Artifacts

| Artifact | Location | Created By | Consumed By |
|----------|----------|------------|-------------|
| Debug report | Inline presentation | This skill (Phase 4e) | de-implement (apply fix), de-review (verify fix) |
| Reproduction steps | Inside debug report | This skill (Phase 1) | QA team, future debugging |
| Root cause analysis | Inside debug report | Root cause analyst agent | Knowledge base (if pattern is novel) |

## References

- **[Debugging Methodology](references/debugging-methodology.md)** — Scientific debugging framework, logging strategies, bisect approach, common bug pattern catalog, advanced debugging patterns (memory leaks, async/concurrent, network), browser debugging
- **[Root Cause Analyst](../../agents/root-cause-analyst.md)** — Forensic investigator agent for deep root cause analysis
- **[Barrier Taxonomy](../shared-references/barrier-taxonomy.md)** — Constraint classification: assumed, mutable, temporal, immutable
