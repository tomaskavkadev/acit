---
name: sl-funnel
description: >
  Use when the user needs to design a sales funnel, wants qualification criteria
  and conversion targets, or needs a CRM workflow. Also use when the user says
  "design our sales funnel", "how do we convert leads", or "set up the funnel".
  Triggers on /acit:sl-funnel <outcome>.
argument-hint: "<outcome>"
license: MIT
compatibility: Claude Code, Codex CLI, Antigravity CLI. Optional tools are used when installed.
metadata:
  acit-domain: sl
  acit-tier: balanced
  acit-side-effects: none
effort: medium
---

# sl-funnel — Sales Funnel Design


## Overview

Build a conversion-optimized sales funnel end-to-end for a specific business outcome. The skill produces funnel stages, qualification criteria, touchpoint maps, conversion targets, and a CRM workflow — all approved by the AC before finalization.

---

## Quick Start

```
/acit:sl-funnel <outcome>
```

Where `<outcome>` is the desired business result (e.g., "convert free trial users to paid plans", "close enterprise SaaS deals", "sell online course to cold traffic").


## When NOT to Use

- **Cold outreach** → use `/acit:sl-outreach`
- **Marketing strategy** → use `/acit:mk-strategy`
- **Customer onboarding** → use `/acit:cs-onboard`

## Workflow

| Phase | Name | Mode | Description |
|-------|------|------|-------------|
| 1 | **Define Funnel Stages** | Autonomous | Analyze the outcome and propose AIDA-aligned funnel stages tailored to the business model |
| 2 | **Propose Qualification Criteria** | Autonomous | Define lead scoring rules and stage-transition criteria for each funnel stage |
| 3 | **AC Approval** | Interactive | Present stages + criteria to the AC for review, refinement, and approval |
| 4 | **Design Touchpoints** | Autonomous | Map channels, content, and interactions to each funnel stage |
| 5 | **Set Conversion Targets** | Autonomous | Establish benchmark conversion rates and KPIs per stage transition |
| 6 | **Create CRM Workflow** | Autonomous | Build pipeline stages, automation rules, follow-up sequences, and deal tracking |

## Phase Details

### Phase 1 — Define Funnel Stages

Analyze the stated outcome and determine whether this is a B2B or B2C motion (or hybrid). Propose funnel stages following the AIDA framework (Awareness, Interest, Decision, Action) extended with a Retention stage. Adapt stage names and definitions to the specific business context.

For detailed stage definitions (goals, prospect mindset, key channels, exit triggers), B2B vs B2C variations, and hybrid model guidance, read [references/sales-funnel.md](references/sales-funnel.md).

### Phase 2 — Propose Qualification Criteria

For each stage, define:
- **Entry criteria** — what qualifies a lead to enter this stage
- **Exit criteria** — what triggers advancement to the next stage
- **Disqualification signals** — what indicates a lead should be removed or recycled
- **Lead score thresholds** — numeric scoring tied to behaviors and attributes

#### PQL (Product Qualified Lead) Scoring

For product-led funnels, apply PQL scoring methodology in addition to traditional MQL/SQL scoring. For detailed PQL frameworks, read [references/sales-funnel.md](references/sales-funnel.md).

| Signal Category | Indicators | Weight |
|-----------------|------------|--------|
| **Feature usage** | Activated core features, used advanced features, created integrations | High |
| **Engagement depth** | Session frequency, time in product, features explored | Medium |
| **Collaboration signals** | Invited team members, shared content, multi-seat usage | High |
| **Threshold breaches** | Hit usage limits, exceeded free tier, attempted premium features | Very High |
| **Behavioral patterns** | Regular daily usage for 3+ days, returning after dormancy | Medium |

For lead scoring models and criteria frameworks, read [references/crm-workflow.md](references/crm-workflow.md).

### Phase 3 — AC Approval

Present the complete funnel structure (stages + criteria) to the AC as a formatted table. The AC may:
- Approve as-is
- Request modifications to stages or criteria
- Add or remove stages
- Adjust scoring thresholds

