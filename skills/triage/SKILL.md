---
name: triage
description: >
  Use when the user has a small task (XS or S size) that doesn't need full pipeline
  orchestration, wants quick execution with minimal process overhead, or needs a fast
  bug fix or minor feature. Also use when the user says "quick fix", "small change",
  "just do this", or describes something that sounds like a 1-2 hour task.
  Triggers on /acit:triage <task>.
disable-model-invocation: true
argument-hint: "<task description>"
license: MIT
compatibility: Claude Code, Codex CLI, Antigravity CLI. Optional tools are used when installed.
metadata:
  acit-domain: core
  acit-tier: fast
  acit-side-effects: none
effort: low
---

# triage — Quick-Path Task Execution

## Overview

A fast-track entry point for small tasks. Classifies the task by T-shirt size (XS/S/M/L/XL) and either executes it through a streamlined pipeline or redirects to the full orchestrator.

```
/acit:triage <task description>
```

## When NOT to Use

- **Medium or larger task** → will be auto-redirected to `/acit:run` or `/acit:de-implement`
- **Need full project pipeline** → use `/acit:run` (triage is the fast path)
- **Just requirements, no build** → use `/acit:de-brainstorm` (triage includes execution)
- **Diagnosis of a complex bug** → use `/acit:de-diagnose` (triage is for known-scope fixes)
- **No codebase context** → use `/acit:run` for greenfield projects

## Workflow

| Phase | Name | Mode | Description |
|-------|------|------|-------------|
| 1 | **Scale Assessment** | Autonomous | Invoke scale-analyzer to classify the task |
| 2 | **Route Decision** | Autonomous/Redirect | XS/S → continue. M/L/XL → redirect to full pipeline. |
| 3 | **Minimal Criteria** | Interactive | Define 1-3 acceptance criteria for the small task |
| 4 | **Execute** | Autonomous | Invoke de-implement with simplified scope |
| 5 | **Verify** | Autonomous | Run de-review on changed files, run relevant tests |
| 6 | **Update Brain** | Autonomous | Update .acit/ workspace files |

---

## Workflow Protocol

This skill must behave as a quick workflow, not a one-shot implementation jump.

- Present the classification result before routing. Do not jump directly from Phase 1 into execution.
- Use the transition format in [../shared-references/workflow-protocol.md](../shared-references/workflow-protocol.md) between phases.
- If triage redirects the task to another skill, that redirect is the completion output and must include the recommended next command.
- If the task stays in triage, Phase 3 is a hard pause for AC approval before execution.
- End with `Recommended next:` so the AC knows whether the task is done or should continue in `/acit:run` or another skill.

## Phase 1: Scale Assessment

Invoke the [scale-analyzer](../../agents/scale-analyzer.md) agent with the task description and codebase context.

Prepare context document per [shared-references/context-protocol.md](../shared-references/context-protocol.md):
- Task: "Classify the scale of this task: <task description>"
- Input Artifacts: codebase root, any referenced files
- Expected Output: T-shirt size classification with evidence

---

## Phase 2: Route Decision

| Classification | Action |
|---------------|--------|
| **XS** | Continue to Phase 3. Minimal pipeline: criteria → implement → verify. |
| **S** | Continue to Phase 3. Minimal pipeline: criteria → implement → review → verify. |
| **M** | Redirect: "This task is Medium-sized. Use `/acit:run` for the full pipeline or `/acit:de-implement` for direct implementation." |
| **L** | Redirect: "This task is Large-sized and requires the full pipeline with ADR review. Use `/acit:run`." |
| **XL** | Redirect: "This task is XL-sized and requires architecture review + design doc. Use `/acit:run`." |
| **Borderline** | Present both options to the AC: "Scale-analyzer classified this as borderline S/M. Run quick-path (S) or full pipeline (M)?" |

If the scale-analyzer's confidence is below 70%, always present the classification to the AC for confirmation before proceeding.

Present the route decision explicitly:

```text
Completed: Phase 1 — Scale Assessment
Outcome: Classified as <size> with <confidence>% confidence

Next: Phase 2 — Route Decision
Why now: The route determines whether triage is still the correct workflow.
Need from AC: confirm route | choose quick-path vs full pipeline
```

---

## Phase 3: Minimal Criteria

For XS/S tasks, define 1-3 acceptance criteria:

```
TRIAGE ACCEPTANCE CRITERIA

Task: <task description>
Scale: XS | S

Criteria:
1. <specific, verifiable criterion>
2. <specific, verifiable criterion>
3. <specific, verifiable criterion> (if needed)

Approve? (yes / adjust / reject)
```

AC approval is required before execution. These criteria are simpler than full outcome acceptance criteria but still verifiable.

---

## Phase 4: Execute

