---
name: pr-automate
description: >
  Use when the user wants to automate a repetitive workflow, needs automation
  opportunities identified, or wants to design process automation. Also use when
  the user says "automate this", "this is too manual", or "can we script this".
  Triggers on /acit:pr-automate <workflow>.
argument-hint: "<workflow>"
license: MIT
compatibility: Claude Code, Codex CLI, Antigravity CLI. Optional tools are used when installed.
metadata:
  acit-domain: pr
  acit-tier: balanced
  acit-side-effects: none
effort: medium
---

# pr-automate — Workflow Automation Design & Implementation

## Overview

Analyzes a named workflow or process, identifies repetitive manual steps that are candidates for automation, proposes measurable acceptance criteria for AC approval, then designs and implements the automation using the most appropriate tooling.

```
/acit:pr-automate <workflow>
```

Where `<workflow>` is a process name, description, or reference to a documented workflow (e.g., `invoice-reminders`, `deploy-staging`, `weekly-report`).


## When NOT to Use

- **Process mapping** → use `/acit:pr-map`
- **CI/CD setup** → use `/acit:ops-setup`
- **Code implementation** → use `/acit:de-implement`

## Workflow

| Phase | Name | Mode | Description |
|-------|------|------|-------------|
| 1 | **Read Process Map** | Autonomous | Locate and analyze the target workflow — documentation, scripts, config, or user description |
| 2 | **Identify Opportunities** | Autonomous | Map each step, flag manual/repetitive steps, score automation ROI |
| 3 | **Propose Criteria** | Interactive | Present automation candidates with acceptance criteria to AC for approval |
| 4 | **AC Approves** | Interactive | AC reviews, adjusts, and approves the automation scope and criteria |
| 5 | **Select Tools** | Autonomous | Evaluate automation approaches against constraints and select the best fit |
| 6 | **Design Automation** | Interactive | Present the automation architecture, integration points, and error handling to AC |
| 7 | **Implement** | Autonomous | Build the automation, configure triggers, wire integrations, verify against acceptance criteria |

---

## Phase Details

### Phase 1 — Read Process Map

Search for existing documentation of the target workflow:

1. Check for process docs in common locations (`docs/`, `README`, wiki references, runbooks)
2. Search the codebase for scripts, GitHub Actions, cron configs, or Makefiles related to the workflow
3. If no documentation exists, ask AC to describe the workflow step-by-step
4. Produce a **Process Inventory** listing every step with: actor (human/system), frequency, duration estimate, and inputs/outputs

### Phase 2 — Identify Opportunities

<automation_assessment>

#### Bottleneck Identification

Apply these methodologies to surface automation candidates:

- **Process mining** — Analyze existing logs, scripts, and commit history for repeated patterns
- **Time studies** — Estimate time per step from process documentation or AC input
- **Value stream analysis** — Map value-adding vs. non-value-adding steps; target non-value-adding steps first

</automation_assessment>

For each step in the Process Inventory:

- **Classify**: fully automatable / partially automatable / requires human judgment
- **Score ROI**: `(frequency x time_per_occurrence) / estimated_implementation_effort`
- **Flag risks**: data sensitivity, error impact, compliance requirements
- **Rank** candidates by ROI score, filtering out steps where human judgment is irreplaceable

<automation_assessment>

#### ROI Calculation

For each candidate, compute:

```
Implementation cost:    <hours x hourly rate>
Monthly time savings:   <minutes_saved_per_run x runs_per_month / 60>
Error reduction value:  <error_rate x cost_per_error x runs_per_month>
Total monthly benefit:  <time_savings + error_reduction_value>
Payback period:         <implementation_cost / total_monthly_benefit>
```

Classify payback: <1 month = Quick Win, 1-6 months = Strategic, >6 months = Reconsider.

</automation_assessment>

Output: **Automation Candidates Table** with columns: Step, Classification, ROI Score, Risk Level, Recommended Approach.

### Phase 3 — Propose Criteria

Present to AC:

1. The ranked Automation Candidates Table
2. For each recommended candidate, propose **measurable acceptance criteria**:
   - Trigger condition (what starts it)
   - Expected outcome (what it produces)
   - Timing constraint (latency, schedule)
   - Error handling (what happens on failure)
   - Success metric (how to verify it works)

Wait for AC feedback before proceeding.

### Phase 4 — AC Approves

AC reviews the proposal and:

- Approves, modifies, or rejects each candidate
- Adjusts acceptance criteria
- Sets priority order if multiple automations are approved
- Declares any constraints (budget, platform restrictions, security requirements)

Only approved candidates proceed to Phase 5.

### Phase 5 — Select Tools

<automation_assessment>

#### Tool Selection Framework

For the full tool comparison matrix and decision path, read [references/automation-tools.md](references/automation-tools.md).

</automation_assessment>

For each approved automation, evaluate tooling options against:

- **Complexity**: simple trigger-action vs. multi-step orchestration
- **Environment**: cloud vs. on-prem, existing infrastructure
- **Integration points**: APIs available, authentication requirements
- **Maintenance burden**: team expertise, vendor lock-in
- **Cost**: free tier sufficiency, scaling costs

For detailed tool comparison and decision criteria, read [references/automation-tools.md](references/automation-tools.md).

Present tool recommendation to AC with rationale.

### Phase 6 — Design Automation

<automation_assessment>

#### Automation Patterns

Select the appropriate pattern for each automation:

- **Scheduled jobs** — Time-triggered recurring tasks (reports, cleanups, syncs)
- **Event-driven triggers** — React to external events (webhooks, file changes, messages)
- **Approval workflows** — Automated preparation with human gate before execution
- **Data pipelines** — Extract-transform-load sequences for data movement
- **Notification chains** — Cascading alerts based on conditions and escalation rules

