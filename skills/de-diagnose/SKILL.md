---
name: de-diagnose
description: >
  Use when a bug involves multiple subsystems, has intermittent behavior, or when
  de-debug has exhausted 3+ hypotheses without finding root cause. Also use when
  the user says "this is a complex bug", "I can't figure this out", or "multiple
  systems are involved". Triggers on /acit:de-diagnose <description>.
disable-model-invocation: true
argument-hint: "<bug description>"
license: MIT
compatibility: Claude Code, Codex CLI, Antigravity CLI. Optional tools are used when installed.
metadata:
  acit-domain: de
  acit-tier: frontier
  acit-side-effects: none
effort: high
---

# de-diagnose — Multi-Agent Diagnosis Pipeline

## Overview

A rigorous 3-agent pipeline for complex bugs that separates evidence collection, hypothesis testing, and fix design to prevent confirmation bias. Each agent has a distinct role and never crosses into another's domain.

```
/acit:de-diagnose <bug description>
```

Use this when:
- The bug involves multiple subsystems or integration boundaries
- The failure is intermittent or environment-specific
- `de-debug` has refuted 3+ hypotheses without finding the root cause
- The bug has high business impact and requires methodical investigation

## When NOT to Use

- **Simple, reproducible bug** → use `/acit:de-debug` (single-agent is faster for straightforward bugs)
- **Feature implementation** → use `/acit:de-implement`
- **Code review findings** → use `/acit:de-review`
- **Performance diagnostics** → start with `/acit:qa-test`, then `/acit:de-debug` if specific issue found

## Workflow

| Phase | Name | Agent | Mode | Description |
|-------|------|-------|------|-------------|
| 1 | **Load Context** | — | Autonomous | Gather bug description, related code, environment context |
| 2 | **Investigate** | investigator | Autonomous | Collect evidence, build evidence matrix, generate hypotheses |
| 3 | **Verify** | hypothesis-verifier | Autonomous | Test hypotheses using ACH, confirm or refute each |
| 4 | **Design Solution** | solution-designer | Autonomous | Design 2-3 fix options with tradeoffs |
| 5 | **AC Review** | — | Interactive | Present diagnosis + fix recommendation to AC |
| 6 | **Apply Fix** | — | Handoff | Hand off to de-implement or apply directly |

---

## Phase 1: Load Context

Gather everything needed for the investigation:

1. **Parse the bug description** — extract error messages, failing tests, reproduction steps, affected users/systems
2. **Locate related code** — identify files, modules, and subsystems mentioned in the bug report
3. **Gather environment context** — OS, runtime versions, recent deployments, configuration changes
4. **Check prior debugging** — if this comes from `de-debug` escalation, load the failed hypotheses and evidence collected so far

Prepare context document per [shared-references/context-protocol.md](../shared-references/context-protocol.md) for the investigator agent.

---

## Phase 2: Investigate

**Agent:** [investigator](../../agents/investigator.md)

Prepare context document:
- Task: "Collect evidence for this bug and produce ranked hypotheses: <bug summary>"
- Input Artifacts: bug report, related code paths, prior debugging evidence (if any)
- Constraints: Evidence collection only — do not test hypotheses
- Expected Output: Investigation report with:
  - **Evidence Map** — what was observed (symptoms × subsystems matrix)
  - **Absence Map** — what was EXPECTED but NOT found (missing symptoms, absent errors, silent failures)
  - Reproduction record, 3-5 ranked hypotheses
- Escalation Target: AC

The investigator:
1. Establishes a reliable reproduction
2. Collects evidence without forming conclusions
3. Builds an evidence matrix (symptoms × subsystems)
4. Produces 3-5 ranked hypotheses with evidence for and against each

**If the investigator cannot reproduce the bug** after 5 attempts, present findings to AC and ask for additional context before proceeding.

---

## Phase 3: Verify