Invoke `de-implement` with the task description and approved criteria.

For **XS** tasks:
- Skip discussion and research phases
- Single task (no decomposition needed)
- Atomic commit

For **S** tasks:
- Brief discussion phase if ambiguity exists
- 1-3 tasks maximum
- Atomic commits per task

---

## Phase 5: Verify

For **XS** tasks:
- Run relevant tests (`npm test`, `pytest`, or equivalent)
- Verify the change matches acceptance criteria
- No formal de-review (the change is too small to warrant multi-agent review)

For **S** tasks:
- Run `de-review` on changed files (quality-only mode — skip spec compliance if no formal spec)
- Run `qa-test` in lightweight mode (functional tests only, skip non-functional)
- Verify against acceptance criteria

Apply the 5-step evidence gate for all verification claims: (1) Identify the verification command, (2) Run it, (3) Read the output, (4) Verify the output supports the claim, (5) Only then state PASS or FAIL.

---

## Phase 6: Update Brain

1. If an `.acit/outcomes/` workspace exists for the current project:
   - Update `tasks.md` with the triage task and its status
   - Update `orchestrator-state.md` if this task relates to an active feature
2. If no workspace exists:
   - Do NOT create a full outcome workspace for XS/S tasks
   - Log the completion in the git commit message

3. Show completion summary:

```text
TRIAGE COMPLETE

Result:
- Task classification: XS | S
- Acceptance criteria: PASS | FAIL

Recommended next:
1. If complete: continue with the next small task or return to /acit:run for the parent outcome
2. If scope expanded: /acit:run <task> or /acit:de-implement <name>
```

---

## Constraints

- **AC approval required** — even for XS tasks, the AC approves criteria before execution
- **Scale assessment first** — never skip the scale-analyzer. If it classifies M/L/XL, redirect.
- **No scope creep** — if execution reveals the task is larger than XS/S, stop and redirect to full pipeline
- **Brain updates** — if an active .acit workspace exists, update it. Don't create one just for triage.
- **Escalation protocol** — follow [shared-references/escalation-protocol.md](../shared-references/escalation-protocol.md) for all escalations
- **Evidence gate** — all verification claims require the 5-step evidence process
- **Route must be explicit** — always tell the AC whether triage is continuing or redirecting, and what command comes next
## Rationalization Resistance

### Iron Laws

1. **NEVER skip scale assessment.** Every task gets classified before routing — no exceptions.
2. **NEVER execute M/L/XL tasks through triage.** Redirect to the full pipeline immediately.

### Rationalization Table

| Excuse the Model Generates | Reality |
|---|---|
| "The user said it's small" | The user's estimate is input, not classification. Run scale-analyzer. |
| "It looks simple from the description" | Description complexity ≠ implementation complexity. Classify first. |
| "Skipping review for a tiny change saves time" | de-review still runs for S tasks. Even XS changes can introduce bugs. |
| "This M-sized task can squeeze through triage" | No. Redirect to /acit:run. Triage is for XS/S only. |

### Red Flags

- "If you find yourself executing without scale assessment, STOP." → Classify first, always.
- "If you find yourself thinking 'this M-sized task can squeeze through triage', STOP." → Redirect to /acit:run.

## Integration

| Direction | Skills |
|-----------|--------|
| **Called By** | User directly, `run` (for XS/S features in Stage 3) |
| **Calls** | `scale-analyzer` (agent), `de-implement`, `de-review` |
| **Consumes** | Task description, `.acit/outcomes/*/` workspace |
| **Produces** | Updated `.acit/outcomes/<slug>/tasks.md`, code changes |

## Error Recovery

| Situation | Detection | Response | Escalation |
|-----------|-----------|----------|------------|
| Scale-analyzer classifies as M/L/XL | Classification result | Redirect to full pipeline with explanation | N/A — intentional redirect |
| Task scope expands during execution | More files touched than XS/S allows | Stop execution, reclassify, redirect if needed | Present scope expansion to AC |
| Verification fails 3 times | 3 consecutive failures | Invoke de-debug for root cause analysis | If de-debug also fails, escalate to AC |
| Scale-analyzer confidence < 70% | Low confidence in classification | Present classification to AC for confirmation | AC decides pipeline path |
## References

- **[Triage Criteria](references/triage-criteria.md)** — Detailed T-shirt size boundary definitions with examples
- **[Scale Analyzer Agent](../../agents/scale-analyzer.md)** — Rapid scope assessment specialist
- **[Escalation Protocol](../shared-references/escalation-protocol.md)** — Three-tier escalation framework
- **[Context Protocol](../shared-references/context-protocol.md)** — Structured context passing between agents
- **[Workflow Protocol](../shared-references/workflow-protocol.md)** — Canonical phase transition, redirect, and completion output contract
