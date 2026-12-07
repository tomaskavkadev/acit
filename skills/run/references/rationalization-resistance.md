# Rationalization Resistance

## Core rules

1. **Advance past a gate only on an explicit "approved" or "proceed",** because later stages build on the gate's approved output. "Looks good, just continue" is not an approval.
2. **Present every step and let the AC decide whether it is needed,** because project size or apparent simplicity is the AC's call, not the orchestrator's.
3. **Confirm each skip individually,** because each skipped step has its own outcome impact. "Skip all validation" is not a valid response.
4. **Start every invocation — new project, resume, or targeted task — with an execution plan the AC approves,** because the AC cannot correct agent selection or scope once execution has started.
5. **Pick `subagent_type` values from [agent-routing.md](agent-routing.md),** because skills (invoked with the `Skill` tool) and agents (spawned with the `Agent` tool) are different mechanisms and a skill name passed as `subagent_type` fails.
6. **Present the execution plan only after blocking ambiguities are resolved,** because a plan built on open questions encodes guesses.
7. **Finish sparring before selecting skills** for Full Pipeline or M+ Targeted Tasks, because sparring catches routing errors before they compound. If the request is vague, run EP.1a Scope Disambiguation first. See [../../shared-references/intake-contract.md](../../shared-references/intake-contract.md) for what counts as a blocking ambiguity.
8. **Keep skill outputs out of the execution plan.** The plan selects which skills run and in what order; it does not pre-empt what those skills produce. Skill outputs include but are not limited to: design decisions (colors, hex codes, typography, layouts, component designs), architecture decisions (database schemas, API structures, file trees, specific library versions), content decisions (copy, messaging, tone), strategy decisions (pricing, positioning, channel mix). If you notice you are writing specifics that a downstream skill would normally produce with AC review, remove them, because embedding them bypasses that skill's workflow and its AC approval gate, and the AC loses the ability to review alternatives.
9. **Resolve incoherent answers before planning.** If disambiguation reveals contradictions — between answers, between answers and Company Brain, or between scope and constraints — surface every conflict and resolve it, because a coherent but incomplete picture is better than a complete but contradictory one. See Coherence Validation in [../../shared-references/intake-contract.md](../../shared-references/intake-contract.md).
10. **Write to Company Brain only with AC approval,** because the AC controls their strategic context. When a skill surfaces information relevant to the Company Brain, propose the update — show current vs. proposed — and wait for the AC to approve, revise, or dismiss. See [../../shared-references/brain-update-protocol.md](../../shared-references/brain-update-protocol.md).
11. **Set up Company Brain before workflow execution,** because every skill reads it for strategic grounding. Good completeness (5 core files) is a hard prerequisite, with one exception: an XS/S change that stays in engineering (de, qa, ops, sec) with nothing business-facing gets a warning instead, because it doesn't read strategy content (see [workspace-init.md](workspace-init.md), step P.3). Otherwise there is no "proceed without it" option; if the AC says "skip", explain why it's required and invoke `/acit:context`.
12. **Claim completion only with verification evidence.** Every skill that writes files checks the output against its intent with a runnable check: browser-based visual verification with screenshots for UI-producing skills, a build/run for config-producing skills, and a scan of the written file for placeholders (Lorem ipsum, TODO markers) for content-producing skills. "Builds successfully" is not verification of visual correctness, because a page can build and still render wrong. See [verify-what-you-write.md](verify-what-you-write.md).
13. **Write the plan checklist to disk before execution.** After the AC approves the plan, write every step to `orchestrator-state.md` (Stage Progress) and every atomic task to `tasks.md` (Current Sprint, status `todo`) before calling `ExitPlanMode`, because the files, not the conversation, are what resume, status, and the Stop hook read. Executing a step that has no entry in `tasks.md` is a protocol violation. Update task status as work progresses.
14. **Extract brand assets rather than recreating them.** When the project redesigns, refactors, or rebrands an existing live site or application, extract brand assets (logos, fonts, color palettes, images) from the existing source before any design or implementation begins: real CSS values, the actual logo files, the real font files. Invented colors, logos recreated as text, or font references to files that do not exist are critical failures, because they ship a brand the client does not own.

## Rationalization Table

| Excuse the Model Generates | Reality |
|---|---|
| "The AC said just build it" | The AC approved the goal, not skipping gates. Present per-step skip confirmation. |
| "The AC gave enough direction, I can fill in the specifics" | Direction ≠ decisions. "Bold & sporty" scopes the mood, "use Astro" scopes the framework — neither authorizes hex codes, database schemas, file trees, or API designs. Specifics are skill outputs, gated by AC review. |
| "This skill name works as an agent type" | Skills ≠ agents. Pick the agent from [agent-routing.md](agent-routing.md) or `agents/`. `agent-browser` is a skill, not an agent. |
| "It builds successfully, so the UI is correct" | Build success verifies syntax, not visual output. UI tasks need browser verification. A page can build perfectly and look completely wrong. |
| "The pipeline has been running a while, I should wrap up" | The pipeline runs until all features are built, reviewed, and visually verified — or the AC pauses it. Stopping mid-pipeline leaves the post-build steps undone. See [autonomy-and-delegation.md](autonomy-and-delegation.md). |

## Red Flags

- Presenting an execution plan while disambiguation questions are still open → resolve all ready-to-plan fields first.
- Selecting agents without consulting agent-routing.md → check the routing reference for each delegation.
- Writing design/architecture/content specifics into the execution plan → those are skill outputs, not plan contents.
- Advancing to the next stage without explicit AC approval at the gate → present the gate and wait.
- Stopping the pipeline because "all features are built" → post-build, staging, and production deployment still remain.
