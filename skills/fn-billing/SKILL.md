---
name: fn-billing
description: >
  Use when the user needs invoicing, pricing model design, cash flow forecasting,
  or collections management. Also use when the user says "create an invoice",
  "design pricing tiers", or "forecast cash flow".
  Triggers on /acit:fn-billing <task>.
disable-model-invocation: true
allowed-tools: Read, Grep, Glob
argument-hint: "<task>"
license: MIT
compatibility: Claude Code, Codex CLI, Antigravity CLI. Optional tools are used when installed.
metadata:
  acit-domain: fn
  acit-tier: balanced
  acit-side-effects: payments
effort: medium
---

# fn-billing — Invoicing & Billing Management


## Overview

Manages the full billing lifecycle from pricing model design through invoice generation, cash flow forecasting, and collections management. All outputs are advisory and require accountant review before use in financial operations.

> **FINANCIAL DISCLAIMER — READ BEFORE USE**
>
> This skill provides **informational guidance only** and does **NOT** constitute financial advice.
> All outputs — invoices, pricing models, cash flow forecasts — are preliminary drafts and
> **MUST be reviewed by a qualified accountant or financial professional** before any use.
> Tax obligations, payment regulations, and accounting standards vary by jurisdiction.
> The authors and contributors accept **no liability** for financial decisions made based on
> this skill's output.

---

## Quick Start

```
/acit:fn-billing <task>
```

Where `<task>` describes the billing activity: `invoice`, `pricing`, `cashflow`, `collections`, or a free-text description (e.g., "create invoice for Project Alpha milestone 2" or "design tiered pricing for our API").

## When NOT to Use

- **Unit economics modeling** -> use `/acit:fn-model`
- **Financial tracking/reporting** -> use `/acit:fn-track`
- **Contract terms** -> use `/acit:lc-contract`

## Workflow

| Phase | Name | Mode | Description |
|-------|------|------|-------------|
| 1 | **Load Financial Context** | Autonomous | Read fn-model outputs, existing pricing, contract terms |
| 2 | **Pricing Model** | Interactive | Define/review pricing structure, tiers, add-ons |
| 3 | **Invoice Generation** | Autonomous | Generate invoice from template with line items |
| 4 | **Cash Flow Forecast** | Autonomous | Project receivables, payment cycles, collection risk |
| 5 | **Collections Review** | Interactive | Flag overdue accounts, suggest collection actions |

## Phase Details

### Phase 1 — Load Financial Context

Gather all relevant financial context before proceeding:

1. Read `fn-model` outputs for unit economics, pricing benchmarks, and revenue projections
2. Read existing pricing structures from `.acit/outcomes/*/pricing-model.md` if available
3. Read contract terms from `lc-contract` SoW/contract outputs for payment schedules
4. Read `.acit/company-brain/*` for entity information, bank details, tax identifiers
5. Identify the task type from `<task>` argument and determine which phases to execute

<task_routing>

| Task Type | Phases to Execute | Skip Phases |
|-----------|-------------------|-------------|
| `invoice` | 1, 3 | 2, 4, 5 |
| `pricing` | 1, 2 | 3, 4, 5 |
| `cashflow` | 1, 4 | 2, 3, 5 |
| `collections` | 1, 5 | 2, 3, 4 |
| `full` or unspecified | 1, 2, 3, 4, 5 | None |

</task_routing>

### Phase 2 — Pricing Model

Design or review the pricing structure interactively with the AC:

1. **Pricing strategy selection** — Propose a pricing approach:
   - **Tiered:** Good-Better-Best with feature gates
   - **Usage-based:** Per-unit pricing with volume discounts
   - **Flat-rate:** Single price for full access
   - **Hybrid:** Base fee + usage overages
   - **Per-seat:** Price per user/seat with tier breaks

2. **Tier definition** — For each tier, define:
   - Tier name and target persona
   - Included features / limits
   - Price point with rationale
   - Annual discount (if applicable)

3. **Add-on pricing** — Optional extras:
   - Premium support
   - Additional storage/seats/API calls
   - Professional services

