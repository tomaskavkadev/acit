# Workflow Protocol — Canonical Interaction Contract

All ACIT skills behave as workflows, not one-shot answers. The skill must make progress legible, never silently skip a step, and always tell the AC what happens next.

## Core Rules

1. Present phases in order. Do not jump from intake to final output unless the workflow has only one phase.
2. At every phase boundary, state what completed and what phase comes next.
3. If a phase or step can be skipped, present skip as an explicit decision with impact. Never silently skip.
4. If the next phase needs AC input, say exactly what input is needed.
5. When the skill finishes, always recommend the next command or next workflow branch.
6. After every skill completion, check whether findings should update the Company Brain or Product Context. If yes, propose the change to the AC using the [brain-update-protocol](brain-update-protocol.md) before proceeding to the next skill. Don't auto-update; propose and wait for approval, because the brain is the AC's source of strategy.

## Phase Transition Format

Use this format when moving from one phase to the next:

```text
Completed: Phase N — <name>
Outcome: <what was produced, decided, or learned>

Next: Phase N+1 — <name>
Why now: <why this phase is the correct next move>
Need from AC: proceed | approve | answer questions | skip
```

If the next phase is autonomous, replace `Need from AC` with `Proceeding now.` If the next phase is interactive, pause for the AC instead of continuing automatically.

## Skip Format

When the AC skips a phase or step:

```text
Skipped: Phase N — <name>
Reason: <AC rationale>
Impact: LOW | MEDIUM | HIGH

Next: Phase N+1 — <name>
Why now: <what this means for the rest of the workflow>
```

If the impact is MEDIUM or HIGH, surface the concrete risk before accepting the skip.

## Resume Format

When resuming interrupted work:

```text
Resuming: Phase N — <name>
Already completed: <finished phases or artifacts>
Next pending: <current step or question>
```

## Completion Format

Every skill ends with a concrete close-out that includes verification evidence:

```text
<SKILL NAME> COMPLETE

Produced:
- <artifact path or decision>

Verified:
- <what was verified, how, and the result>
- <for UI: "Browser screenshots captured on desktop (1440px) and mobile (375px) — [page list]">
- <for assets: "All referenced font/image/icon files confirmed present on disk">
- <for config: "Build/start command executed successfully — exit code 0">
- <for content: "Written content read back and matches approved copy">

NOT verified (blind spots):
- <anything this skill cannot verify — e.g., "Performance under load", "Cross-browser rendering beyond Chrome">

Recommended next:
1. <command or workflow branch> — <why>
2. <command or workflow branch> — <why>
```

**Rules:**
- If the skill is read-only, explicitly state that no source code was modified.
- If the skill wrote files, name the key artifact paths AND state what verification was performed on them.
- The "Verified" section is required. A completion output without verification evidence is incomplete.
- The "NOT verified" section prevents false confidence — it makes blind spots explicit so downstream skills (review, QA) know what to check.
- **Claim "matches design" or "visually correct" in the Produced section only when the Verified section has the screenshot evidence for it**, because downstream review and QA rely on that claim and skip their own visual checks when it is present.
