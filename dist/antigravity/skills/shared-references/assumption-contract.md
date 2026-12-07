# Assumption Contract — Kill Criteria and Assumption Tracking

## Purpose

Ensures every outcome defines not just what success looks like, but what failure looks like and what assumptions underpin the plan. Prevents zombie projects (no kill conditions) and invisible risk (untracked assumptions).

---

## The Triple Contract

Every outcome proposal (Phase 3 of `outcome/SKILL.md`) must produce three artifacts:

### 1. Success Criteria

Existing pattern — no change. See [acceptance-criteria-pattern.md](acceptance-criteria-pattern.md).

### 2. Kill Criteria

Measurable conditions that trigger project abandonment or major pivot.

| Kill Criterion | Metric | Threshold | Timeout | Action |
|---------------|--------|-----------|---------|--------|
| <what would kill this> | <measurable metric> | <specific number> | <by when> | Abandon / Pivot to X / Escalate to AC |

**Rules:**
- Minimum 2 kill criteria per outcome
- Each must have a measurable threshold — no "if it feels wrong"
- Each must have a timeout — no indefinite projects
- At least one must be checkable within 30 days
- Kill criteria are written to `acceptance-criteria.md` under a `## Kill Criteria` section

### 3. Assumptions Table

Track every assumption the plan depends on.

| # | Assumption | Validate By | Method | Impact If Wrong |
|---|-----------|-------------|--------|-----------------|
| A1 | <stated assumption> | <date or milestone> | <how to check> | <consequence + severity: LOW / MEDIUM / HIGH> |

**Rules:**
- Minimum 3 assumptions per outcome
- "Validate By" cannot be "end of project" — must be a specific milestone or date
- HIGH-impact assumptions must be validated before Stage 2 (Architect)
- Any assumption invalidated during execution triggers a re-evaluation checkpoint
- Assumptions table is written to `assumptions.md` in the outcome directory

---

## Output Format

```text
KILL CRITERIA:
1. <criterion> — Metric: <metric> <threshold> by <date> → Action: <action>
2. <criterion> — Metric: <metric> <threshold> by <date> → Action: <action>

ASSUMPTIONS:
| # | Assumption | Validate By | Method | Impact If Wrong |
|---|-----------|-------------|--------|-----------------|
| A1 | <assumption> | <deadline> | <method> | <consequence> (HIGH/MEDIUM/LOW) |
| A2 | ... | ... | ... | ... |
| A3 | ... | ... | ... | ... |
```

---

## Integration

- **outcome/SKILL.md** — Phase 3 produces kill criteria and assumptions table alongside success criteria
- **checkpoint/SKILL.md** — reads `assumptions.md` to verify assumptions remain valid; flags invalidated assumptions
- **pipeline/SKILL.md** — Hardening Gate Risk Assessor pass checks whether kill criteria have clear ownership
- **bp-pivot/SKILL.md** — loads kill criteria when evaluating whether to persevere or pivot
