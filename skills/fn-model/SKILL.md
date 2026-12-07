---
name: fn-model
description: >
  Use when the user needs a financial model, wants to understand unit economics,
  or needs revenue projections and runway analysis. Also use when the user says
  "will this make money", "build a financial model", or "what's our runway".
  Triggers on /acit:fn-model <business-type>.
argument-hint: "<business-type>"
license: MIT
compatibility: Claude Code, Codex CLI, Antigravity CLI. Optional tools are used when installed.
metadata:
  acit-domain: fn
  acit-tier: frontier
  acit-side-effects: none
effort: high
---

# fn-model — Startup Financial Modeling


## Overview

Build a complete financial model for a specified business type, from unit economics through fundraising readiness. The workflow is interactive: the AC approves assumptions and acceptance criteria before any calculations begin.

---

## Quick Start

```
/acit:fn-model <business-type>
```

Examples: `/acit:fn-model b2b-saas`, `/acit:fn-model marketplace`, `/acit:fn-model d2c-ecommerce`, `/acit:fn-model api-service`, `/acit:fn-model fintech-lending`

## Constraints

- **No code generation** — this skill produces financial analysis, not software
- **AC approval required** — Phases 1 and 2 are interactive gates; Phases 3-7 present results for review
- **Evidence-based** — all projections trace back to stated assumptions; no magic numbers
- **Max 3 attempts** per phase revision before escalating to the AC for direction
- **Business-type aware** — frameworks adapt to the specific business model (SaaS metrics differ from marketplace metrics); see [business-type templates](references/business-type-templates.md)
- **Scenario discipline** — projections always include base, bull, and bear cases; never a single-point forecast
- **Sensitivity required** — every model includes sensitivity analysis identifying the 3-5 highest-impact variables
- **Investor-readiness scored** — Phase 6 always produces a scored readiness assessment
## When NOT to Use

- **Tracking actuals vs projections** → use `/acit:fn-track`
- **KPI definition** → use `/acit:bp-metrics`
- **Market validation** → use `/acit:bp-validate`
- **Pivot analysis** → use `/acit:bp-pivot`

## Workflow

| Phase | Name | Mode | Description |
|-------|------|------|-------------|
| 1 | **Gather Assumptions** | Interactive | Identify business-type-specific assumptions: pricing, channels, cost drivers, growth levers |
| 2 | **Propose Criteria** | Interactive | Present acceptance criteria for the model; AC approves or adjusts |
| 3 | **Unit Economics** | Autonomous | Build CAC, LTV, margins, burn rate, runway — the foundation layer |
| 4 | **Revenue Projections** | Autonomous | Bottom-up and top-down revenue models across 3 scenarios (base, bull, bear) |
| 5 | **Cash Flow** | Autonomous | Monthly cash flow projections, break-even analysis, sensitivity tables |
| 6 | **Fundraising Assessment** | Autonomous | Valuation benchmarks, cap table implications, round sizing, instrument recommendations |
| 7 | **Deliverable** | Autonomous | Compile final model document with executive summary, all phases, and next steps |

---

## Phase 1: Gather Assumptions

Parse `<business-type>` and select the matching template from [business-type templates](references/business-type-templates.md). Generate a structured assumption set:

<financial_layer type="assumptions">

- **Revenue drivers** — pricing model, ACV/ARPU, conversion rates, expansion revenue
- **Cost structure** — fixed vs. variable, COGS, headcount plan, marketing spend
- **Growth model** — acquisition channels, organic vs. paid, virality coefficient
- **Market context** — TAM/SAM/SOM, competitive positioning, seasonality
- **Timeline** — projection horizon (default 36 months), key milestones

### Business-Type Adaptation

Select the template that matches the `<business-type>` argument:

