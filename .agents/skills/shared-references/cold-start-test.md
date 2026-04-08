# Cold Start Test — Plan Self-Sufficiency Checklist

## Purpose

Can a fresh agent execute this plan from the artifact alone, with no conversation context, no oral history, no tribal knowledge? If not, the plan has gaps that will cause execution failures.

---

## The Checklist

| # | Check | Pass Criterion |
|---|-------|---------------|
| 1 | **Goal clarity** | The plan states what "done" looks like in measurable terms |
| 2 | **Scope boundary** | In-scope and out-of-scope are explicitly listed |
| 3 | **Input availability** | Every required input artifact exists and is referenced by path |
| 4 | **Step sequencing** | Steps are ordered with dependencies stated; no implicit "you know what comes next" |
| 5 | **Decision points** | Every decision point names who decides and what the options are |
| 6 | **Acceptance criteria** | Each stage has pass/fail criteria — no subjective "looks good" gates |
| 7 | **Constraint visibility** | Hard constraints (budget, timeline, tech, compliance) are in the plan, not in conversation history |

---

## Verdicts

| Verdict | Condition | Action |
|---------|-----------|--------|
| **PASS** | All 7 checks met | Plan is self-sufficient. Proceed to AC Review. |
| **FAIL (fixable)** | 1-2 checks fail | List what is missing. Fix gaps before AC Review. |
| **FAIL (structural)** | 3+ checks fail | Plan needs rework, not patching. Return to Design Sequence. |

---

## When to Run

- After Hardening Gate passes in `pipeline/SKILL.md`, before AC Review
- NOT required for XS/S Targeted Tasks (scope too small to justify)

## Output Format

```text
COLD START TEST: PASS | FAIL (fixable) | FAIL (structural)

| # | Check | Result | Gap (if FAIL) |
|---|-------|--------|---------------|
| 1 | Goal clarity | PASS / FAIL | <what is missing> |
| 2 | Scope boundary | PASS / FAIL | <what is missing> |
| 3 | Input availability | PASS / FAIL | <what is missing> |
| 4 | Step sequencing | PASS / FAIL | <what is missing> |
| 5 | Decision points | PASS / FAIL | <what is missing> |
| 6 | Acceptance criteria | PASS / FAIL | <what is missing> |
| 7 | Constraint visibility | PASS / FAIL | <what is missing> |
```
