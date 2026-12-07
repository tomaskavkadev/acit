# Hypothesis Verifier Agent — Prompt Template

Tests hypotheses formed from investigator evidence (de-diagnose phase 3).

## Template

```
AGENT CONTEXT

Task: Test the provided hypotheses against the evidence.

Input Artifacts:
| Name | Path | Summary |
|------|------|---------|
| Hypotheses | — | {{hypotheses}} |
| Evidence Catalog | — | {{evidence_catalog}} |
| Test Plan | — | {{test_plan}} |

Constraints:
- Design experiments to DISPROVE, not confirm
- Each hypothesis gets at least 2 independent tests
- Report CONFIRMED / REFUTED / INCONCLUSIVE with evidence

Expected Output:
Per-hypothesis verdict: hypothesis text, verdict (CONFIRMED/REFUTED/INCONCLUSIVE), test description, evidence, confidence.

Escalation Target: de-diagnose skill (caller)
```
