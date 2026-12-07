---
name: ops-incident
description: >
  Use when there's a production incident, service outage, or the user needs postmortem
  facilitation and runbook updates. Also use when the user says "the site is down",
  "we have an incident", or "run a postmortem".
  Triggers on /acit:ops-incident <incident-description>.
allowed-tools: Read, Grep, Glob, Bash, WebFetch
argument-hint: "<incident-description>"
license: MIT
compatibility: Claude Code, Codex CLI, Antigravity CLI. Optional tools are used when installed.
metadata:
  acit-domain: ops
  acit-tier: balanced
  acit-side-effects: none
effort: medium
---

# ops-incident — Incident Response & Postmortem


## Overview

Coordinates incident response from initial triage through postmortem and runbook updates. The workflow prioritizes rapid severity classification and containment, followed by structured root cause investigation and blameless retrospective.

---

## Quick Start

```
/acit:ops-incident <incident-description>
```

Examples: `/acit:ops-incident API returning 500 errors`, `/acit:ops-incident site is completely down`, `/acit:ops-incident database connection timeouts`, `/acit:ops-incident run postmortem for yesterday's outage`

## When NOT to Use

- **Code-level debugging** -> use `/acit:de-debug`
- **Code diagnosis** -> use `/acit:de-diagnose`
- **Monitoring setup** -> use `/acit:ops-monitor`
- **Deployment** -> use `/acit:ops-deploy`

## Workflow

| Phase | Name | Mode | Description |
|-------|------|------|-------------|
| 1 | **Triage** | Autonomous | Severity classification (SEV1-4), blast radius, affected systems |
| 2 | **Response Coordination** | Interactive | Assign roles, communication plan, initial containment |
| 3 | **Root Cause Investigation** | Autonomous | Agent: [incident-commander](../../agents/incident-commander.md) coordinates investigation |
| 4 | **Remediation** | Interactive | AC approves fix approach, deploy hotfix |
| 5 | **Postmortem** | Autonomous | Timeline, blameless 5-whys, action items, SLA impact |
| 6 | **Runbook Update** | Autonomous | Update relevant runbooks with lessons learned |

## Phase Details

### Phase 1 — Triage

Immediately classify the incident by severity and scope:

<severity_classification>

| Severity | Definition | Response Time | Examples |
|----------|-----------|---------------|---------|
| **SEV1** | Complete service outage, data loss risk, security breach | Immediate (< 15 min) | Site down, database corruption, active breach |
| **SEV2** | Major feature broken, significant user impact | < 30 min | Payment processing failed, auth broken, major API errors |
| **SEV3** | Minor feature broken, limited user impact | < 2 hours | Search degraded, non-critical API slow, minor UI bug |
| **SEV4** | Cosmetic issue, no functional impact | < 24 hours | Styling broken, non-critical notification delayed |

</severity_classification>

1. Parse the `<incident-description>` for severity indicators
2. Classify severity as SEV1-4 using the table above
3. Determine blast radius: which systems, services, and user segments are affected
4. Identify affected systems and their dependencies
5. Estimate user impact: percentage of users affected, revenue impact if quantifiable

**Output format:**
```markdown
## Incident Triage

**Severity:** SEV<N>
**Status:** Active
**Blast Radius:** <affected systems and services>
**User Impact:** <estimated impact>
**Started:** <estimated start time or "unknown">
```

### Phase 2 — Response Coordination

Coordinate the incident response with the AC:

1. **Role assignment** — Suggest roles based on team context:
   - Incident Commander (IC): owns the timeline and communications
   - Technical Lead: owns the investigation and fix
   - Communications Lead: owns stakeholder updates
2. **Communication plan** — Define who needs to be notified:
   - Internal: engineering team, leadership (for SEV1-2)
   - External: status page update, customer communication (for SEV1-2)
   - Cadence: update frequency based on severity
3. **Initial containment** — Propose immediate actions to limit damage:
   - Rollback recent deployment
   - Enable feature flags / circuit breakers
   - Scale infrastructure
   - Redirect traffic
   - Disable affected feature

