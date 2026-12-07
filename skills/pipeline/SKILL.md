---
name: pipeline
description: >
  Use when the user needs a cross-domain execution plan for a business outcome,
  wants to map which skills and domains are needed and in what order, or when
  /acit:run needs a pipeline after outcome definition. Also use when the user
  says "plan the execution", "what's the roadmap", or "how do we get there".
  Triggers on /acit:pipeline <outcome-name>.
disable-model-invocation: true
argument-hint: "<outcome-name>"
license: MIT
compatibility: Claude Code, Codex CLI, Antigravity CLI. Optional tools are used when installed.
metadata:
  acit-domain: core
  acit-tier: balanced
  acit-side-effects: none
effort: medium
---

# pipeline -- Cross-Domain Execution Planning


## Overview

Designs a multi-stage pipeline that sequences skills from multiple domains to deliver a named business outcome. The pipeline captures dependencies, parallelization opportunities, decision gates, and handoff protocols so that a NEXUS orchestrator (or a human) can execute it stage by stage.

## When NOT to Use

- **Single-domain task** → use the domain skill directly (e.g., `/acit:de-implement`)
- **Process mapping** → use `/acit:pr-map` (pipeline is for outcome execution, not process documentation)
- **Already have a pipeline** → check `.acit/outcomes/<slug>/pipeline.md`; edit directly if minor changes needed
- **Task decomposition** → use `/acit:de-brainstorm` then `/acit:de-implement` (pipeline is strategic, not task-level)

## Quick Start

```
/acit:pipeline <outcome-name>
```

Where `<outcome-name>` is a short label for the desired business outcome (e.g., `launch-saas-mvp`, `rebrand-website`, `quarterly-compliance-audit`).

## Workflow

| Phase | Name | Mode | Description |
|-------|------|------|-------------|
| 1 | **Read Outcome** | Autonomous | Parse the outcome name, gather context from the user, clarify scope |
| 2 | **Assess Domains** | Autonomous | Scan all 23 domains and 65 skills to identify which are needed |
| 3 | **Design Sequence** | Autonomous | Map skill invocations into stages with dependencies and parallelism |
| 4 | **Define Acceptance** | Autonomous | Write stage-level acceptance criteria and decision gates |
| 5 | **Hardening Gate** | Autonomous | 4 adversarial passes + cold start test before AC sees the plan |
| 6 | **AC Review** | Interactive | Present the pipeline to the AC for approval or revision |
| 7 | **Write Pipeline** | Autonomous | Produce the final `pipeline.md` execution plan |

---

## Workflow Protocol

This skill must behave as a guided workflow, not a one-shot pipeline dump.

- Announce each phase transition using the format in [../shared-references/workflow-protocol.md](../shared-references/workflow-protocol.md).
- After Phases 1-4, summarize the output before moving on.
- Phase 5 (Hardening Gate) runs autonomously. Phase 6 (AC Review) is a hard pause. Do not continue to Phase 7 until the AC explicitly approves.
- If a phase is skipped or compressed, state the reason and outcome impact before continuing.
- When Phase 7 completes, end with `Recommended next:` and point the AC to the most likely follow-up command.

## Phase 1: Read Outcome

1. Parse `<outcome-name>` from the invocation.
2. Ask the AC to describe the outcome in 2-4 sentences if the name alone is ambiguous.
3. Identify constraints: timeline, budget envelope, team capacity, existing assets.
4. Record the outcome definition and constraints for use in later phases.

## Phase 2: Assess Domains

Use the domain assessor agent to scan all 23 domains against the outcome.

For domain and skill details, read [references/domain-catalog.md](references/domain-catalog.md).

### Process

1. Load the domain catalog (23 domains, 65 skills).
1a. Check [references/runbooks.md](references/runbooks.md) for a matching project archetype. If a runbook matches, use its domain list and skip rationale as a starting baseline for the domain assessor. The AC can customize from there.
2. For each domain, evaluate whether the outcome requires it. The assessor applies a relevance threshold -- a domain is included only when a concrete skill invocation can be justified. This keeps false positives at or below 1 per pipeline.
3. For each relevant domain, list the specific skills needed and their expected inputs/outputs.
4. Produce a **domain map**: a table of selected domains, skills, and rationale.

## Phase 3: Design Sequence

Arrange the selected skills into an ordered, layered execution plan.

For pipeline design patterns, read [references/pipeline-design.md](references/pipeline-design.md).

### Process

