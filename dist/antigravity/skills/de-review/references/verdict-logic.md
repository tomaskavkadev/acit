# Verdict Logic — de-review

### Verdict Logic

The overall verdict is determined by the worst result across all stages:

| Condition | Overall |
|-----------|---------|
| Any stage reports **FAIL** | **FAIL** |
| Stage 1 reports **PARTIAL** (no other FAIL) | **WARN** |
| Any stage reports **WARN** (no FAIL or PARTIAL) | **WARN** |
| All stages report **PASS** or **SKIPPED** | **PASS** |

Stage-specific rules:
- **Stage 1 (Spec Compliance):** SKIPPED counts as neutral — does not affect overall verdict
- **Stage 3 (Overengineering):** FAIL here means significant complexity that harms maintainability; WARN means minor gold-plating
- **Stage 4 (Specialized Audits):** Sub-agents that are skipped (not applicable) count as neutral. The stage verdict is the worst of its sub-agent verdicts.

</review_stage>

---

