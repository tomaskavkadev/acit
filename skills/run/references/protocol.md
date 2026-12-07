# Protocol


### For Resume

When resuming, verify `.acit/outcomes/<slug>/` is intact. If `tasks.md` is missing (legacy workspace), create it and backfill from `orchestrator-state.md`.

---

## Preflight: Environment Check

Run preflight checks per [references/preflight-tools.md](preflight-tools.md). This verifies required CLI tools (git, node, npx, package manager, agent-browser) and stage-specific tools are installed. Core tools missing = block; stage-specific tools missing = warn when entering that stage.

---

## Execution Plan

**Runs after Preflight, before any stage execution.** See [SKILL.md — Execution Plan](../SKILL.md#execution-plan-mandatory-first-step) for the full protocol.

1. **Classify** the request (Full Pipeline / Targeted Task / Resume)
1a. **Disambiguate** — if the request is ambiguous (broad verb + no specifics, two or more ambiguity signals), ask 3-5 archetype-aware questions before finalizing classification. See [execution-plan-protocol.md — Scope Disambiguation](execution-plan-protocol.md) and [../../shared-references/intake-contract.md](../../shared-references/intake-contract.md) for the full contract.
2. **Select agents** — take each `subagent_type` from [agent-routing.md](agent-routing.md), because a skill name passed as `subagent_type` fails; skills are invoked with the `Skill` tool.
3. **Present** the plan to the AC using the EXECUTION PLAN format
4. **Wait** for AC approval before any execution
5. **Record** in `orchestrator-state.md` under the Execution Plan section

For targeted tasks: skip workspace initialization and full pipeline — plan a focused execution with only the necessary agents.

---

## Stage 0: Research

**Goal:** Understand the landscape before defining the outcome. Research first, decide second.

| Step | Skill | Mode | What happens |
|------|-------|------|-------------|
| 0.1 | `bp-validate` | Invoke (landscape mode) | Lightweight research: competitors, existing solutions, prior art, market landscape. Not full TAM/SAM/SOM — just enough to define the outcome intelligently. |
| 0.2 | — | AC Briefing | Present research findings: "Here's what exists, here's the gap, here's where this idea fits." The AC absorbs this before defining the outcome. |
