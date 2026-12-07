# Barrier Taxonomy — Blocker Classification

## Purpose

Not all blockers are equal. This taxonomy forces explicit classification of every obstacle so teams stop treating assumptions as immutable facts. The default is **Assumed** — the burden of proof is on immutability, not on questioning.

---

## The Four Types

| Type | Definition | Burden of Proof | Example |
|------|-----------|----------------|---------|
| **Assumed** | Nobody questioned it; treated as given by default | On immutability — prove it CAN'T change | "We can't use that API" (says who?) |
| **Mutable** | Real obstacle, but changeable with effort | On effort estimate — how hard to change? | "The database doesn't support JSON" (migrate?) |
| **Temporal** | Immutable today, but timeline-bound | On timeline — when does it expire? | "Budget is frozen until Q3" |
| **Immutable** | Hard proof exists: physics, law, signed contract | On the prover — show the evidence | "GDPR requires data residency in EU" |

**Default classification is Assumed** until evidence upgrades it. This biases toward action.

---

## The Three-Question Test

For every blocker surfaced in any skill:

1. **"Says who?"** — Who declared this a blocker? Is it the AC, a team member, a document, or an assumption?
2. **"Based on what evidence?"** — Is there a link, document, test result, or contract? Or is it hearsay?
3. **"When was this last tested?"** — Constraints expire. A blocker from 6 months ago may no longer apply.

---

## Classification Rules

- Default type is **Assumed** until evidence upgrades it
- Only the AC can declare something **Immutable** without documentary evidence
- Every **Temporal** blocker gets a re-check date
- **Mutable** blockers must include an effort estimate (LOW / MEDIUM / HIGH) to change them
- Reclassification is allowed and encouraged as new evidence emerges

---

## Output Format

When classifying blockers in any skill, use this table format:

| Blocker | Type | Says Who | Evidence | Last Tested | Effort to Change |
|---------|------|----------|----------|-------------|-----------------|
| <blocker description> | Assumed / Mutable / Temporal / Immutable | <source> | <link/doc/none> | <date or "never"> | LOW / MED / HIGH / N/A |

---

## Target Skills

Skills that reference this taxonomy and require blocker classification:

- **bp-validate** — Phase 4 Synthesis: blockers in the market or competitive landscape
- **bp-pivot** — Phase 2 Diagnose: every "can't do X" gets the three-question test
- **de-architecture** — Phase 4 Architecture Decisions: constraints cited in decision rationales
- **de-debug** — Phase 3 Hypothesize & Test: perceived constraints that may hide simpler fix paths
- **pipeline** — Phase 5 Hardening Gate: blockers found by Skeptical Implementer pass
