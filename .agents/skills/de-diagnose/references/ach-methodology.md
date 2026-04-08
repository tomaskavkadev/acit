# Analysis of Competing Hypotheses (ACH) Methodology

Reference for the hypothesis-verifier agent. ACH is a structured analytical technique that evaluates multiple hypotheses simultaneously against all available evidence.

## Core Principle

Instead of picking one hypothesis and looking for confirming evidence (confirmation bias), ACH evaluates ALL hypotheses against ALL evidence simultaneously. The key insight: **evidence that is inconsistent with a hypothesis is far more diagnostic than evidence that is consistent.**

## The ACH Matrix

The central tool is a matrix where:
- **Rows** = evidence items (observations, test results, experiments)
- **Columns** = hypotheses
- **Cells** = how the evidence relates to the hypothesis

### Cell Values

| Value | Meaning | Symbol |
|-------|---------|--------|
| **Consistent** | This evidence is expected if this hypothesis is true | C |
| **Inconsistent** | This evidence contradicts this hypothesis | I |
| **Neutral** | This evidence neither supports nor contradicts | N |

### Reading the Matrix

- A hypothesis with MANY inconsistencies is likely wrong → REFUTE it
- A hypothesis with FEW inconsistencies and many consistencies is the strongest candidate
- Neutral evidence is noise — it doesn't help distinguish between hypotheses
- **Consistent evidence is WEAK** — most evidence is consistent with multiple hypotheses
- **Inconsistent evidence is STRONG** — it eliminates hypotheses

## Worked Example: API Timeout Bug

### Setup

Bug report: "API endpoint `/api/users` returns 504 after ~30 seconds, but only during peak hours."

Evidence collected by investigator:
- E1: Error logs show connection pool exhaustion at failure time
- E2: Database query for `/api/users` takes 2ms in isolation
- E3: Server CPU stays below 40% during failures
- E4: Other endpoints (`/api/products`) work fine during failures
- E5: Connection pool size is set to 10, max concurrent users is ~200

Hypotheses:
- H1: Database query is slow under load
- H2: Connection pool is undersized for concurrent demand
- H3: Memory leak causes garbage collection pauses

### ACH Matrix

| Evidence | H1: Slow query | H2: Pool undersized | H3: Memory leak |
|----------|---------------|-------------------|-----------------|
| E1: Pool exhaustion logs | C | C | N |
| E2: Query takes 2ms in isolation | I | C | N |
| E3: CPU below 40% | N | C | I |
| E4: Other endpoints work | I | C | N |
| E5: Pool=10, users=200 | N | C | N |
| **Inconsistencies** | **2** | **0** | **1** |

### Analysis

- **H1** has 2 inconsistencies (query is fast, other endpoints work) → REFUTE
- **H3** has 1 inconsistency (CPU is low, no GC pauses expected) → likely REFUTE, but design an experiment
- **H2** has 0 inconsistencies and 5 consistencies → strongest candidate

### Disproving Experiments

Design experiments to disprove H2 (the strongest hypothesis), because if we can't disprove it, it's likely correct:

1. **Experiment for H2:** Temporarily increase pool size to 50 and re-test under load. If timeouts persist, H2 is refuted.
2. **Experiment for H3:** Monitor memory during peak hours. If memory is stable, H3 is refuted.

### Results

- Exp 1: Pool increased to 50, timeouts disappeared → H2 is NOT refuted (strong confirmation)
- Exp 2: Memory stable during peak → H3 is REFUTED

### Verdict

- H1: REFUTED (2 inconsistencies)
- H2: CONFIRMED (0 inconsistencies, experiment confirmed)
- H3: REFUTED (1 inconsistency + experiment refuted)

Root cause: Connection pool undersized for concurrent demand.

## Process Steps

1. **List all hypotheses** — include unlikely ones. Don't prematurely filter.
2. **List all evidence** — observations, test results, and known facts.
3. **Fill the matrix** — mark each cell C, I, or N. Be honest about N — don't stretch evidence to fit.
4. **Focus on inconsistencies** — hypotheses with the most I marks are weakest.
5. **Design disproving experiments** — target the STRONGEST hypothesis. If you can't disprove it, it's likely correct.
6. **Run experiments, update matrix** — add new rows for experiment results.
7. **Declare verdicts** — CONFIRMED (0-1 I, experiment supports), REFUTED (2+ I), INCONCLUSIVE (mixed).

## Common Mistakes

| Mistake | Why it's wrong | Fix |
|---------|---------------|-----|
| Only testing the most likely hypothesis | Confirmation bias — you'll find evidence that fits | Test all hypotheses simultaneously with ACH matrix |
| Treating consistent evidence as proof | Consistent evidence is weak — it fits many hypotheses | Focus on inconsistencies instead |
| Stopping after first confirmation | Other hypotheses might also be consistent | Continue until all others are refuted or the ACH matrix clearly distinguishes |
| Designing confirming experiments | "Let me prove H1 is right" wastes time | Design experiments that would DISPROVE the strongest hypothesis |
| Ignoring inconvenient evidence | Dropping evidence that contradicts your favorite theory | Every piece of evidence goes in the matrix, even if it hurts |
