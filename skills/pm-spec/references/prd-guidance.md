# PRD Section Guidance

Detailed guidance for writing each section of the product spec, including prioritization frameworks and user story mapping patterns. Split from the main PRD template for readability.

---

## Section Guidance

### Problem Statement

The problem statement grounds the entire spec. If it's wrong, every requirement derived from it is wrong. Source it from upstream skills (pm-discovery, ur-research) rather than inventing it. If no upstream input exists, extract it from the AC during Phase 2.

### Scope Sections

The MVP/Full/Out split is the most important decision in the spec. MVP scope drives Must-priority FRs. Full scope drives Should/Could FRs. Out of Scope prevents the most common spec failure: assumption drift where different people assume different scope boundaries.

### FR Quality Checks

Before finalizing FRs, verify:

- **Atomicity:** Each FR maps to 1-3 implementation tasks. A developer should be able to read one FR and know what to build without cross-referencing other FRs.
- **Testability:** Each FR's acceptance can be verified by running a command, checking a metric, or reviewing an artifact.
- **Traceability:** Each FR traces to a scope decision or AC criterion. If an FR has no source, either the scope discussion missed something or the FR is scope creep.
- **Independence:** FRs within the same dependency layer should be implementable in parallel. If two FRs in the same layer have implicit ordering, they belong in different layers.

### NFR Measurement

Every NFR needs a measurement method. "The system should be fast" is not a requirement. "API responses complete in < 200ms at p95 under 100 concurrent users" is a requirement. If you can't measure it, you can't verify it, and it will be ignored.

### Traceability Matrix

The matrix serves two purposes:
1. **Forward traceability:** Every scope decision and AC criterion has at least one requirement implementing it.
2. **Backward traceability:** Every requirement traces to an approved decision. Requirements without sources are scope creep candidates.

---

<prioritization_frameworks>

## Prioritization Framework Reference

Choose one framework per spec and apply it consistently. Document the choice in the Functional Requirements section so the AC can evaluate prioritization decisions.

### RICE Scoring

Best when you have quantitative data on user reach and can estimate effort.

| Factor | Definition | Scale |
|--------|-----------|-------|
| **Reach** | How many users will this affect per quarter? | Absolute number |
| **Impact** | How much will this move the target metric per user? | 3 = massive, 2 = high, 1 = medium, 0.5 = low, 0.25 = minimal |
| **Confidence** | How confident are we in Reach and Impact estimates? | 100% = high, 80% = medium, 50% = low |
| **Effort** | How many person-weeks will this take? | Absolute number |

**RICE Score = (Reach x Impact x Confidence) / Effort**

### MoSCoW

Best for stakeholder negotiation. Each category has strict rules:

| Category | Rule | Proportion Guideline |
|----------|------|---------------------|
| **Must** | Without this, the release has no value. Not negotiable. | ~60% of effort |
| **Should** | Important but the release works without it. Negotiate if Must items are at risk. | ~20% of effort |
| **Could** | Nice to have. First to cut when timeline pressure appears. | ~20% of effort |
| **Won't** | Explicitly excluded from this release. May be revisited later. | Documented, not estimated |

### ICE Scoring

Best for rapid estimation when detailed data is unavailable.

| Factor | Definition | Scale |
|--------|-----------|-------|
| **Impact** | How much will this move the needle? | 1-10 |
| **Confidence** | How sure are we about Impact? | 1-10 |
| **Ease** | How easy is this to implement? (inverse of effort) | 1-10 |

**ICE Score = Impact x Confidence x Ease**

### Weighted Scoring

Best when specific business criteria matter beyond generic impact.

1. Define 3-5 criteria (e.g., strategic alignment, revenue impact, user satisfaction, technical risk, compliance)
2. Assign weights that sum to 100%
3. Score each FR on each criterion (1-5)
4. Calculate weighted total

| FR | Strategic (30%) | Revenue (25%) | User Sat (25%) | Tech Risk (20%) | Total |
|----|----------------|--------------|----------------|-----------------|-------|
| FR-1 | 4 (1.2) | 3 (0.75) | 5 (1.25) | 2 (0.4) | 3.6 |

### Kano Model for Feature Classification

Use Kano classification alongside prioritization scoring to understand user expectations:

| Category | User Reaction if Present | User Reaction if Absent | Spec Implication |
|----------|------------------------|------------------------|-----------------|
| **Must-Be** (Basic) | Neutral — expected | Strong dissatisfaction | Must-priority FR. No bonus for doing it, penalty for not. |
| **One-Dimensional** (Performance) | Satisfaction proportional to quality | Dissatisfaction proportional to absence | Should-priority FR. More investment = more satisfaction. |
| **Attractive** (Delight) | Strong satisfaction — unexpected | Neutral — not expected | Could-priority FR. High impact for differentiation. |
| **Indifferent** | No reaction | No reaction | Deprioritize. Do not build unless trivial effort. |
| **Reverse** | Dissatisfaction | Satisfaction | Remove from scope. Some features actively hurt. |

Combine Kano classification with the chosen prioritization framework: a Must-Be feature with low RICE score still needs to ship (it is table stakes), while an Attractive feature with high RICE score is the opportunity for differentiation.

</prioritization_frameworks>

---

<user_story_mapping>

## User Story Mapping Patterns

User story mapping (Jeff Patton's technique) organizes stories spatially to reveal gaps, define MVP boundaries, and communicate scope visually. Use this when the feature involves multiple user activities or when the AC needs to see the whole picture before deciding scope.

### Building the Map

1. **Identify user activities** — The high-level things users do (e.g., "Search for products," "Configure settings," "Review reports"). These form the horizontal axis.

2. **Order activities chronologically** — Left to right, following the user's natural workflow.

3. **Decompose into tasks** — Under each activity, list the specific tasks from most essential (top) to least essential (bottom).

4. **Draw the MVP line** — A horizontal line across the map. Everything above ships in MVP; everything below is deferred.

### Map Structure

```
Activities →  [Search]      [Browse]       [Purchase]     [Review]
               |              |              |              |
Backbone:     US-1: Basic    US-3: View     US-6: Add to   US-9: View
              search         listing        cart           order history
               |              |              |              |
MVP ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─
               |              |              |              |
Release 2:    US-2: Filters  US-4: Compare  US-7: Wishlist US-10: Rate
               |              |              |              |
Release 3:    US-5: Saved    —              US-8: Gift     US-11: Share
              searches                      cards
```

### Patterns to Watch For

| Pattern | What It Means | Action |
|---------|--------------|--------|
| **Activity with no MVP stories** | Users cannot complete this activity at launch | Either add MVP stories or explicitly exclude the activity from scope |
| **Single-story activity** | The activity may be over-simplified | Verify with AC that one story captures the full user need |
| **Very deep activity** | Many stories stacked = high complexity | Consider splitting into multiple features |
| **Stories that span activities** | Cross-cutting concern (e.g., "undo" applies everywhere) | Extract as a separate NFR or cross-cutting FR |

### From Story Map to Spec

- **Backbone stories** -> Must-P1 FRs (critical path)
- **MVP stories** -> Must-P2 FRs (important for launch)
- **Release 2 stories** -> Should FRs (next iteration)
- **Release 3+ stories** -> Could FRs or Out of Scope
- **Activities** -> Map to sections in the user story map table in the spec template

</user_story_mapping>
