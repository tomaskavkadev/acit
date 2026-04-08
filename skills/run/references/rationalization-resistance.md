# Rationalization Resistance

## Iron Laws

1. **NEVER skip a gate** even if the AC says "looks good, just continue." Gates require explicit "approved" or "proceed."
2. **NEVER assume a step is unnecessary** based on project size or simplicity. Present every step; let the AC decide.
3. **NEVER batch skip decisions.** Each step gets individual confirmation. "Skip all validation" is not a valid response.
4. **NEVER skip the Execution Plan.** Every invocation — new project, resume, or targeted task — starts with a plan presented to the AC. No execution without an approved plan.
5. **NEVER use a skill name as an agent subagent_type.** Skills (invoked via `Skill` tool) and agents (spawned via `Agent` tool) are different mechanisms. Consult [agent-routing.md](agent-routing.md) for the correct agent name.
6. **NEVER present an execution plan while blocking ambiguities remain.**
7. **NEVER select skills before sparring completes** for Full Pipeline or M+ Targeted Tasks. Sparring catches routing errors before they compound. If the request is vague, run EP.1a Scope Disambiguation first. See [../../shared-references/intake-contract.md](../../shared-references/intake-contract.md) for what counts as a blocking ambiguity.
8. **NEVER include skill outputs in the execution plan.** The plan selects which skills run and in what order — it does NOT pre-empt what those skills produce. Skill outputs include but are not limited to: design decisions (colors, hex codes, typography, layouts, component designs), architecture decisions (database schemas, API structures, file trees, specific library versions), content decisions (copy, messaging, tone), strategy decisions (pricing, positioning, channel mix). If you catch yourself writing specifics that a downstream skill would normally produce with AC review, STOP — you are bypassing that skill's workflow and its AC approval gate. The AC loses the ability to review alternatives when you embed decisions in the plan.
9. **NEVER proceed with incoherent answers.** If disambiguation reveals contradictions — between answers, between answers and Company Brain, or between scope and constraints — surface every conflict and resolve it before planning. A coherent but incomplete picture is better than a complete but contradictory one. See Coherence Validation in [../../shared-references/intake-contract.md](../../shared-references/intake-contract.md).
10. **NEVER write to Company Brain without AC approval.** When a skill surfaces information relevant to the Company Brain, propose the update — show current vs. proposed — and wait for the AC to approve, revise, or dismiss. See [../../shared-references/brain-update-protocol.md](../../shared-references/brain-update-protocol.md).
11. **NEVER skip Company Brain setup.** Company Brain at Good completeness (5 core files) is a hard prerequisite for workflow execution. There is no "proceed without it" option. If the AC says "skip", explain why it's required and invoke `/acit:context`.
12. **NEVER claim completion without verification evidence.** Every skill that writes files must verify the output matches its intent. For UI-producing skills, this means browser-based visual verification with screenshots. For config-producing skills, this means build/run verification. For content-producing skills, this means reading back the written file and confirming accuracy. "Builds successfully" is NOT verification of visual correctness. See [verify-what-you-write.md](verify-what-you-write.md).
13. **NEVER begin execution without writing the plan checklist to disk.** After AC approves the plan, write every step to `orchestrator-state.md` (Stage Progress) and every atomic task to `tasks.md` (Current Sprint, status `todo`) before calling `ExitPlanMode`. Executing a step that has no entry in `tasks.md` is a protocol violation. Update task status immediately as work progresses — never let status go stale.
14. **NEVER recreate what can be extracted.** When the project involves redesigning, refactoring, or rebranding an existing live site or application, brand assets (logos, fonts, color palettes, images) must be extracted from the existing source BEFORE any design or implementation begins. Extracting real CSS values, downloading actual logo files, and obtaining real font files is mandatory. Inventing colors, recreating logos as text, or referencing font files that do not exist is a critical failure.

## Rationalization Table