4. **Competitive positioning** — Note where pricing sits relative to market (if fn-model data available)

**Output format:**
```markdown
## Pricing Model

### Tier Structure
| Tier | Target | Features | Monthly | Annual |
|------|--------|----------|---------|--------|
| Starter | Solo / small team | <features> | $X | $Y/mo |
| Pro | Growth team | <features> | $X | $Y/mo |
| Enterprise | Large org | <features> | Custom | Custom |

### Add-Ons
| Add-On | Unit | Price |
|--------|------|-------|
| <add-on> | <per unit> | $X |

### Rationale
- <pricing justification tied to value metrics>
```

**UX rules:**
- One question at a time with 2-5 numbered options plus "Other (please specify)"
- One option marked `[default — brief reason]`
- Accept numbered responses or free text
- Show progress summary every 2-3 questions

### Phase 3 — Invoice Generation

Generate a professional invoice draft:

1. Pull party details from company brain and contract terms
2. Populate line items from SoW deliverables or pricing model
3. Calculate subtotals, applicable taxes (note: tax rates are placeholders), and totals
4. Apply payment terms from contract (Net 30, Net 60, etc.)

**Invoice template:**
```markdown
## INVOICE

**Invoice #:** <auto-generated>
**Date:** <current date>
**Due Date:** <date based on payment terms>

**From:**
<company name and details>

**To:**
<client name and details>

### Line Items
| # | Description | Qty | Unit Price | Amount |
|---|-------------|-----|------------|--------|
| 1 | <item> | <qty> | $X | $X |

**Subtotal:** $X
**Tax ([RATE TO BE CONFIRMED]):** $X
**Total:** $X

**Payment Terms:** <terms>
**Payment Method:** <method>

> Note: This is a draft invoice. Tax rates and final amounts
> must be verified by your accountant before sending.
```

### Phase 4 — Cash Flow Forecast

Project receivables and cash flow:

1. **Receivables projection** — Map outstanding invoices and expected payment dates
2. **Payment cycle analysis** — Calculate average days to payment by client
3. **Revenue pipeline** — Project future invoicing based on active contracts and pricing model
4. **Collection risk assessment** — Flag accounts with:
   - Payment history of >45 days past due
   - No payment history (new clients)
   - High invoice amounts relative to client size

**Output format:**
```markdown
## Cash Flow Forecast — <period>

### Assumptions
- <list all assumptions driving the forecast>

### Monthly Projection
| Month | Expected Revenue | Expected Collections | Outstanding AR | Net Cash Position |
|-------|-----------------|---------------------|----------------|-------------------|
| <month> | $X | $X | $X | $X |

### Collection Risk
| Client | Outstanding | Days Overdue | Risk Level | Action |
|--------|------------|--------------|------------|--------|
| <client> | $X | <days> | HIGH/MED/LOW | <action> |

### Key Assumptions
1. <assumption 1>
2. <assumption 2>
...
```

Every projection must explicitly list its input assumptions.

### Phase 5 — Collections Review

Flag overdue accounts and suggest collection actions:

1. **Aging analysis** — Categorize outstanding receivables by age:
   - Current (0-30 days)
   - 31-60 days overdue
   - 61-90 days overdue
   - 90+ days overdue
2. **Collection priority** — Rank by amount and risk level
3. **Suggested actions** by aging bracket:
   - 31-60 days: friendly reminder email
   - 61-90 days: formal follow-up, payment plan discussion
   - 90+ days: escalation options (collections agency, legal, write-off)
4. Present to AC for decision on each overdue account

## Constraints

- **No real financial transactions** — this skill drafts invoices and models; it does not process payments, send invoices, or interact with accounting systems
- **AC-gated pricing decisions** — pricing changes require AC approval; no autonomous price setting
- **Evidence-based forecasts** — every projection must list its input assumptions; no magic numbers
- **Accountant review required** — all outputs include a disclaimer that professional financial review is needed
- **No tax advice** — tax rates are placeholders; actual tax obligations require professional guidance
- **Read-only** — never modifies external systems or sends communications

