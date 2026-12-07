# Metronome Rules

Documentation of each violation detected by the metronome-check hook, why it matters, and how to resolve it.

## Violations

### 1. Skipped AC Gates

**Detection:** A gate in `orchestrator-state.md` is marked `[x]` (complete) but does not contain `APPROVED`, `skipped`, `PIVOT`, or `GO` in the marker text.

**Why it matters:** Gates are the AC's explicit checkpoints. A gate marked complete without approval means Claude advanced the pipeline without human oversight. This bypasses the core principle of asking the AC rather than assuming (see [acceptance-criteria-pattern.md](../skills/shared-references/acceptance-criteria-pattern.md)).

**Resolution:**
- If the gate was genuinely approved: update the marker to include the verdict (e.g., `- [x] GATE: Go/No-Go — APPROVED 2026-03-13`)
- If the gate was skipped by accident: return to the gate, present the gate summary, and get AC approval before continuing

---

### 2. Missing Task Decomposition

**Detection:** An implementation step (`de-implement`) is active or next, but `tasks.md` either does not exist or contains no task entries (`T1`, `T2`, etc.).

**Why it matters:** Atomic task tracking is a core principle. Without decomposition, work is not trackable, not resumable, and not reviewable. "Implement feature X" is not an atomic task.

**Resolution:**
- Decompose the current implementation work into atomic tasks in `tasks.md`
- Get AC approval on the task list before continuing execution
- Each task must be independently verifiable and committable

**Not triggered:** In Stage 0 or Stage 1 (before build begins), since task decomposition is only required for implementation work.

---

### 3. Stale Brain Files

**Detection:** The `Last updated` timestamp in `orchestrator-state.md` is older than the `Last updated` timestamp in `tasks.md`.

**Why it matters:** When tasks are updated but the orchestrator state is not, the project's persistent brain is out of sync. On resume, the orchestrator will show stale stage/step information, potentially causing repeated work or skipped steps.

**Resolution:**
- Update `orchestrator-state.md` to reflect the current state: stage progress, decisions log, features list
- Ensure the `Last updated` field is current
- Review whether any decisions were made since the last orchestrator state update and log them

---

### 4. Decisions Without Logging

**Detection:** A skill is marked as `skipped` in the stage progress but no corresponding entry exists in the Decisions Log section of `orchestrator-state.md`.

**Why it matters:** Every AC decision — especially skip decisions — must be logged with rationale and outcome-impact assessment. Unlogged skips mean: (a) the AC may not have actually approved the skip, (b) on resume, there's no record of WHY it was skipped, and (c) the retrospective cannot learn from the decision.

**Resolution:**
- Add a decision log entry for the skipped skill with format: `- DN: Skip <skill> — Rationale: "<reason>" — Outcome impact: LOW/MEDIUM/HIGH — <date>`
- If the skip was not AC-approved, un-skip the skill and present it to the AC

---

### 5. Scale Classification Missing

**Detection:** A feature in the Features List (Stage 3+) does not have a T-shirt size marker (XS, S, M, L, or XL) in its description.

**Why it matters:** Scale classification determines pipeline depth. Without it, the orchestrator cannot route features through the appropriate workflow (fast-track for XS/S, standard for M, extended for L/XL). Missing classification means the feature might be under-reviewed or over-processed.

**Resolution:**
- Run the scale-analyzer agent on the feature to classify it
- Add the size marker to the feature's entry in the Features List (e.g., `1. User authentication (M)`)
- Route the feature through the appropriate pipeline path based on its size

**Not triggered:** In Stage 0, 1, or 2 (before features are identified and enter the build loop).

---

### 6. Step Bypass Detection

**Detection:** The current step in `orchestrator-state.md` is ahead of a step that has no marker — neither completed (`[x]`) nor skipped (`[x] skipped`). This means a step in the workflow checklist was bypassed without being presented to the AC.

A step is "ahead" when: the orchestrator is working on step N, but step N-K (where K > 0) is still unmarked `[ ]` with no annotation. Unmarked steps that haven't been reached yet (ahead of the current step) are fine — only steps *behind* the current position that are unmarked trigger this rule.

**Why it matters:** Every step in the workflow must be presented to the AC as "Next: X. Proceed or skip?" (see [shared-references/workflow-checklist.md](../skills/shared-references/workflow-checklist.md)). A bypassed step means the AC was never given the choice — the step was silently skipped, which violates the master document's principle that "the AC can choose to skip a step, but the step must be presented and the skip must be an explicit decision."

