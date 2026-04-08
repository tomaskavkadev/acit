# Planning Sparring — Pre-Routing Challenge Protocol

## Purpose

Forces structured decomposition of the AC's request before route selection. Catches assumptions treated as facts, surfaces simpler alternatives, and identifies unknowns that would derail execution — all before a single skill is selected.

## When to Run

- **Always** before EP.2 (skill/agent selection) for Full Pipeline classification
- **Always** before EP.2 for Targeted Task when estimated scope >= M
- **SKIP** for Resume classification (already has a plan)
- **SKIP** for Targeted Task when scope is clearly XS/S and request is unambiguous
- **SKIP** if AC explicitly waives sparring (log the waiver: `Sparring skipped: <AC rationale>`)

---

## The 5 Checks

### Check 1: Typed Intake Atoms

Decompose the AC's request into 5-12 independent atomic statements, each tagged by type:

| Atom Type | Definition | Example |
|-----------|-----------|---------|
| `[CLAIM]` | Stated as fact, may be assumption | "Our users want a mobile app" |
| `[ASSUMPTION]` | Unstated belief driving the request | "The current stack can handle this scale" |
| `[CONSTRAINT]` | Limit the AC stated or implied | "Must launch by Q2" |
| `[UNKNOWN]` | Gap that must be filled before routing | "We don't know the expected user volume" |

Tag type determines what happens next:
- `[CLAIM]` — verify against Company Brain or existing outcomes
- `[ASSUMPTION]` — carry into assumptions table (see [assumption-contract.md](assumption-contract.md))
- `[CONSTRAINT]` — carry into hard constraints (Check 4)
- `[UNKNOWN]` — carry into critical unknowns (Check 5)

### Check 2: Existing-Work Audit

Scan for overlapping or related work before starting fresh:

1. Read `.acit/outcomes/` — any active or completed outcome that overlaps with this request?
2. Read `.acit/knowledge/` — any patterns, playbooks, or lessons from prior work?
3. Read `.acit/company-brain/` — any strategic decisions that constrain or inform this request?

If overlap found, surface it: "Existing outcome `<slug>` covers <X>. Build on it, supersede it, or proceed independently?"

### Check 3: AHA Simpler-Path Check

The single most valuable check. Ask:

> "Is there a fundamentally simpler approach that achieves 80%+ of the stated outcome?"

Examples of AHA discoveries:
- Custom CMS planned → "Existing headless CMS does 90% of it"
- Complex analytics pipeline → "A simple dashboard with 3 metrics validates the hypothesis first"
- Full redesign → "Targeted improvements to 3 pages move the needle faster"

**Rules:**
- Always propose at least one simpler alternative (even if obviously inferior)
- If the AC rejects the simpler path, log the rejection and proceed — this is a check, not a veto
- If the AC accepts the simpler path, adjust the classification and route accordingly

### Check 4: Hard Constraints

Surface non-negotiable limits that shape every downstream decision:

- **Budget** — is there a cost ceiling?
- **Timeline** — hard deadline or flexible?
- **Tech stack** — locked choices or open?
- **Compliance** — regulatory, legal, or policy constraints?
- **Team capacity** — who is available and with what skills?
- **Existing commitments** — what can't be interrupted?

Each constraint classified per [barrier-taxonomy.md](barrier-taxonomy.md): assumed, mutable, temporal, or immutable.

### Check 5: Critical Unknowns

List what MUST be validated before routing can be confident:

| Unknown | Impact If Wrong | How to Validate | When |
|---------|----------------|-----------------|------|
| <what is unknown> | <what breaks if assumption is wrong> | <validation method> | <before which stage> |

Unknowns with HIGH impact must be resolved before EP.2. MEDIUM impact unknowns are flagged for Stage 0 Research. LOW impact unknowns are logged and monitored.

---

## Output Format

```text
SPARRING SUMMARY

Intake Atoms:
- [CLAIM] ...
- [ASSUMPTION] ...
- [CONSTRAINT] ...
- [UNKNOWN] ...

Existing Work: <relevant outcomes/patterns found, or "None found">
AHA Check: <simpler alternative proposed + AC decision: accepted / rejected with rationale>
Hard Constraints: <list with barrier classification>
Critical Unknowns: <list with validation method and timing>

Recommended Route: <Full Pipeline / Targeted Task / Needs more info>
Rejected Alternatives: <simpler paths considered and why rejected>
```

---

## Anti-Patterns

| Pattern | Problem | Fix |
|---------|---------|-----|
| Skipping AHA check because "the AC already decided" | AC decisions are inputs, not conclusions. Simpler paths may not have been considered | Always propose at least one alternative |
| Listing zero unknowns | Every non-trivial project has unknowns. Zero unknowns = blind spots | Push for at least 1-2 unknowns; if genuinely none, explain why |
| Treating sparring as a formality | Rushed sparring produces rubber-stamp summaries | Each check must produce a concrete output, not "checked — no issues" |