**Agent:** [hypothesis-verifier](../../agents/hypothesis-verifier.md)

Prepare context document:
- Task: "Apply ACH to verify or refute these hypotheses for the bug: <bug summary>"
- Input Artifacts: investigation report (reproduction record, evidence matrix, hypotheses)
- Constraints: Design experiments to disprove — confirmation bias is the enemy
- Expected Output: Verification report with:
  - **Confirmation Attempts** + **Disconfirmation Attempts** per hypothesis
  - **Crux Statement** — the single claim that most changes the diagnosis ("If [X] then root cause shifts from H1 to H2")
  - ACH matrix with experiment results, verdict per hypothesis
- Escalation Target: investigator (if all refuted) or AC (if inconclusive)

The verifier:
1. Builds an ACH matrix (evidence × hypotheses, marking C/I/N)
2. Designs minimal disproving experiments
3. Executes experiments, starting with most-likely-to-eliminate
4. Declares CONFIRMED / REFUTED / INCONCLUSIVE per hypothesis

**Feedback loop:** If all hypotheses are refuted, the verifier returns to the investigator for expanded evidence collection. This loop runs at most 2 times before escalating to the AC.

---

## Phase 4: Design Solution

**Agent:** [solution-designer](../../agents/solution-designer.md)

Prepare context document:
- Task: "Design fix options for confirmed root cause: <root cause summary>"
- Input Artifacts: verification report (confirmed hypothesis, ACH matrix), investigation report
- Constraints: Present 2-3 options with tradeoffs, search for similar patterns
- Expected Output: Solution design with:
  - **Primary Fix** — recommended option with tradeoffs
  - **Simpler Alternative** — AHA check: is there a fundamentally simpler approach?
  - **What Breaks If Wrong** — failure mode if root cause identification is incorrect
  - Tradeoff matrix
- Escalation Target: AC

The solution designer:
1. Designs 2-3 fix options (minimal → comprehensive)
2. Searches for similar code patterns that may have the same bug
3. Builds a tradeoff matrix (scope, risk, effort, maintainability)
4. Recommends one option with rationale

---

## Phase 5: AC Review

Present the complete diagnosis to the AC:

```
DIAGNOSIS COMPLETE

Bug: <one-line summary>
Root Cause: <confirmed root cause>
Confidence: <percentage from verifier>

Evidence Summary:
<2-3 key evidence items that confirmed the root cause>

Fix Options:
<Option A, B, C summaries with tradeoffs>

Similar Patterns Found: <N locations>

Recommendation: Option <X>
Rationale: <why>

Decision needed:
- Approve Option A / B / C
- Request more investigation
- Apply fix manually
```

Wait for explicit AC decision before proceeding.

---

## Phase 6: Apply Fix

Based on AC decision:

| Decision | Action |
|----------|--------|
| **Approve Option X** | Hand off to `de-implement` with the fix specification, or apply directly if the fix is small (< 20 lines) |
| **Request more investigation** | Return to Phase 2 with expanded scope |
| **Apply fix manually** | Provide the fix specification and let the AC handle it |

---

## Constraints

- **Separation of concerns** — each agent stays in its lane: investigator collects, verifier tests, designer designs. No crossing.
- **Evidence chain** — every conclusion traces back to specific evidence items with file:line references
- **No confirmation bias** — the verifier designs experiments to DISPROVE, not confirm
- **AC gates** — diagnosis results are presented to the AC before any fix is applied
- **Max 2 investigation cycles** — if the investigator-verifier loop runs twice without confirmation, escalate to AC
- **Escalation protocol** — follow [shared-references/escalation-protocol.md](../shared-references/escalation-protocol.md) for all escalations
- **Context protocol** — follow [shared-references/context-protocol.md](../shared-references/context-protocol.md) for all agent context passing
- **Structurally distinct outputs** — each agent MUST use its required output shape. Investigator produces maps (Evidence Map + Absence Map), verifier produces attempt pairs + Crux Statement, designer produces options + Simpler Alternative + What Breaks If Wrong. Different shapes prevent accidental convergence on the same interpretation.
## Rationalization Resistance

