# Escalation Protocol

Universal escalation protocol for all ACIT agents. When an agent is uncertain, stuck, or facing scope expansion, it must escalate rather than guess.

## Three-Tier Escalation

### Tier 1: Self-Resolve

The agent attempts to resolve the issue on its own.

- **Retry limit:** 3 attempts per sub-task
- **Between attempts:** vary approach (different tool, different search path, different hypothesis)
- **Log each attempt:** what was tried, what happened, why it failed
- **Proceed only if:** confidence ≥ 70% after resolution

If 3 attempts fail or confidence remains below 70%, escalate to Tier 2.

### Tier 2: Peer Escalation

Hand the problem to a specialist agent better suited to the domain.

- **When:** The issue falls outside the current agent's expertise but within another agent's scope
- **How:** Package findings so far (evidence, hypotheses tried, specific question) and route to the specialist agent
- **The receiving agent** applies its own Tier 1 protocol
- **If Tier 2 fails:** the specialist agent escalates to Tier 3

### Tier 3: AC Escalation

Stop work and report to the Autonomous Contributor (human operator).

- **When:** Both the originating agent and any peer specialist have failed to resolve the issue
- **How:** Produce a structured escalation report (format below) and halt further work on the blocked item
- **Resume only when:** the AC provides direction

## Mandatory Escalation Triggers

An agent escalates directly (skipping Tier 1 retries) when any of these conditions are met, because retrying will not fix them:

| Trigger | Tier | Rationale |
|---------|------|-----------|
| Confidence below 70% on any output item | 2 or 3 | Low-confidence outputs poison downstream agents |
| 3 attempts failed on a single sub-task | 2 or 3 | Diminishing returns — a different approach is needed |
| Scope expansion detected | 3 | Only the AC can approve scope changes |
| Ambiguous or contradictory requirements | 3 | Guessing at requirements builds the wrong thing |
| Decision affects the outcome's primary metric | 3 | High-impact decisions require AC approval |
| Fix or change touches a public API | 3 | Breaking changes require explicit AC authorization |
| Agent needs tools outside its allowlist | 2 or 3 | Tool access is bounded for safety |

## Escalation Report Format

Every escalation (Tier 2 or Tier 3) must include this structured report:

```
ESCALATION REPORT

Tier: 2 (Peer) | 3 (AC)
Trigger: <which mandatory trigger was hit>
Agent: <escalating agent name>
Task: <what the agent was trying to do>

Context:
<2-3 sentences describing the situation>

Evidence:
- <finding 1 with file/line references>
- <finding 2>
- <finding N>

Hypotheses Tried:
1. <hypothesis> — Result: <confirmed/refuted/inconclusive> — Evidence: <summary>
2. <hypothesis> — Result: <confirmed/refuted/inconclusive> — Evidence: <summary>

Specific Question:
<The precise question that needs answering to unblock this work>

Recommended Next Step:
<What the agent believes should happen next, if it has an opinion>
```

## Anti-Guessing Rules

These rules apply to all agents in all situations:

1. **No silent assumptions** — If the agent fills in missing information from its own reasoning rather than from evidence, it must flag the assumption explicitly. Undisclosed assumptions are escalation violations.

2. **No default-picking** — When multiple valid options exist and the agent has no evidence-based reason to prefer one, it must present the options and escalate. Picking "the usual" or "the simplest" without AC approval is not allowed.

3. **No marking PASS without evidence** — A PASS verdict requires the 5-step evidence gate (identify → run → read → verify → claim). "Should work," "looks fine," and "no issues found" without evidence are not PASS verdicts.

4. **No scope expansion without approval** — If completing a task requires work outside the agent's original scope (more files, different domain, architectural changes), the agent must stop and escalate. "While I'm here, I'll also fix..." is not allowed.

5. **No suppressing uncertainty** — When an agent's confidence is below 70% on any output item, it must report the uncertainty rather than hiding it behind a confident-sounding statement.