Present options to AC for approval before taking any containment action.

### Phase 3 — Root Cause Investigation

The [incident-commander](../../agents/incident-commander.md) agent coordinates systematic investigation:

1. **Timeline reconstruction** — Build a timeline of events leading to the incident
2. **Log analysis** — Search for error patterns, anomalies, and correlations
3. **Change correlation** — Check recent deployments, config changes, and infrastructure changes
4. **Dependency analysis** — Check upstream and downstream service health
5. **Hypothesis formation** — Form and test hypotheses about root cause

**Investigation checklist:**
- Recent deployments (last 24-48 hours)
- Configuration changes
- Infrastructure changes (scaling events, certificate renewals)
- Third-party service status
- Traffic pattern anomalies
- Resource exhaustion (CPU, memory, disk, connections)

### Phase 4 — Remediation

Present the root cause findings and proposed fix to AC:

1. Summarize the root cause with evidence
2. Propose remediation options ranked by speed and risk:
   - **Immediate:** Rollback / hotfix (fast, lower risk)
   - **Short-term:** Targeted fix for root cause
   - **Long-term:** Systemic improvement to prevent recurrence
3. AC approves the fix approach
4. If hotfix required, coordinate with `ops-deploy` for deployment
5. Verify fix resolves the issue — confirm metrics return to normal

### Phase 5 — Postmortem

Generate a blameless postmortem document:

```markdown
## Postmortem: <incident title>

**Date:** <date>
**Severity:** SEV<N>
**Duration:** <total duration>
**Impact:** <user/revenue impact summary>

### Timeline
| Time | Event |
|------|-------|
| HH:MM | <event description> |

### Root Cause
<description of the root cause>

### 5-Whys Analysis
1. Why did <symptom> happen? -> <answer>
2. Why did <answer 1> happen? -> <answer>
3. Why did <answer 2> happen? -> <answer>
4. Why did <answer 3> happen? -> <answer>
5. Why did <answer 4> happen? -> <root cause>

### What Went Well
- <positive observations>

### What Went Wrong
- <process/system failures — no individual blame>

### Action Items
| ID | Action | Owner | Priority | Due Date |
|----|--------|-------|----------|----------|
| AI-1 | <action> | <team/role> | P1/P2/P3 | <date> |

### SLA Impact
- **SLO:** <target>
- **Actual:** <measured>
- **Error Budget Consumed:** <amount>
- **Error Budget Remaining:** <amount>
```

**Blameless culture rules:**
- Focus on system and process failures, never individuals
- Use "the system" or "the process" as subjects, not personal names
- Frame failures as learning opportunities
- Assume everyone acted with the best information they had at the time

### Phase 6 — Runbook Update

Update relevant runbooks with lessons learned:

1. Identify which runbooks should be updated based on the incident type
2. Add a new section or update existing procedures with:
   - Detection steps: how to identify this type of incident faster
   - Response steps: what worked in containment and remediation
   - Escalation triggers: when to escalate and to whom
3. If no relevant runbook exists, create a new one from the postmortem findings
4. Cross-reference the postmortem document

## Constraints

- **Immediate triage required** — severity classification happens before anything else
- **Blameless culture** — never blame individuals; focus on system and process failures
- **SLA impact quantified** — every postmortem includes SLA/SLO impact analysis
- **Postmortem mandatory** — every incident gets a postmortem, regardless of severity
- **Runbook updates mandatory** — every incident produces runbook updates or new runbooks
- **AC-gated remediation** — AC approves all fix approaches before deployment
- **Evidence-based investigation** — root cause claims must cite logs, metrics, or timeline evidence

## Rationalization Resistance

### Core rules

1. **Classify severity for every incident, including "minor" ones**, because the SEV rating drives escalation, response time, and postmortem depth.
2. **Attribute postmortem findings to system and process failures, not individuals**, because blame makes people hide information and leaves the underlying gap unfixed.

### Rationalization Table