**Resolution:**
- Return to the bypassed step
- Present it to the AC: "Next: [Step ID] [Skill Name] — [description]. Proceed or skip?"
- Get an explicit proceed or skip decision
- Mark the step accordingly before advancing
- If multiple steps are bypassed, present them in order

**Not triggered:** During Stage Skip Protocol (when AC explicitly says "skip to Stage N") — because that protocol already requires per-step confirmation for every bypassed step.

---

### 7. Scope Drift on Retry

**Detection:** A skill or task that previously failed is now marked completed, but the completion
description covers fewer deliverables than the original task/scope description.

**Why it matters:** After failure, retrying with reduced scope is valid — but only with AC approval.
Silent scope reduction means the user gets less than they asked for without knowing it. Especially
dangerous in migration/refactoring where partial completion leaves inconsistent state.

**Resolution:**
- Compare retry output against original scope (from `tasks.md` or `orchestrator-state.md`)
- If scope was reduced without a decision log entry, flag it
- Present gap to AC: "Original scope included [X]. Current completion does not include [X].
  Approve reduced scope or continue to full scope?"

---

### 8. Knowledge Consultation Missing

**Detection:** An agent is dispatched for execution work (de-implement, de-review, de-debug),
`.acit/knowledge/` contains playbooks or anti-patterns matching the task's domain, but the
agent's context does not include the Relevant Knowledge field.

**Why it matters:** The knowledge base exists to prevent repeated mistakes. If agents execute
without it, retrospective learnings are wasted and the system fails to compound.

**Resolution:**
- Scan `.acit/knowledge/` for entries matching current task domain/technology
- Add matches to the agent's context document Relevant Knowledge field
- If no matches exist, this rule does not trigger

**Not triggered:** When `.acit/knowledge/` is empty or contains no domain-matching entries.

---

### 9. Missing Execution Plan

**Detection:** Any stage step (0.1+) is marked as in-progress or completed, but the Execution Plan section in `orchestrator-state.md` either does not exist or has no approved marker (`EP.3` is not `[x]`).

**Why it matters:** The Execution Plan is mandatory before any execution. Without it, the orchestrator selects skills and agents based on assumptions — the AC never gets a chance to verify agent selection or adjust the approach. The visual-parity incident (spawning the `agent-browser` skill, then named `tool-agent-browser`, as an agent instead of using `visual-parity-checker`) was caused by skipping the planning step.

**Resolution:**
- Pause current execution
- Return to the Execution Plan step
- Classify the request, select agents from [agent-routing.md](../skills/run/references/agent-routing.md), present the plan
- Get AC approval before continuing
- Record approval in `orchestrator-state.md` under the Execution Plan section

**Not triggered:** When `orchestrator-state.md` does not yet exist (workspace not initialized).

---

### 10. Company Brain Incomplete

**Detection:** Active outcomes exist in `.acit/outcomes/` but `.acit/company-brain/` is either missing or has fewer than 5 non-empty core files (`vision.md`, `mission.md`, `personas.md`, `priorities.md`, `red-lines.md`).

**Why it matters:** The Company Brain is required for all workflow execution. Without it, skills operate without strategic context — they cannot check alignment against priorities, validate against personas, respect red-lines, or use brand context for content and design. Every skill reads relevant Company Brain sections before executing.

**Resolution:**
- Run `/acit:context` to fill the missing core files
- All 5 core files must be present and non-empty (Good completeness)
- Brand manual sections (`.acit/company-brain/brand/`) are optional but enhance content, design, and marketing skills

**Not triggered:** When no `.acit/outcomes/` directory exists (no active projects).

---

### Decision Format Compliance

The metronome also validates that decision log entries follow the structured format. When checking decisions (Rule #4), verify that each entry includes:

- **Decision title** (what was decided)
- **Alternatives considered** (what else was on the table)
- **Reasoning** (why this choice)
- **Assumptions** (what must be true)
- **Expected impact** (what should change)

Entries using the old single-line format (`- D1: Skip X — Rationale: "Y" — Outcome impact: Z`) should be flagged for upgrade to the structured format.

---

## Design Principles

### Speed
The metronome hook targets < 50ms execution time. It uses only shell builtins, `grep`, `sed`, and `jq`. No network calls, no subprocess spawning beyond these basics, no file writes.

### No False Positives on Early Projects
Stage 0 and Stage 1 projects are exempt from most checks because:
- Task decomposition is not required before implementation begins
- Scale classification applies only after features are identified
- Gates may not exist yet

### Gentle Enforcement
The metronome outputs warnings, not errors. It does not block execution. Claude is expected to address warnings before continuing, but the hook itself does not prevent work from proceeding.