1. Build a dependency graph from skill inputs/outputs -- a skill cannot start until its required inputs exist.
2. Group skills into **stages** (layers). Skills within a stage have no mutual dependencies and can run in parallel.
3. Identify the **critical path** -- the longest chain of dependent stages that determines minimum pipeline duration.
4. Mark **decision gates** -- points where a human must approve before the next stage begins (e.g., legal review, brand sign-off, budget approval).
5. Define **handoff protocols** between stages: what artifact each stage produces and what the next stage consumes.

Use the pipeline optimizer agent to refine parallelization and surface the critical path. For optimizer details, read [../../agents/pipeline-optimizer.md](../../agents/pipeline-optimizer.md).

## Phase 4: Define Acceptance

For each stage, write acceptance criteria that are concrete and verifiable:

- Each criterion answers: "How do we know this stage is done?"
- Criteria must be pass/fail -- no subjective judgments like "looks good."
- Include at least one criterion per skill invocation in the stage.
- For decision gates, specify who approves and what evidence they review.

## Phase 5: Hardening Gate

Run 4 internal adversarial passes on the pipeline BEFORE presenting to the AC. These are role-switching checks, not separate agent spawns.

| Pass | Role | Question | Detects |
|------|------|----------|---------|
| 1 | **Outside Observer** | Can someone unfamiliar follow this? | Vague gates, missing context, tribal knowledge |
| 2 | **Skeptical Implementer** | What stops day-1 execution? | Missing inputs, unclear first step, assumed tooling |
| 3 | **Risk Assessor** | What breaks if assumptions are wrong? | Single points of failure, missing fallbacks |
| 4 | **Devil's Advocate** | Should we build this at all? | Premise weakness, AHA simpler path |

Classify any blocker found per [../shared-references/barrier-taxonomy.md](../shared-references/barrier-taxonomy.md).

After all 4 passes, run the Cold Start Test per [../shared-references/cold-start-test.md](../shared-references/cold-start-test.md). If FAIL, fix gaps before Phase 6.

## Phase 6: AC Review

Present the complete pipeline to the AC:

1. **Summary**: outcome, total stages, estimated critical-path length, domains involved.
2. **Stage table**: stage number, name, skills invoked, parallelism, acceptance criteria, gate (if any).
3. **Dependency graph**: ASCII or Mermaid visualization of stage ordering.
4. **Risk notes**: stages with the highest uncertainty or longest duration.

Wait for the AC to approve, request changes, or reject. If changes are requested, return to the relevant phase (2, 3, or 4) and re-present.

## Phase 7: Write Pipeline

After AC approval, produce the final execution plan:

1. Write `pipeline.md` to the working directory (or a location the AC specifies).
2. The file contains: outcome definition, stage-by-stage plan with acceptance criteria, dependency graph, handoff protocols, decision gates, and a NEXUS handoff template.
3. The NEXUS handoff template is a structured block at the end of `pipeline.md` that a NEXUS orchestrator can parse to begin automated execution.
4. Show completion summary:

```text
PIPELINE COMPLETE

Saved:
- pipeline.md

Recommended next:
1. /acit:run <outcome-name> — execute the approved pipeline through the orchestrator
2. Review or revise the pipeline if any stage, gate, or dependency still feels wrong
```

For the NEXUS handoff template format, read [references/pipeline-design.md](references/pipeline-design.md).

## Pipeline Templates

For comprehensive project-type runbooks (18 archetypes with skills, emphasis, timelines, and parallel track configs), see [references/runbooks.md](references/runbooks.md).

For starter pipeline templates (SaaS MVP, Content Website, API/Backend Service), read [references/pipeline-design.md](references/pipeline-design.md) (Pipeline Templates section).

## Error Recovery

| Situation | Detection | Response | Escalation |
|-----------|-----------|----------|------------|
| Outcome description too vague | Domain assessor cannot determine required domains | Ask AC to describe the outcome in 2-4 sentences with concrete deliverables | After 2 clarification rounds, proceed with conservative domain selection |
| Domain assessor includes too many domains | More than 12 domains flagged for a single outcome | Review each domain: challenge "nice to have" inclusions, require concrete skill justification | Present trimmed list to AC for approval |
| Circular dependency detected | Pipeline optimizer finds cycle in dependency graph | Return to Phase 3 to restructure; break cycle by introducing intermediate artifact | If unresolvable, present cycle to AC for architectural guidance |
| Critical path exceeds timeline | Optimizer reports critical path > AC's stated deadline | Propose scope reduction, increased parallelism, or domain removal | AC decides: extend timeline, cut scope, or accept risk |
| AC rejects pipeline 3 times | 3 revision cycles in Phase 6 | Summarize all feedback; ask what fundamental restructuring is needed | Suggest simplifying to fewer stages and iterating |
| Missing skill capability | Required domain has no matching skill in catalog | Flag gap to AC; suggest manual execution or alternative domain | Document gap for future skill creation |
## Edge Cases

