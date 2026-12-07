# Execution Plan — Planning Protocol

The step-by-step protocol behind the Execution Plan in [../SKILL.md](../SKILL.md#execution-plan-mandatory-first-step). Plan examples: [execution-plan-examples.md](execution-plan-examples.md).

0. **Quick size check (before anything else):**
   If the request is obviously XS/S scale (single file change, typo fix, config tweak, CSS value change, simple known-scope bug fix), redirect immediately:
   "This looks like a quick task. Use `/acit:triage <task>` for the fast path — it handles XS/S tasks without full pipeline overhead."
   Only redirect if unambiguously small. If uncertain about scope, proceed to step 1.

1. **Classify the request:**
   - **Full pipeline** — the AC described a product idea → standard Stage 0-5 flow
   - **Targeted task** — the AC described a specific task (e.g., "check visual parity", "run QA on feature X", "review this PR") → skip the full pipeline, plan a focused execution
   - **Resume** — continuing an existing project → load state, identify next steps, plan the upcoming work session

1a. **Scope Disambiguation (every request):**

   Run disambiguation for every request, because even concrete-sounding requests carry hidden decisions about audience, quality bar, constraints, and success criteria.

   For the full disambiguation contract, archetype definitions, question packs, coherence validation, and blocking-ambiguity rules, see [shared-references/intake-contract.md](../../shared-references/intake-contract.md).

   **How it works:**
   1. Resolve the request archetype (website, app, backend, content, analytics, or general) using signal keywords
   2. Check all archetype dimensions — every dimension must be addressed (answered, asked, or explicitly waived)
   3. For concrete requests that already answer all dimensions: run a **confirmation pass** (present extracted answers, AC confirms)
   4. For ambiguous requests: ask archetype-aware questions for each missing dimension
   5. Record disambiguation results in the Execution Plan under a **Scope** section

   **Minimum ready-to-plan threshold:** All 7 ready-to-plan fields must be resolved. No execution plan without them.

   **If the request is user-facing or public-web**, ensure explicit discussion of UX expectations, content/copy, SEO intent, and measurement.

1a-ii. **Coherence Validation (after disambiguation):**

   After all answers are gathered, cross-validate them before proceeding to planning. See the Coherence Validation section in [shared-references/intake-contract.md](../../shared-references/intake-contract.md).

   - Do answers contradict each other?
   - Do answers contradict Company Brain (personas, priorities, red-lines)?
   - Are scope + success criteria + constraints mutually achievable?
   - Does the timeline support the scope?

   **Output:** `COHERENCE CHECK: PASS | FAIL (N conflicts)`. If FAIL, surface each conflict and resolve before planning.

1c. **Stage 0 Sparring** (Full Pipeline and M+ Targeted Tasks):

   Before selecting skills, run the planning sparring protocol: decompose the request into typed atoms, audit existing work, check for simpler paths, surface hard constraints, and identify critical unknowns. Output a SPARRING SUMMARY block. See [../shared-references/planning-sparring.md](../../shared-references/planning-sparring.md).

   Skip for Resume classification or XS/S Targeted Tasks with unambiguous scope.

2. **Select skills and agents** — consult [references/agent-routing.md](agent-routing.md) to match the task to the right agents. For each planned step, identify:
   - Which skill orchestrates the work
   - Which agent(s) will be spawned (by `subagent_type` name from the `agents/` directory)
   - Whether agents can run in parallel or must be sequential
   - What context each agent needs

3. **Present the plan to the AC:**

```
EXECUTION PLAN

Request: <1-sentence summary of what the AC asked for>
Classification: Full Pipeline | Targeted Task | Resume

Scope (if EP.1a ran):
- Archetype: <detected archetype>
- Primary goal: <from disambiguation>
- Key constraints: <from disambiguation>
- Quality bar: <domain-specific quality concerns>
- Unresolved: <any explicitly waived inputs, or "none">

Steps:
1. <Step description>
   - Skill: <skill name or "direct">
   - Agent(s): <agent subagent_type name(s)>
   - Parallel: yes/no
2. <Step description>
   ...

Estimated scope: <XS/S/M/L — how much work this involves>

Adjust or approve?
```

4. **Wait for AC approval** — the AC may:
   - **Approve** — proceed with the plan as presented
   - **Adjust** — swap agents, add/remove steps, change parallelism, change scope
   - **Reject** — start over with a different approach

5. **Write the approved plan to disk (before execution):**

   After AC approval, before calling `ExitPlanMode`, write the plan as a checklist to two persistent files:

   a. **`orchestrator-state.md` — Stage Progress** — map every approved plan step to the appropriate stage checklist entry with `- [ ] step — next`. This is the single source of truth for stage/skill progress.

   b. **`tasks.md` — Current Sprint** — decompose every approved step into atomic tasks with status `todo`. Every task that will be executed must have a row in `tasks.md` before work begins. No task may be executed unless it appears in this file. See [references/orchestration-guide.md](orchestration-guide.md) for the `tasks.md` template and status values.

   Update task status (`todo` → `in-progress` → `done`) as each task starts and completes, because the Stop hook and `/acit:status` read it.

6. **Exit Plan mode** (`ExitPlanMode`) and execute the approved plan.