Do not proceed to Phase 4 until the AC explicitly approves. Maximum 3 revision rounds before escalating.

### Phase 4 — Design Touchpoints

For each funnel stage, map:
- **Channels** — where prospects are reached (email, ads, social, webinars, sales calls, etc.)
- **Content** — what content serves each stage (blog posts, case studies, demos, proposals)
- **Interactions** — specific actions the business takes (outreach cadence, retargeting, nurture sequences)
- **Timing** — expected duration a lead spends in each stage

#### Self-Serve vs Sales-Assisted Decision Framework

| Factor | Self-Serve | Sales-Assisted | Hybrid |
|--------|-----------|----------------|--------|
| **Deal size** | < $5K ACV | > $25K ACV | $5K-$25K ACV |
| **Product complexity** | Low — intuitive onboarding | High — requires customization | Medium — guided setup |
| **Customer segment** | SMB, individual users | Enterprise, mid-market | Mixed segments |
| **Sales cycle** | Minutes to days | Weeks to months | Days to weeks |
| **Touchpoints** | Automated (email, in-app) | Human (calls, demos, proposals) | Automated + human at key moments |
| **Funnel design** | Product-led with PQL triggers | Relationship-led with MQL/SQL stages | Product entry → sales handoff at threshold |

For touchpoint design patterns and channel strategies, read [references/sales-funnel.md](references/sales-funnel.md).

### Phase 5 — Set Conversion Targets

Establish measurable targets for each stage transition:
- **Stage-to-stage conversion rates** — benchmark percentages based on industry and funnel type
- **Time-in-stage limits** — maximum days before a lead is flagged as stalled
- **Revenue metrics** — average deal value, customer acquisition cost, lifetime value targets
- **Leading indicators** — early signals that predict conversion or drop-off

For conversion benchmarks (stage-to-stage rates by industry), trial-to-paid conversion patterns, and expansion revenue patterns (upsell, cross-sell, usage-based), read [references/sales-funnel.md](references/sales-funnel.md).

For pricing model considerations that affect conversion targets, read [references/pricing-strategy.md](references/pricing-strategy.md).

### Phase 6 — Create CRM Workflow

Translate the approved funnel into an actionable CRM pipeline:
- **Pipeline stages** mapped 1:1 to funnel stages
- **Automation rules** for stage transitions, notifications, and task creation
- **Follow-up sequences** with cadence, templates, and escalation paths
- **Deal tracking** with required fields, probability weights, and forecast rules
- **Reporting dashboards** with the KPIs defined in Phase 5

For CRM pipeline design, automation patterns, and deal tracking, read [references/crm-workflow.md](references/crm-workflow.md).

## Output Format

Present the final funnel design as a structured document containing:

1. **Funnel Overview** — outcome, model type (B2B/B2C), stage summary
2. **Stage Details** — table with stage name, entry/exit criteria, lead score range
3. **Touchpoint Map** — matrix of stages x channels x content x timing
4. **Conversion Targets** — table with stage transitions, target rates, time limits
5. **CRM Workflow** — pipeline definition, automation rules, follow-up sequences
6. **Measurement Plan** — KPIs, reporting cadence, review triggers
## Constraints

- **AC approval required** — Phase 3 must be completed before designing touchpoints or setting targets
- **Evidence-based targets** — conversion rates must reference industry benchmarks or historical data, not arbitrary numbers
- **Maximum 3 revision rounds** — if the AC requests more than 3 rounds of changes in Phase 3, escalate
- **Funnel stages capped at 7** — more than 7 stages indicates over-engineering; consolidate
- **No tool implementation** — this skill designs the funnel; it does not configure actual CRM software
- **Length follows the reader** — no filler sections and no repeated summaries; the document is as long as the AC needs to act on it.
## Rationalization Resistance

### Core rules

1. **Define qualification criteria before designing the funnel**, because without them leads can't be scored or routed.
2. **Set conversion targets for the funnel stages**, because without targets funnel health can't be measured.