| Excuse the Model Generates | Reality |
|---|---|
| "This is too minor for a postmortem" | Every incident gets a postmortem. Small incidents reveal systemic issues. |
| "The developer who deployed the bad code caused this" | Blame the process that allowed the bad deploy, not the person. |
| "We can skip the runbook update, it was a one-off" | Every incident produces a runbook update. One-offs become patterns. |

### Red Flags

- "If you find yourself blaming an individual, stop." -> Reframe as a system/process failure.
- "If you find yourself skipping the postmortem for a 'minor' incident, stop." -> Every incident gets a postmortem.
- "If you find yourself deploying a fix without AC approval, stop." -> AC gates all remediation actions.


## Integration

| Direction | Skills |
|-----------|--------|
| **Called By** | `run`, `ops-monitor` (trigger) |
| **Calls** | `de-debug` (root cause), `de-diagnose` (investigation), `ops-deploy` (hotfix) |
| **Consumes** | `ops-monitor` alerts, `ops-deploy` deployment records, system logs |
| **Produces** | Incident report, postmortem, updated runbooks, SLA tracking |

## Error Recovery

| Situation | Detection | Response | Escalation |
|-----------|-----------|----------|------------|
| Unclear incident description | Cannot determine severity from input | Ask AC for immediate clarification — do not delay triage | Default to SEV2 if AC unreachable and impact unclear |
| No logs available | Log sources inaccessible or empty | Document the gap; investigate via other signals (metrics, recent changes) | Note in postmortem as a monitoring gap action item |
| Root cause not found | Investigation exhausts all hypotheses | Document what was ruled out; propose monitoring improvements to catch next occurrence | Escalate to AC with "root cause unknown" finding |
| Multiple simultaneous incidents | More than one active incident detected | Triage each separately; check for common root cause | AC prioritizes which to address first |
| Incident during deployment | ops-deploy is mid-flight when incident occurs | Immediate rollback recommendation; correlate with deployment changes | Coordinate with ops-deploy for rollback |
| Stakeholder pressure to skip postmortem | AC or team wants to skip due to time pressure | Explain that postmortems are mandatory; offer a lightweight format | Minimum viable postmortem: timeline + root cause + 3 action items |

## Edge Cases

| Scenario | Handling |
|----------|----------|
| Postmortem-only request (no active incident) | Skip Phases 1-4; gather incident details from AC retrospectively; proceed with Phase 5-6 |
| Cascading failure across services | Triage as SEV1; map the dependency chain; identify the originating failure; document cascade path in postmortem |
| Intermittent issue (not reproducible) | Classify at highest observed severity; focus investigation on timing patterns and correlation with external events |
| Third-party service outage | Document the external dependency; focus postmortem on blast radius containment and fallback improvements |
| Security incident | Classify as SEV1 minimum; recommend involving security team; limit information sharing per security protocols |
| Customer-reported incident (no internal alerts) | Note the monitoring gap as a finding; add alerting improvement to action items |

## Session Artifacts

| Artifact | Location | Created By | Consumed By |
|----------|----------|------------|-------------|
| Incident triage | `.acit/outcomes/<slug>/incident-triage.md` | Phase 1 | Phases 2-6, AC |
| Communication plan | `.acit/outcomes/<slug>/comms-plan.md` | Phase 2 | AC, stakeholders |
| Investigation log | `.acit/outcomes/<slug>/investigation-log.md` | Phase 3 | Phase 4, Phase 5 |
| Postmortem | `.acit/outcomes/<slug>/postmortem.md` | Phase 5 | AC, engineering team |
| Updated runbooks | `.acit/outcomes/<slug>/runbook-updates.md` | Phase 6 | Operations team |
| SLA impact report | Embedded in postmortem | Phase 5 | AC, leadership |

## References

- **[ops-monitor](../ops-monitor/SKILL.md)** — Production health monitoring for detecting incidents
- **[ops-deploy](../ops-deploy/SKILL.md)** — Deployment orchestration for hotfix deployments
- **[de-debug](../de-debug/SKILL.md)** — Code-level debugging for root cause investigation
- **[de-diagnose](../de-diagnose/SKILL.md)** — Code diagnosis for investigation support