| Scenario | Handling |
|----------|----------|
| Outcome requires only 1-2 domains | Create minimal pipeline; skip complexity of multi-stage design |
| Outcome is purely internal (no users) | Exclude user-facing domains (ux, ds, cs, pb) from assessment |
| Outcome has no clear deliverables | Ask AC to list concrete artifacts before proceeding with domain assessment |
| Two outcomes share dependencies | Note shared resources; recommend sequencing or parallel capacity planning |
| AC wants to run all domains "just in case" | Push back with cost/time analysis; recommend starting lean and adding domains in iteration |
## Session Artifacts

| Artifact | Location | Created By | Consumed By |
|----------|----------|------------|-------------|
| `pipeline.md` | Working directory or AC-specified location | This skill (Phase 7) | run (stage sequencing), NEXUS orchestrator |
| Domain map table | Inside `pipeline.md` | Domain assessor agent | Pipeline optimizer agent, run |
| NEXUS handoff template | Appended to `pipeline.md` | This skill (Phase 7) | NEXUS orchestrator |
| Dependency graph | Inside `pipeline.md` | Pipeline optimizer agent | run, AC review |

## Constraints

- This skill designs pipelines; it does not execute them. Execution is the responsibility of a NEXUS orchestrator or the AC.
- The domain assessor targets no more than 1 false-positive domain inclusion per pipeline. Over-inclusion wastes execution resources.
- Every stage must have at least one concrete acceptance criterion before the pipeline is finalized.
- Decision gates cannot be skipped during execution -- they exist to prevent cascading errors across domains.
- The skill never modifies project source code. Its only output is `pipeline.md` (and console interaction).
## Rationalization Resistance

### Iron Laws

1. **NEVER design a pipeline without reading the outcome definition first.** Pipelines serve outcomes — no outcome, no pipeline.
2. **NEVER omit domain assessment.** Every domain must be evaluated for relevance, even if most are skipped.

### Rationalization Table

| Excuse the Model Generates | Reality |
|---|---|
| "This is a simple project, one domain is enough" | Assess all domains. Simple projects still need validation and deployment. |
| "I know which skills are needed" | Use the domain-assessor agent. Your intuition may miss cross-domain dependencies. |
| "Parallelization isn't needed for this" | Always map dependencies first. Serial-by-default wastes time. |
| "The AC already described the pipeline they want" | AC input informs; it doesn't replace domain assessment and dependency analysis. |

### Red Flags

- "If you find yourself listing skills without dependency mapping, STOP." → Dependencies determine execution order.
- "If you find yourself skipping the AC review of the pipeline, STOP." → The AC must approve the execution plan.

## Integration

| Direction | Skills |
|-----------|--------|
| **Called By** | `run` (Step 1.5) |
| **Calls** | `domain-assessor` (agent), `pipeline-optimizer` (agent) |
| **Consumes** | `.acit/outcomes/<slug>/outcome.md` |
| **Produces** | `.acit/outcomes/<slug>/pipeline.md` |

## References

- **[domain-assessor Prompt Template](../shared-references/agent-templates/domain-assessor-prompt.md)** — Structured prompt template with {{placeholder}} variables

- **[Pipeline Design](references/pipeline-design.md)** -- Multi-stage execution plans, parallelization, decision gates, handoff protocols, NEXUS handoff template
- **[Domain Catalog](references/domain-catalog.md)** -- All 23 domains and 65 skills with triggers, inputs, outputs, and dependency graph
- **[Domain Assessor](../../agents/domain-assessor.md)** -- Multi-domain scanner agent
- **[Pipeline Optimizer](../../agents/pipeline-optimizer.md)** -- Parallelization and critical-path analysis agent
- **[Runbooks](references/runbooks.md)** — 19 project-type runbooks with pre-configured pipeline configurations
- **[Barrier Taxonomy](../shared-references/barrier-taxonomy.md)** — Blocker classification for Hardening Gate
- **[Cold Start Test](../shared-references/cold-start-test.md)** — Plan self-sufficiency checklist for Hardening Gate
- **[Workflow Protocol](../shared-references/workflow-protocol.md)** — Canonical phase transition, skip, resume, and completion output contract