### Rationalization Table

| Excuse the Model Generates | Reality |
|---|---|
| "Standard SaaS funnel works" | Define specific qualification criteria. Generic funnels waste leads. |
| "Conversion targets can wait" | Without targets, you can't measure funnel health. |

### Red Flags

- Designing without qualification criteria → define them first.
- Skipping conversion targets → set them before finishing.


## Integration

| Direction | Skills |
|-----------|--------|
| **Called By** | `run` (Stage 4) |
| **Calls** | — |
| **Consumes** | ICP from `bp-validate`, marketing strategy from `mk-strategy` |
| **Produces** | Funnel design, qualification criteria, CRM workflow |

## Error Recovery

| Situation | Detection | Response | Escalation |
|-----------|-----------|----------|------------|
| AC rejects funnel stages 3+ times | Revision counter reaches 3 | Summarize points of disagreement, propose compromise | Ask AC to prioritize top 2 concerns to resolve |
| No benchmark data for niche industry | Cannot find conversion benchmarks in references | Use closest analogous industry, clearly label as proxy | Flag to AC that targets are estimates requiring validation |
| Hybrid B2B/B2C model unclear | Outcome description fits both models | Design parallel funnel sketch for each, ask AC to choose | Present tradeoffs and recommend based on deal size signals |
| Too many funnel stages proposed | Stage count exceeds 7 | Merge adjacent stages with overlapping criteria | Ask AC which stages feel distinct enough to keep separate |
| PQL scoring not applicable | No product usage data available (pre-launch or services) | Fall back to traditional MQL/SQL scoring only | Note in output that PQL can be added post-launch |
| Pricing model conflicts with funnel | Pricing strategy contradicts funnel assumptions | Flag the misalignment in Phase 5 output | Recommend pricing adjustment or funnel redesign |
## Edge Cases

| Scenario | Handling |
|----------|----------|
| **Marketplace / two-sided funnel** | Design separate funnels for supply and demand sides; identify the "chicken and egg" side to prioritize |
| **Freemium with no clear upgrade path** | Flag that funnel cannot include a conversion stage without a paid tier; recommend PQL thresholds for future monetization |
| **Enterprise-only with no self-serve** | Skip trial-to-paid patterns; focus on relationship-led funnel stages (Discovery → POC → Security Review → Procurement → Close) |
| **Pre-revenue / pre-product** | Design a waitlist-to-activation funnel instead of a sales funnel; focus on engagement scoring rather than revenue metrics |
| **Multiple products or business units** | Propose a shared top-of-funnel (awareness) with diverging funnels at the interest stage; one SKILL invocation per product line |
| **Channel partner / reseller model** | Add partner-specific stages (Partner Qualified Lead, co-selling handoff); adjust conversion benchmarks for indirect sales |
## Session Artifacts

| Artifact | Location | Created By | Consumed By |
|----------|----------|------------|-------------|
| Funnel stage definitions | Phase 1 output | Phase 1 | Phases 2-6 |
| Qualification criteria & lead scores | Phase 2 output | Phase 2 | Phases 3-6 |
| AC approval record | Phase 3 output | Phase 3 (interactive) | Gate for Phases 4-6 |
| Touchpoint map | Phase 4 output | Phase 4 | Phase 6 |
| Conversion targets & benchmarks | Phase 5 output | Phase 5 | Phase 6 |
| CRM workflow specification | Phase 6 output | Phase 6 | Final deliverable |
| Complete funnel design document | Final output | Phase 6 assembly | AC review and implementation |

## References

- **[Sales Funnel](references/sales-funnel.md)** — AIDA stages, touchpoint design, conversion metrics, B2B vs B2C patterns, PQL scoring
- **[Pricing Strategy](references/pricing-strategy.md)** — Pricing models, decision criteria, pricing psychology, trial-to-paid patterns
- **[CRM Workflow](references/crm-workflow.md)** — Pipeline stages, lead scoring, follow-up automation, deal tracking