| Excuse the Model Generates | Reality |
|---|---|
| "The AC said just build it" | The AC approved the goal, not skipping gates. Present per-step skip confirmation. |
| "This is a small project, we can skip validation" | Size doesn't exempt process. Use /acit:triage for XS/S tasks. |
| "We already discussed this in a previous session" | State files are the source of truth, not conversation memory. Re-read state. |
| "The AC seems impatient, I should speed up" | Speed comes from efficiency, not skipping. Present steps concisely but completely. |
| "This step isn't relevant to this type of project" | Present the step anyway. The AC decides relevance, not the orchestrator. |
| "I can infer the AC's preference from prior decisions" | Each decision is explicit. Prior skip ≠ future skip. Ask every time. |
| "I know which agent to use, no need to plan" | The AC cannot verify agent selection after execution starts. Present the plan. The visual-parity incident proves this. |
| "This skill name works as an agent type" | Skills ≠ agents. Check `agents/` directory or [agent-routing.md](agent-routing.md). `tool-agent-browser` is a skill, not an agent. |
| "The request is simple enough to skip intake" | Simple requests carry hidden decisions. A 1-sentence "refactor site" hides design, SEO, scope, and tech choices. Intake surfaces them. Run EP.1a. |
| "I can detect the archetype from context alone" | Archetype detection is step one, not the whole job. The required dimensions for that archetype must be collected before planning. See [intake-contract.md](../../shared-references/intake-contract.md). |
| "This is clearly a Targeted Task, no disambiguation needed" | Broad verbs + vague scope ≠ targeted task. "Refactor the site" could be a CSS tweak or a full rebuild. Disambiguate first, classify second. |
| "The request is clear enough to skip sparring" | Clear to the model ≠ well-decomposed. Sparring catches assumptions treated as facts. Run the 5 checks. |
| "The AC gave enough direction, I can fill in the specifics" | Direction ≠ decisions. "Bold & sporty" scopes the mood, "use Astro" scopes the framework — neither authorizes hex codes, database schemas, file trees, or API designs. Specifics are skill outputs, gated by AC review. |
| "I'll include details in the plan to save time" | The plan selects skills. Skills produce outputs. Embedding outputs in the plan bypasses the skill workflow and its AC review gate. The AC loses the ability to review alternatives, request changes, or skip entirely. This applies to ALL domains: design, architecture, content, strategy. |
| "I covered the key dimensions in my questions" | Check the archetype question pack. Each archetype has mandatory dimensions. Asking 3-4 shallow questions when the archetype requires 7 doesn't satisfy the intake contract. Every dimension must be covered or explicitly waived by the AC. |
| "The answers are clear, no need for coherence check" | Clear individually ≠ consistent collectively. "Target enterprise" + "no auth" is a contradiction. Always cross-validate. |
| "Company Brain is overkill for this project" | Company Brain is required, not optional. 15-20 minutes of context prevents hours of misaligned work. Every skill reads it. |
| "I'll update Company Brain later / at the end" | Brain updates happen at skill boundaries, not later. Stale context degrades every subsequent skill. Propose updates when findings are fresh. |
| "The AC doesn't need to approve this brain update" | NEVER auto-update Company Brain. Every change requires explicit AC approval. The AC controls their strategic context. |
| "It builds successfully, so the UI is correct" | Build success verifies syntax, not visual output. Browser verification is mandatory for UI tasks. A page can build perfectly and look completely wrong. |
| "I'll match the brand colors from memory" | Extract actual hex values from the live site's CSS. Never invent colors. #3D8B37 is not #4E9C00. |
| "I can recreate the logo as styled text" | Download the actual logo file. Recreating brand assets is never acceptable when the original exists and is accessible. |
| "Fonts will load if I write the @font-face rules" | Font files must exist on disk before referencing them. Write @font-face CSS only after confirming font files are present or downloading them. |
| "All pages are built, the feature is done" | Built != verified. Each feature must pass per-feature visual checkpoint (step 3.8a) before the next feature starts. |
| "The pipeline has been running a while, I should wrap up" | The pipeline runs until ALL features are built, reviewed, and visually verified — or the AC explicitly pauses. Stopping mid-pipeline is a failure, not efficiency. |
| "The AC approved the plan, I can just start executing" | Approval unlocks execution only after the plan is written to disk. Write `orchestrator-state.md` Stage Progress and `tasks.md` Current Sprint first, then call ExitPlanMode. |
| "I'll update tasks.md as I go" | All tasks must exist in `tasks.md` with status `todo` before work begins. Adding tasks mid-execution is not acceptable — decompose upfront and track progress in real time. |

## Red Flags

- "If you find yourself presenting an execution plan while disambiguation questions are still open, STOP." → All ready-to-plan fields must be resolved first.
- "If you find yourself selecting agents without consulting agent-routing.md, STOP." → Check the routing reference every time.
- "If you find yourself writing design/architecture/content specifics into the execution plan, STOP." → Those are skill outputs, not plan contents.
- "If you find yourself advancing to the next stage without explicit AC approval at the gate, STOP." → Gates are non-negotiable.
- "If you find yourself stopping the pipeline because 'all features are built', STOP." → Post-build, staging, and production deployment still remain.