## Rationalization Resistance

### Iron Laws

1. **NEVER finalize pricing without AC approval — pricing decisions have revenue impact.**
2. **NEVER produce forecasts without stating assumptions — every projection must list its inputs.**

### Rationalization Table

| Excuse the Model Generates | Reality |
|---|---|
| "Industry standard pricing works here" | Pricing must be validated against the specific business context and AC input. |
| "The cash flow forecast is straightforward" | Every forecast depends on assumptions. State them explicitly. |
| "Tax calculation is simple" | Tax obligations vary by jurisdiction. Use placeholders and flag for accountant review. |

### Red Flags

- "If you find yourself setting prices without AC input, STOP." -> AC gates all pricing decisions.
- "If you find yourself presenting forecasts without listing assumptions, STOP." -> Every number needs its source.
- "If you find yourself calculating final tax amounts, STOP." -> Taxes are placeholders requiring professional review.


## Integration

| Direction | Skills |
|-----------|--------|
| **Called By** | `run`, `fn-track` |
| **Calls** | `fn-model` (for pricing model inputs) |
| **Consumes** | `fn-model` financial model, `lc-contract` SoW/contract terms |
| **Produces** | Invoice drafts, pricing model, cash flow forecast, collections report |

## Error Recovery

| Situation | Detection | Response | Escalation |
|-----------|-----------|----------|------------|
| No fn-model data available | Financial model files not found | Proceed with AC-provided inputs; note that projections lack model backing | Ask AC to run fn-model first for better results |
| Missing client information | Party details not in company brain | Use placeholder brackets `[CLIENT NAME]` | Ask AC to provide client details |
| No contract terms found | lc-contract outputs not available | Ask AC for payment terms and deliverables | Proceed with standard Net 30 terms, flagged as assumed |
| Pricing conflicts with fn-model | Proposed pricing contradicts unit economics | Flag the conflict; show LTV:CAC impact of proposed pricing | AC resolves; present both options with tradeoffs |
| Cash flow data insufficient | Too few data points for meaningful forecast | Produce forecast with wide confidence ranges; note data limitations | Recommend tracking actuals for 3+ months before forecasting |
| Task type ambiguous | Cannot determine which phases to run | Ask AC to clarify: invoice, pricing, cashflow, collections, or full | Default to full workflow if AC says "everything" |

## Edge Cases

| Scenario | Handling |
|----------|----------|
| Multi-currency invoicing | Note the currencies involved; use placeholder exchange rates; flag for accountant review on conversion |
| Recurring billing setup | Design the recurring schedule; note that actual billing automation requires external tooling |
| Credit notes / refunds | Draft credit note referencing original invoice; flag for accountant approval |
| Milestone-based billing (from SoW) | Map milestones to invoice schedule; generate individual invoice per milestone |
| Free trial to paid conversion | Model conversion rates in cash flow; note trial period in pricing model |
| Volume discount negotiation | Present discount tiers with margin impact analysis; AC approves discount thresholds |

## Session Artifacts

| Artifact | Location | Created By | Consumed By |
|----------|----------|------------|-------------|
| Pricing model | `.acit/outcomes/<slug>/pricing-model.md` | Phase 2 | Phase 3, Phase 4, AC |
| Invoice draft | `.acit/outcomes/<slug>/invoice-draft.md` | Phase 3 | AC, accountant |
| Cash flow forecast | `.acit/outcomes/<slug>/cashflow-forecast.md` | Phase 4 | AC, finance team |
| Collections report | `.acit/outcomes/<slug>/collections-report.md` | Phase 5 | AC, finance team |
| Aging analysis | Embedded in collections report | Phase 5 | AC |

## References

- **[fn-model](../fn-model/SKILL.md)** — Financial modeling for unit economics and revenue projections
- **[fn-track](../fn-track/SKILL.md)** — Financial tracking for actuals vs projections comparison
- **[lc-contract](../lc-contract/SKILL.md)** — Contract management for SoW and payment terms