| Business Type | Key Assumptions to Gather | Template Reference |
|---------------|---------------------------|-------------------|
| SaaS | MRR/ARR, churn, expansion revenue, NRR | [SaaS template](references/business-type-templates.md#saas) |
| Marketplace | GMV, take rate, supply/demand balance, liquidity | [Marketplace template](references/business-type-templates.md#marketplace) |
| API-as-a-Service | Usage tiers, metering units, overage pricing | [API template](references/business-type-templates.md#api-as-a-service) |
| D2C E-commerce | AOV, repeat rate, shipping costs, return rate | Adapt from general template |
| Fintech | Loan volume, interest spread, default rate | Adapt from general template |

</financial_layer>

**UX rules:**
- One question at a time with 2-5 numbered options plus "Other (please specify)"
- One option marked `[default — brief reason]`
- Accept numbered responses or free text
- Show progress summary every 2-3 questions
- Support "back", "change Q2", "restart"
- Adapt follow-ups based on previous answers

Present assumptions to the AC as a numbered list. The AC confirms, adjusts, or adds assumptions before proceeding.

## Phase 2: Propose Criteria

Based on confirmed assumptions, propose acceptance criteria for the financial model:

- What metrics must be calculated (e.g., "LTV:CAC ratio with 3 cohort vintages")
- What time horizons to cover (e.g., "18-month and 36-month projections")
- What scenarios to model (e.g., "base, bull, bear")
- What outputs to deliver (e.g., "monthly P&L, cash flow waterfall, fundraising summary")
- What sensitivity analyses to include (e.g., "tornado diagram on runway, Monte Carlo on revenue")

**Gate:** AC must approve criteria before Phase 3 begins. Max 3 revision rounds; escalate if unresolved.

## Phase 3: Unit Economics

<financial_layer type="unit_economics">

For detailed frameworks and formulas, read [references/unit-economics.md](references/unit-economics.md).

Build the unit economics layer:

1. **Customer Acquisition Cost (CAC)** — blended and per-channel
2. **Lifetime Value (LTV)** — with churn and expansion assumptions
3. **LTV:CAC Ratio** — benchmark against business-type norms
4. **Payback Period** — months to recover CAC
5. **Gross Margin** — per-unit and blended, with COGS breakdown
6. **Burn Rate & Runway** — monthly cash consumption vs. available capital

Present results to the AC with a summary table before proceeding.

</financial_layer>

## Phase 4: Revenue Projections

<financial_layer type="revenue">

For modeling approaches and scenario design, read [references/financial-projections.md](references/financial-projections.md).

Build revenue models:

1. **Bottom-up model** — from unit economics: customers x ACV x growth rate
2. **Top-down model** — from market size: TAM x capture rate
3. **3-scenario framework** — base, bull, bear with explicit variable toggles
4. **Cohort analysis** — retention curves, expansion, contraction
5. **Reconciliation** — verify bottom-up and top-down converge within 2x

Output a month-by-month revenue table for each scenario.

</financial_layer>

## Phase 5: Cash Flow

<financial_layer type="cash_flow">

Build cash flow projections using the financial projections reference:

1. **Monthly cash flow statement** — operating, investing, financing activities
2. **Break-even analysis** — unit-level and company-level break-even points
3. **Sensitivity analysis** — see [references/sensitivity-analysis.md](references/sensitivity-analysis.md) for tornado diagrams, Monte Carlo patterns, and scenario tables
4. **Runway calculation** — months remaining under each scenario

</financial_layer>

## Phase 6: Fundraising Assessment

<financial_layer type="fundraising">

For cap table, valuation, instrument details, and waterfall calculations, read [references/fundraising.md](references/fundraising.md).

Produce a fundraising readiness report:

1. **Valuation range** — based on revenue multiples, comparable rounds, stage benchmarks
2. **Round sizing** — capital needed to reach next milestone with buffer
3. **Instrument recommendation** — SAFE, convertible note, or priced round with rationale
4. **Cap table impact** — dilution modeling and waterfall analysis for proposed round
5. **Investor-readiness scorecard** — see scoring methodology in [references/fundraising.md](references/fundraising.md#investor-readiness-scoring)

</financial_layer>

## Phase 7: Deliverable

Compile a single model document containing:

1. Executive summary (1 page)
2. Assumptions log with sources and AC approval status
3. Unit economics dashboard (Phase 3 outputs)
4. Revenue projections across 3 scenarios (Phase 4 outputs)
5. Cash flow forecast and break-even timeline (Phase 5 outputs)
6. Fundraising assessment and readiness scorecard (Phase 6 outputs)
7. Sensitivity analysis highlighting highest-impact variables
8. Next steps and recommendations

---

## Output Format

All outputs use markdown tables and clearly labeled sections. Each phase produces a summary block that the AC can review before the next phase begins.

**Currency:** `$X,XXX` format with commas, no decimals unless sub-dollar amounts.
**Percentages:** One decimal place (e.g., `12.3%`).
**Ratios:** `X:1` format (e.g., `3.2:1`).
**Months:** Whole numbers unless fractional precision matters (e.g., runway).
## Rationalization Resistance

### Core rules

1. State the assumptions behind every projection, because readers can't judge a projection without knowing its inputs.
2. Get the AC's approval of assumptions before calculating, because a model built on unapproved assumptions has to be redone.

### Rationalization Table

| Excuse the Model Generates | Reality |
|---|---|
| "Industry standard assumptions work" | Gather specific assumptions from the AC. |
| "Revenue projections are straightforward" | Every projection depends on assumptions. State them. |

### Red Flags

- "If you find yourself calculating without AC-approved assumptions, stop." → Assumptions first.
- "If you find yourself presenting a single scenario, stop." → Always include base/optimistic/pessimistic.


## Integration

| Direction | Skills |
|-----------|--------|
| **Called By** | `run` (Step 1.4) |
| **Calls** | — |
| **Consumes** | `.acit/outcomes/<slug>/outcome.md`, market data from `bp-validate` |
| **Produces** | Financial model, unit economics, projections, runway analysis |

## Error Recovery

| Situation | Detection | Response | Escalation |
|-----------|-----------|----------|------------|
| Unknown business type | `<business-type>` not in template catalog | Use general template, ask AC to confirm key metrics | Ask AC to specify closest known type |
| Missing assumptions | AC skips questions or says "I don't know" | Use industry benchmarks with `[assumed]` label | After 3+ missing answers, list what cannot be modeled |
| Bottom-up / top-down diverge > 3x | Reconciliation check fails | Flag divergence, show both, ask AC which to anchor on | If AC cannot resolve, model both separately |
| Negative unit economics | LTV:CAC < 1:1 or negative gross margin | Complete the model but flag prominently in executive summary | Recommend AC reconsider pricing or cost structure |
| Insufficient data for sensitivity | Fewer than 3 variable ranges defined | Run sensitivity on available variables, note gaps | Ask AC to provide ranges for remaining variables |
| Phase revision exceeds 3 rounds | Revision counter hits 3 | Present best-effort version and ask AC for final direction | Move forward with AC's last approved version |
## Edge Cases

- **Pre-revenue company:** Skip bottom-up model in Phase 4; use top-down only. In Phase 3, estimate unit economics from planned pricing. Label all metrics as `[projected]`.
- **Hardware + software hybrid:** Model hardware and software unit economics separately. Combine in cash flow. Flag different margin profiles.
- **Multi-sided marketplace:** Model supply-side and demand-side acquisition costs separately. Calculate liquidity metrics (match rate, fill rate) alongside standard unit economics.
- **Usage-based pricing with no floor:** Warn that revenue variance will be high. Add a usage volatility sensitivity variable. Recommend modeling a minimum commit scenario.
- **Conflicting assumptions from AC:** When the AC provides assumptions that contradict each other (e.g., low price + premium positioning), flag the conflict explicitly and ask for resolution before proceeding.
- **Partial completion / interrupted session:** Each phase writes its output before starting the next. If interrupted, resume from the last completed phase using saved artifacts.
## Session Artifacts

| Phase | Artifact Created | Location | Downstream Consumer |
|-------|-----------------|----------|---------------------|
| 1 | `assumptions.md` | `.fn/model/assumptions.md` | Phases 2-7 |
| 2 | `acceptance-criteria.md` | `.fn/model/acceptance-criteria.md` | Phases 3-7 (validation) |
| 3 | `unit-economics.md` | `.fn/model/unit-economics.md` | Phases 4-6, `fn-track` |
| 4 | `revenue-projections.md` | `.fn/model/revenue-projections.md` | Phases 5-6, `fn-track` |
| 5 | `cash-flow.md` | `.fn/model/cash-flow.md` | Phase 6, `fn-track` |
| 6 | `fundraising-assessment.md` | `.fn/model/fundraising-assessment.md` | Phase 7 |
| 7 | `financial-model.md` | `.fn/model/financial-model.md` | `fn-track`, investor presentations |

All artifacts are markdown files stored in `.fn/model/`. The `fn-track` skill reads these files to compare projections against actuals.

---

## References

- **[Unit Economics](references/unit-economics.md)** — CAC, LTV, payback period, margins, burn rate, runway formulas and benchmarks
- **[Financial Projections](references/financial-projections.md)** — Revenue modeling approaches, scenario framework, cash flow projections, break-even analysis
- **[Fundraising](references/fundraising.md)** — Cap table basics, valuation methods, SAFE/convertible notes, term sheet key terms, investor-readiness scoring, waterfall calculations
- **[Business-Type Templates](references/business-type-templates.md)** — SaaS, marketplace, API-as-a-service assumption templates and key metrics
- **[Sensitivity Analysis](references/sensitivity-analysis.md)** — Tornado diagrams, Monte Carlo basics, scenario tables
