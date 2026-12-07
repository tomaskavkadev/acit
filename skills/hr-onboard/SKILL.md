---
name: hr-onboard
description: >
  Use when the user needs onboarding checklists, 30/60/90 day plans, buddy
  assignments, or new hire knowledge mapping. Also use when the user says
  "onboard a new hire", "create a 30/60/90 plan", or "set up onboarding".
  Triggers on /acit:hr-onboard <new-hire-or-role>.
argument-hint: "<new-hire-or-role>"
license: MIT
compatibility: Claude Code, Codex CLI, Antigravity CLI. Optional tools are used when installed.
metadata:
  acit-domain: hr
  acit-tier: balanced
  acit-side-effects: none
effort: medium
---

# hr-onboard — Employee Onboarding

## Overview

Designs a structured onboarding experience for a new hire, covering pre-arrival through the first 90 days. Produces measurable milestones, timeframe-specific checklists, buddy assignments, and a knowledge map — all approved by the AC before handoff to the team.

```
/acit:hr-onboard <new-hire-or-role>
```

## When NOT to Use

- **Customer onboarding** -> use `/acit:cs-onboard`
- **Hiring and recruitment** -> use `/acit:hr-hire`
- **Process documentation** -> use `/acit:pr-document`

## Workflow

| Phase | Name | Mode | Description |
|-------|------|------|-------------|
| 1 | **Load Context** | Autonomous | Read role from hr-hire, team structure, existing processes |
| 2 | **Onboarding Plan** | Interactive | Define 30/60/90 day milestones, buddy assignment |
| 3 | **Checklist Generation** | Autonomous | Pre-arrival, Day 1, Week 1, Month 1 checklists |
| 4 | **Knowledge Mapping** | Autonomous | Required reading, tools access, key contacts |
| 5 | **Review** | Interactive | AC reviews onboarding plan |

## Phase Details

### Phase 1 — Load Context

<onboarding_phase>

Gather context from available sources:
- **Role definition**: load from `hr-hire` output if available, otherwise ask AC
- **Team structure**: reporting line, peers, cross-functional collaborators
- **Existing SOPs**: check `pr-document` outputs for relevant processes
- **Tool stack**: identify all tools the new hire will need access to
- **Company brain**: read `.acit/company-brain/*` for culture, values, and norms

If the new hire is a specific person, personalize based on their background. If it is a role template, keep it generic with customization placeholders.

</onboarding_phase>

### Phase 2 — Onboarding Plan

<onboarding_phase>

Design the 30/60/90 day plan with AC input:
- **Day 1-30 (Learn)**: orientation, team introductions, tool setup, first small wins
- **Day 31-60 (Contribute)**: independent task ownership, process familiarity, peer feedback
- **Day 61-90 (Own)**: full workload, measurable output targets, first performance check-in
- **Buddy assignment**: select a peer mentor; define buddy responsibilities and check-in cadence
- **Milestone definitions**: each milestone must be measurable and observable

Present plan to AC for approval. Every milestone must have a clear "done" criteria.

</onboarding_phase>

### Phase 3 — Checklist Generation

<onboarding_phase>

Generate timeframe-specific checklists:
- **Pre-arrival**: equipment ordering, account provisioning, welcome email, desk/remote setup
- **Day 1**: welcome meeting, tool logins, security training, team introductions, buddy intro
- **Week 1**: role expectations walkthrough, key process overview, first task assignment
- **Month 1**: first milestone review, buddy check-in, feedback collection, 30-day retro

Each checklist item includes: task, owner (HR/manager/buddy/new hire), due date, and completion criteria.

</onboarding_phase>

### Phase 4 — Knowledge Mapping

<onboarding_phase>

Map everything the new hire needs to know:
- **Required reading**: company handbook, team wiki, role-specific documentation
- **Tools access**: every tool with setup instructions and login process
- **Key contacts**: who to ask for what, with names, roles, and topics
- **Domain knowledge**: industry/product context the role requires
- **Learning resources**: courses, guides, or shadowing sessions

Never assume the new hire knows the tools. Map every tool with explicit setup steps.

</onboarding_phase>

### Phase 5 — Review

Present the complete onboarding package to the AC:
1. 30/60/90 day plan with measurable milestones
2. Buddy assignment with responsibilities
3. Timeframe-specific checklists (pre-arrival through Month 1)
4. Knowledge map with required reading, tools, and contacts
5. Recommended check-in schedule

Offer three options: **Approve**, **Edit** (specific changes), or **Regenerate** (restart a phase).

## Constraints

1. **Milestones must be measurable** — no vague goals like "get up to speed"; every milestone has observable criteria
2. **Buddy assignment mandatory** — every onboarding plan includes a peer mentor with defined responsibilities
3. **Checklist per timeframe** — separate checklists for pre-arrival, Day 1, Week 1, Month 1
4. **AC-gated milestones** — the AC approves all milestone definitions before delivery
5. **Tool mapping required** — every tool gets explicit setup instructions, not just a name

## Rationalization Resistance

### Core rules

1. Include a 30/60/90 plan, because onboarding without milestones leaves the new hire to "figure it out".
2. Map every tool with setup instructions, because the new hire may not know the team's tools or how access works.

### Rationalization Table

| Excuse the Model Generates | Reality |
|---|---|
| "Experienced hires don't need detailed onboarding" | Even senior hires need context on processes, tools, and culture. |
| "Tool access can be handled ad-hoc" | Missing tool access on Day 1 destroys first impressions. Map everything. |
| "Buddy programs are optional" | Buddies reduce ramp time by 50%. Always assign one. |

### Red Flags

- "If you find yourself writing milestones without measurable criteria, stop." -> Add observable "done" criteria.
- "If you find yourself listing tool names without setup steps, stop." -> Every tool needs instructions.

## Integration

| Direction | Skills |
|-----------|--------|
| **Called By** | `run`, `hr-hire` |
| **Calls** | `pr-document` (for SOP creation if gaps found) |
| **Consumes** | `hr-hire` role definition, `pr-document` SOPs, `.acit/company-brain/*` |
| **Produces** | 30/60/90 plan, checklists, knowledge map |

## Error Recovery

| Situation | Detection | Response | Escalation |
|-----------|-----------|----------|------------|
| No hr-hire output available | Role definition not found | Ask AC for role title, level, and team | Proceed with minimal context, flag gaps |
| No existing SOPs found | pr-document outputs empty | Note SOP gaps in deliverable; suggest pr-document run | Flag to AC as process debt |
| AC rejects milestones 3+ times | Revision round limit reached | Finalize with best version | Note unresolved disagreements |

## Session Artifacts

| Artifact | Location | Created By | Consumed By |
|----------|----------|------------|-------------|
| Role context summary | Phase 1 output | Load Context | All subsequent phases |
| 30/60/90 day plan | Phase 2 output | Onboarding Plan | Review, manager, new hire |
| Timeframe checklists | Phase 3 output | Checklist Generation | Review, HR, manager |
| Knowledge map | Phase 4 output | Knowledge Mapping | Review, new hire, buddy |
| Complete onboarding package | Phase 5 output | Review | AC, HR team, manager |

## References

- **Company Brain** — `.acit/company-brain/*` for company culture, values, and norms
