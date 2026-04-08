# Product Context Schema — Outcome-Level Overrides

## Purpose

Product Context provides outcome-specific context that overrides the Company Brain for a single outcome. When a skill produces output that applies only to the current outcome — not company-wide — it goes into Product Context instead of the Company Brain.

**Resolution order:** Product Context > Company Brain. Skills read Product Context first; if a matching file exists, it takes precedence. If not, the Company Brain file is used.

---

## Directory Structure

```
.acit/outcomes/<slug>/product-context/
  # Mirrors company-brain structure — only create files that differ from company brain
  # Any file here overrides the matching company-brain file for this outcome

  # Core overrides (rare — usually company-wide)
  personas.md              — outcome-specific personas
  priorities.md            — outcome-specific priorities
  red-lines.md             — outcome-specific constraints

  # Brand overrides (more common — product may have different voice/identity than company)
  brand/
    voice-tone.md          — outcome-specific voice
    visual-identity.md     — outcome-specific visual identity
    value-proposition.md   — outcome-specific value prop
    tagline.md             — outcome-specific tagline
    competitive-positioning.md — outcome-specific positioning
    communication-guidelines.md — outcome-specific messaging rules
    product-principles.md  — outcome-specific product principles
```

**Only create files that differ from the Company Brain.** If the outcome uses the same voice as the company, don't create `product-context/brand/voice-tone.md` — the Company Brain version will be used automatically.

---

## When to Create Product Context

Product Context files are created when:

1. **A skill produces outcome-specific decisions.** For example, `ux-design` for a specific product may define a visual identity that differs from the company brand.
2. **The AC overrides company-level context for this outcome.** For example, "for this project, target a different persona than our usual audience."
3. **An experiment or pivot changes the outcome's direction** without changing the company strategy.

Product Context is NOT needed when:
- The outcome aligns with Company Brain in every way (most common case)
- The change should be company-wide (update Company Brain instead via [brain-update-protocol.md](brain-update-protocol.md))

---

## Context Resolution Protocol

When a skill needs context (e.g., `mk-content` needs brand voice), the resolution order is:

1. **Check Product Context:** Read `.acit/outcomes/<slug>/product-context/<section>.md` or `.acit/outcomes/<slug>/product-context/brand/<section>.md`
2. **If exists:** Use Product Context (it overrides Company Brain for this outcome)
3. **If not:** Fall back to `.acit/company-brain/<section>.md` or `.acit/company-brain/brand/<section>.md`
4. **If neither exists:** Note the gap in the skill's context. Ask the AC inline, or proceed with a documented assumption.

**Per-file override, not all-or-nothing.** Product Context overrides on a file-by-file basis. An outcome can override `personas.md` while using the Company Brain's `voice-tone.md`.

---

## File Format

Product Context files follow the same format as their Company Brain counterparts (see [company-brain-schema.md](company-brain-schema.md)). Add a header noting the override:

```markdown
# [Section Name] — Product Context Override

<!-- Overrides company-brain/<section>.md for this outcome only. -->
<!-- Reason: [why this outcome differs from company-level context] -->

[content following the same template as the company-brain version]
```

---

## Lifecycle

| Event | What Happens |
|-------|-------------|
| **Outcome created** | Product Context directory does not exist (no overrides needed yet) |
| **Skill surfaces outcome-specific decision** | Orchestrator proposes Product Context file creation via brain-update-protocol |
| **AC approves override** | File created in `.acit/outcomes/<slug>/product-context/` |
| **Outcome completed** | Product Context archived with the outcome |
| **Promotion to Company Brain** | If the AC decides an override should be permanent, use brain-update-protocol to update Company Brain, then delete the Product Context file |

---

## Promotion Protocol

When a Product Context change should become the company default:

1. **Orchestrator proposes:** "This outcome's [section] override worked well. Promote to Company Brain?"
2. **AC approves:** Update Company Brain file via brain-update-protocol
3. **Delete Product Context file:** The override is no longer needed since Company Brain now matches
4. **Log:** Decision logged in orchestrator-state.md

This typically happens during retrospectives (`retro`) or at outcome close-out.

---

## Anti-Patterns

| Pattern | Problem | Fix |
|---------|---------|-----|
| Creating Product Context for every outcome | Unnecessary duplication, maintenance burden | Only create when the outcome genuinely differs from company context |
| Forgetting Product Context exists | Skills read Company Brain only, missing overrides | Always check Product Context first in the resolution protocol |
| Never promoting to Company Brain | Good decisions stay outcome-scoped and are lost | Review Product Context during retro; promote what should be permanent |
| Using Product Context to avoid updating Company Brain | Company Brain becomes stale while overrides accumulate | If the change is company-wide, update Company Brain directly |