### Iron Laws

1. **NEVER let the solution-designer see the investigator's raw evidence** before hypothesis-verifier validates. Separation prevents confirmation bias.
2. **NEVER skip the AC review** before applying the fix. The AC approves the diagnosis and fix plan.

### Rationalization Table

| Excuse the Model Generates | Reality |
|---|---|
| "The investigator already found the cause" | Evidence ≠ verified root cause. Hypothesis-verifier must validate. |
| "All three agents agree, no need for AC review" | AC review is mandatory. Agent consensus doesn't replace human approval. |
| "This could be solved with de-debug" | If you're in de-diagnose, de-debug's limits were already hit. |

### Red Flags

- "If you find yourself sharing context between investigator and solution-designer directly, STOP." → Route through hypothesis-verifier.
- "If you find yourself applying a fix without AC approval, STOP." → Present the diagnosis; wait for approval.

## Integration

| Direction | Skills |
|-----------|--------|
| **Called By** | `de-debug` (escalation), user directly |
| **Calls** | `investigator` (agent), `hypothesis-verifier` (agent), `solution-designer` (agent) |
| **Consumes** | Bug description, prior debug evidence |
| **Produces** | Diagnosis report, fix plan, code changes (after AC approval) |

## Error Recovery

| Situation | Detection | Response | Escalation |
|-----------|-----------|----------|------------|
| Investigator cannot reproduce | 5 failed reproduction attempts | Present evidence to AC, ask for more context | AC provides environment details or declares unreproducible |
| All hypotheses refuted | Verifier refutes all 3-5 hypotheses | Return to investigator for expanded evidence (max 2 cycles) | After 2 cycles, escalate to AC with full evidence package |
| Root cause is in external dependency | Investigation leads outside codebase | Document evidence, check library issues/changelogs | Recommend: pin version, workaround, or replacement |
| Fix requires architectural changes | Solution designer flags scope expansion | Present tradeoff analysis showing why local fix fails | AC decides whether to approve expanded scope |
| Verifier experiments cause side effects | Unexpected state changes during testing | Revert to clean state, document what happened | If revert fails, escalate immediately |
## Session Artifacts

| Artifact | Location | Created By | Consumed By |
|----------|----------|------------|-------------|
| Investigation report | Inline | Investigator agent | Hypothesis-verifier, AC review |
| ACH matrix | Inline | Hypothesis-verifier agent | Solution-designer, AC review |
| Solution design | Inline | Solution-designer agent | AC review, de-implement |

## References

- **[solution-designer Prompt Template](../shared-references/agent-templates/solution-designer-prompt.md)** — Structured prompt template with {{placeholder}} variables

- **[hypothesis-verifier Prompt Template](../shared-references/agent-templates/hypothesis-verifier-prompt.md)** — Structured prompt template with {{placeholder}} variables

- **[investigator Prompt Template](../shared-references/agent-templates/investigator-prompt.md)** — Structured prompt template with {{placeholder}} variables

- **[ACH Methodology](references/ach-methodology.md)** — Analysis of Competing Hypotheses methodology with worked examples
- **[Investigator Agent](../../agents/investigator.md)** — Evidence collector: reproduction, evidence matrix, hypotheses
- **[Hypothesis Verifier Agent](../../agents/hypothesis-verifier.md)** — Devil's Advocate: ACH matrix, disproving experiments, verdicts
- **[Solution Designer Agent](../../agents/solution-designer.md)** — Fix architect: options, tradeoffs, similar-pattern search
- **[Escalation Protocol](../shared-references/escalation-protocol.md)** — Three-tier escalation framework
- **[Context Protocol](../shared-references/context-protocol.md)** — Structured context passing between agents
