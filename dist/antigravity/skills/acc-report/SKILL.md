---
name: acc-report
description: >
  Use when the user needs client SLA reporting, relationship health scoring,
  QBR preparation, or account performance analysis. Also use when the user says
  "prepare the QBR", "how's the client relationship", or "check SLA compliance".
  Triggers on /acit:acc-report <client-or-period>.
argument-hint: "<client-or-period>"
license: MIT
compatibility: Claude Code, Codex CLI, Antigravity CLI. Optional tools are used when installed.
metadata:
  acit-domain: acc
  acit-tier: balanced
  acit-side-effects: none
effort: medium
---

# acc-report — Account Management & Client Reporting

## Overview

Produces data-driven client reports covering SLA compliance, relationship health scoring, and QBR preparation. Every metric is evidence-based and every client-facing deliverable is AC-approved before delivery, ensuring accurate representation of account health.

```
/acit:acc-report <client-or-period>
```

## When NOT to Use

- **Financial tracking** -> use `/acit:fn-track`
- **Customer feedback analysis** -> use `/acit:cs-feedback`
- **Sales funnel** -> use `/acit:sl-funnel`
- **Project status** -> use `/acit:status`

## Workflow

| Phase | Name | Mode | Description |
|-------|------|------|-------------|
| 1 | **Load Client Data** | Autonomous | Read SLA metrics, project status, support tickets |
| 2 | **SLA Reporting** | Autonomous | Compare actuals vs SLA targets, flag breaches |
| 3 | **Health Scoring** | Autonomous | Relationship health score based on engagement, NPS, ticket trends |
| 4 | **QBR Preparation** | Interactive | Generate QBR deck outline with data-backed insights |
| 5 | **Report** | Interactive | AC reviews client report |

## Phase Details

### Phase 1 — Load Client Data

<reporting_phase>

Gather client data from available sources:
- **SLA metrics**: uptime, response times, resolution times, delivery milestones
- **Project status**: active projects, completion percentages, blockers
- **Support tickets**: volume, severity distribution, resolution trends
- **Financial data**: invoice history, payment status, revenue trend
- **Communication logs**: meeting frequency, escalation history, stakeholder engagement

If data sources are incomplete, flag missing data and note confidence level in subsequent analysis.

</reporting_phase>

### Phase 2 — SLA Reporting

<reporting_phase>

Compare actual performance against contractual SLA targets:
- **Target vs actual**: for each SLA metric, show target, actual, and variance
- **Breach identification**: flag any metric below SLA threshold with severity
- **Trend analysis**: month-over-month trajectory for each metric
- **Root cause notes**: for any breach, include contributing factors
- **Remediation status**: for active breaches, track remediation progress

Present SLA data in a clear table format with red/yellow/green status indicators.

</reporting_phase>

### Phase 3 — Health Scoring

<reporting_phase>

Calculate a relationship health score using evidence-based signals:
- **Engagement score**: meeting attendance, response times, stakeholder participation
- **Satisfaction signals**: NPS, CSAT, support ticket sentiment trends
- **Operational health**: SLA compliance rate, project delivery on-time percentage
- **Financial health**: payment timeliness, contract renewal signals, upsell indicators
- **Risk indicators**: escalation frequency, champion turnover, declining engagement

Each signal must cite supporting data. No subjective ratings without evidence.

</reporting_phase>

### Phase 4 — QBR Preparation

<reporting_phase>

Generate a QBR deck outline with data-backed content:
- **Executive summary**: 3-sentence account health overview with key metrics
- **SLA review**: performance highlights and any breach remediation updates
- **Project updates**: delivery milestones achieved, upcoming deliverables
- **Value delivered**: quantified business impact where measurable
- **Recommendations**: data-driven suggestions for next quarter
- **Discussion topics**: open items requiring client input

Present QBR outline to AC for approval and customization before client delivery.

</reporting_phase>

### Phase 5 — Report

Present the complete client report package to the AC:
1. SLA compliance report with variance analysis
2. Relationship health score with supporting evidence
3. QBR deck outline with data-backed insights
4. Risk items and recommended actions
5. Next steps and follow-up schedule

Offer three options: **Approve**, **Edit** (specific changes), or **Regenerate** (restart a phase).

## Constraints

1. **Evidence-based scores** — no subjective health ratings; every score cites supporting data
2. **SLA measured against contracts** — compare actuals to contractual targets, not industry benchmarks
3. **QBR data-driven** — every insight in the QBR must reference specific metrics or trends
4. **AC-gated before client delivery** — no client-facing document leaves without AC approval
5. **Missing data flagged** — if data sources are incomplete, explicitly note gaps and confidence levels
6. **No fabricated metrics** — if data is unavailable, say so; never invent numbers

## Rationalization Resistance

### Core rules

1. Back every health score with supporting data, because a score without evidence can hide real account risk.
2. Get AC approval before delivering a QBR, because client-facing documents carry the relationship and need a human review.

### Rationalization Table

| Excuse the Model Generates | Reality |
|---|---|
| "The health score is obviously green" | Show the data. Obvious assessments hide risks. |
| "QBR is straightforward, skip review" | Client-facing documents always get AC approval. |
| "We can estimate the missing metrics" | Never fabricate. Flag gaps and note confidence levels. |

### Red Flags

- "If you find yourself assigning health scores without data, stop." -> Cite evidence for every rating.
- "If you find yourself preparing client documents without AC review, stop." -> Get AC approval first.

## Integration

| Direction | Skills |
|-----------|--------|
| **Called By** | `run`, `pipeline` |
| **Calls** | `cs-feedback` (for satisfaction analysis) |
| **Consumes** | `fn-track` billing/invoicing data, `cs-feedback` satisfaction data, `ops-monitor` SLA data |
| **Produces** | SLA report, health score, QBR deck outline |

## Error Recovery

| Situation | Detection | Response | Escalation |
|-----------|-----------|----------|------------|
| No SLA data available | Data sources return empty | Ask AC for manual SLA targets and known performance | Produce qualitative assessment flagged as "no quantitative data" |
| Client has no contractual SLAs | No SLA document found | Propose industry-standard SLA benchmarks for comparison | Note that targets are recommended, not contractual |
| Health score signals conflict | High NPS but frequent escalations | Present conflicting signals explicitly; do not average them away | Flag for AC interpretation with both data points |

## Session Artifacts

| Artifact | Location | Created By | Consumed By |
|----------|----------|------------|-------------|
| Client data summary | Phase 1 output | Load Client Data | All subsequent phases |
| SLA compliance report | Phase 2 output | SLA Reporting | Report, QBR |
| Health score with evidence | Phase 3 output | Health Scoring | Report, QBR |
| QBR deck outline | Phase 4 output | QBR Preparation | Report, client meeting |
| Complete client report | Phase 5 output | Report | AC, account team |

## References

- **Company Brain** — `.acit/company-brain/*` for client contracts and SLA definitions