#### Risk Assessment

For each automation, evaluate:

| Risk Dimension | Assessment | Mitigation |
|----------------|------------|------------|
| **Failure impact** | What breaks if automation fails? | Fallback to manual process |
| **Data corruption** | Can bad data propagate? | Validation checks, dry-run mode |
| **Cascading failure** | Does failure trigger other failures? | Circuit breakers, isolation |
| **Silent failure** | Can it fail without anyone noticing? | Health checks, heartbeat monitoring |
| **Security exposure** | Does automation handle secrets/PII? | Vault integration, audit logging |

</automation_assessment>

Produce an automation design document covering:

1. **Architecture diagram** (text-based): trigger -> steps -> output
2. **Integration points**: APIs, webhooks, file watchers, schedules
3. **Data flow**: what data moves where, transformations needed
4. **Error handling**: retry logic, fallback paths, alerting
5. **Monitoring**: how to know it is working, health checks
6. **Rollback plan**: how to disable or revert
7. **Human-in-the-loop checkpoints**: where human review is required before proceeding

Present to AC for design approval before implementation.

### Phase 7 — Implement

<automation_assessment>

#### Incremental Automation Strategy

Follow the progression:

1. **Manual** — Document the exact steps (baseline)
2. **Assisted** — Scripts that help but require human execution
3. **Semi-automated** — Automation runs but requires human trigger or approval
4. **Fully automated** — End-to-end automation with monitoring and alerting

Start at the lowest level that delivers value; advance only when the previous level is stable.

</automation_assessment>

Execute the approved design:

1. Create configuration files, scripts, or workflow definitions
2. Set up triggers (cron, webhook, event-based)
3. Implement error handling and logging
4. Write verification tests or smoke checks
5. Document the automation in the project (runbook, README section)
6. Verify each acceptance criterion with evidence
7. Present completion report to AC

## Constraints

- **AC approval required** — Phases 3-4 and Phase 6 are interactive gates; never auto-approve
- **Evidence-based verification** — every acceptance criterion must be verified with proof, not claims
- **Max 3 attempts** per implementation subtask before escalating to AC
- **Reversible by default** — all automations must include a disable/rollback mechanism
- **No credential storage in code** — secrets go in environment variables, vaults, or platform secret stores
- **Incremental rollout** — start semi-automated before going fully automated
- **Monitoring mandatory** — every automation must have health checks and failure alerting
## Rationalization Resistance

### Core rules

1. Understand the current process before automating it, because automating an unmapped process locks in its hidden problems.
2. Calculate ROI for every automation candidate, because not everything is worth automating now.

### Rationalization Table

| Excuse the Model Generates | Reality |
|---|---|
| "Automate everything" | Assess ROI. Not everything is worth automating now. |
| "The process is simple enough" | Map it first. Simple-looking processes hide complexity. |

### Red Flags

- "If you find yourself automating without mapping the process, stop." → Map first.
- "If you find yourself skipping ROI, stop." → Justify the investment.


## Integration

| Direction | Skills |
|-----------|--------|
| **Called By** | User directly |
| **Calls** | — |
| **Consumes** | Process map from `pr-map`, codebase |
| **Produces** | Automation design, implementation plan |

## Error Recovery

| Situation | Detection | Response | Escalation |
|-----------|-----------|----------|------------|
| No process documentation found | Search returns no docs, scripts, or configs | Ask AC to describe workflow verbally; build inventory from scratch | If AC cannot describe, suggest running `pr-map` first |
| ROI data is unavailable | AC cannot provide frequency or duration estimates | Use conservative estimates with explicit assumptions noted | Flag to AC that ROI scores are low-confidence |
| Selected tool cannot support requirement | Integration test fails or API limitation discovered | Evaluate next-best tool from selection matrix | Present trade-off analysis to AC for re-selection |
| Automation fails during implementation | Tests fail, integration errors, unexpected behavior | Isolate failing component; fall back to semi-automated approach | After 3 attempts, present blockers to AC with alternatives |
| Credential or permission issues | Authentication errors, 403/401 responses | Verify permissions; request AC to provision access | If access cannot be granted, redesign to avoid the dependency |
| Automation produces incorrect output | Validation checks detect data mismatch | Halt automation; compare expected vs actual output | Present discrepancy to AC with root cause analysis |
## Edge Cases

| Scenario | Handling |
|----------|----------|
| Workflow has no clear trigger (ad-hoc process) | Help AC define a trigger: schedule, event, or manual button; document the trigger decision |
| Multiple teams own different steps | Map ownership boundaries; design automation per owner with clear handoff interfaces |
| Workflow changes frequently | Favor configuration-driven automation over hard-coded logic; build in easy modification paths |
| Automation would eliminate someone's role | Flag organizational impact to AC; recommend gradual transition with role evolution plan |
| External service has no API | Evaluate browser automation, email parsing, or file-based integration as alternatives |
| Compliance requires audit trail | Add logging, version tracking, and approval records to automation design |
## Session Artifacts

| Artifact | Location | Created By | Consumed By |
|----------|----------|------------|-------------|
| Process Inventory | Phase 1 output | Read Process Map phase | Identify Opportunities phase |
| Automation Candidates Table | Phase 2 output | Identify Opportunities phase | Propose Criteria phase |
| Accepted criteria + scope | Phase 4 output | AC approval | Select Tools + Design phases |
| Tool selection rationale | Phase 5 output | Select Tools phase | Design Automation phase |
| Automation design document | Phase 6 output | Design Automation phase | Implement phase |
| Completion report + evidence | Phase 7 output | Implement phase | AC for sign-off |

## References

- **[Automation Tools](references/automation-tools.md)** — Decision framework for selecting automation platforms, ROI calculation templates, automation patterns, risk assessment guides
