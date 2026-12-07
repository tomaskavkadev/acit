# Brain Update Protocol — Keeping Company Brain Alive During Workflow

## Purpose

The Company Brain is a living document. Skills that produce strategic insights — user research findings, competitive analysis, design system decisions, positioning changes — may surface information that should update the Company Brain. This protocol defines when and how to propose those updates.

**Key principle:** Write to Company Brain files only after AC approval, because the brain is the AC's statement of strategy and every skill reads it. Propose changes; don't auto-update.

---

## When to Trigger

After every skill completion, the orchestrator checks: "Did this skill surface information relevant to the Company Brain?"

### Trigger Map

| Completed Skill | May Update | Why |
|----------------|-----------|-----|
| `ur-research` | `personas.md` | User research reveals new personas or refines existing ones |
| `bp-validate` | `brand/competitive-positioning.md`, `strategy.md` | Market validation reveals competitive landscape changes |
| `mk-strategy` | `brand/value-proposition.md`, `brand/communication-guidelines.md` | Marketing strategy refines messaging and positioning |
| `ds-system` | `brand/visual-identity.md` | Design system decisions formalize visual identity |
| `mk-content` | `brand/voice-tone.md`, `brand/communication-guidelines.md` | Content creation may crystallize voice and tone rules |
| `seo-strategy` | `brand/competitive-positioning.md` | SEO research reveals competitive dynamics |
| `retro` | `priorities.md`, `red-lines.md`, `strategy.md` | Retrospective learnings may shift strategy |
| `bp-pivot` | `priorities.md`, `strategy.md`, `red-lines.md` | Pivot decisions directly change strategic context |
| `pm-discovery` | `personas.md`, `priorities.md` | Problem framing may reveal persona or priority shifts |
| `cs-feedback` | `personas.md`, `brand/value-proposition.md` | Customer feedback may validate or challenge assumptions |
| `ux-design` | `brand/product-principles.md` | UX decisions may crystallize product principles |

### Detection Rules

A brain update is relevant when:
- A skill produces **findings that contradict** current Company Brain content
- A skill produces **new information** for a Company Brain section that is currently empty
- A skill produces **refinements** that make an existing section more precise or evidence-based
- An AC decision during a skill **changes strategic direction** (e.g., new priority, new constraint, new audience)

A brain update is NOT relevant when:
- The finding is outcome-specific and doesn't generalize (use Product Context instead)
- The finding is tactical, not strategic (e.g., a specific implementation detail)
- The Company Brain section already captures the information accurately

---

## Proposal Format

When a brain update is detected, present it to the AC:

```text
BRAIN UPDATE PROPOSED

Section: <company-brain file path>
Trigger: <skill that surfaced the information>

Current content:
<summary of what the file currently says, or "Empty — file does not exist">

Proposed change:
<what to add, modify, or replace — show the specific content>

Rationale: <why this matters — what evidence from the skill supports this>

Approve, revise, or dismiss?
```

### Batching

If a skill surfaces multiple related updates (e.g., `mk-strategy` refines both value proposition and communication guidelines), batch them into a single proposal:

```text
BRAIN UPDATES PROPOSED (2 sections)

1. Section: brand/value-proposition.md
   Change: <what changes>
   Rationale: <why>

2. Section: brand/communication-guidelines.md
   Change: <what changes>
   Rationale: <why>

Approve all, pick specific ones, revise, or dismiss?
```

---

## Rules

1. **No auto-updates.** Every brain change requires explicit AC approval.
2. **Show current vs. proposed.** The AC must see what exists before deciding what changes.
3. **AC can dismiss.** Not every finding needs to update the brain. "Dismiss" is a valid response — log it and move on.
4. **Scope matters.** If the finding applies only to this outcome (not company-wide), propose a Product Context update instead of a Company Brain update. See [product-context-schema.md](product-context-schema.md).
5. **Don't block workflow.** Brain update proposals happen at skill completion boundaries, not mid-skill. The skill's own output is already saved. The brain update is a follow-up, not a prerequisite for the next step.
6. **Log all proposals.** Whether approved, revised, or dismissed, log the proposal in the decisions log: `D<N>: Brain update proposed for <section> — <approved/revised/dismissed> — Rationale: <reason>`.

---

## Product Context vs. Company Brain Updates

| Criterion | Update Company Brain | Update Product Context |
|-----------|--------------------|-----------------------|
| Applies to all outcomes | Yes | — |
| Applies only to this outcome | — | Yes |
| Changes strategic direction | Yes | — |
| Temporary or experimental | — | Yes |
| Evidence-based refinement of existing content | Yes | — |
| Outcome-specific persona or priority override | — | Yes |

If unsure, default to Product Context (less risk, scoped to one outcome). The AC can always promote a Product Context change to Company Brain later.

---

## Anti-Patterns

| Pattern | Problem | Fix |
|---------|---------|-----|
| Auto-updating Company Brain after every skill | Noisy, AC loses control of strategic context | Only propose when detection rules are met |
| Skipping proposals because "it's a small change" | Small changes compound; Company Brain silently drifts | Always propose; the AC decides what's small |
| Proposing without showing current content | AC can't evaluate the change without context | Always include current content summary |
| Blocking the next skill on a brain update | Brain updates are advisory, not blocking | Present at skill boundary, proceed after AC responds |
| Updating Company Brain when Product Context is appropriate | Company-level context changes when only this outcome is affected | Check scope first; use Product Context for outcome-specific changes |
