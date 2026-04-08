# Fundraising Reference

Cap table fundamentals, valuation methods, investment instruments, term sheet key terms, investor-readiness scoring, and waterfall calculations.

---

## Cap Table Basics

A cap table (capitalization table) tracks ownership of the company across all stakeholders.

### Components

| Row Type | What It Tracks |
|----------|---------------|
| Founders | Common shares, vesting schedules |
| Employees | Option pool (ISOs, NSOs), vesting, exercise prices |
| Investors | Preferred shares, SAFEs, convertible notes |
| Advisors | Options or warrants, typically 0.1 - 1% |

### Key Terms

- **Authorized shares** — total shares the company is allowed to issue
- **Outstanding shares** — shares actually issued and held
- **Fully diluted shares** — outstanding + all options, warrants, convertibles (as if exercised/converted)
- **Option pool** — shares reserved for future employee grants (typically 10-20% at each round)

### Dilution Modeling

When new shares are issued in a round:

```
Post-Round Ownership % = Pre-Round Shares / (Pre-Round Shares + New Shares Issued + New Option Pool)
```

Model dilution for each existing stakeholder across the proposed round.

---

## Cap Table Waterfall Calculations

A waterfall analysis shows how exit proceeds are distributed among stakeholders at different exit valuations. This is critical for understanding what founders and employees actually receive.

### Standard Waterfall Order

1. **Debt and accrued interest** — convertible notes if not converted
2. **Liquidation preferences** — preferred shareholders get their preference first
3. **Participation** — if participating preferred, investors get additional pro-rata share
4. **Remaining proceeds** — distributed pro-rata among common and converted preferred

### Waterfall Table Format

Model the waterfall at 3-5 exit valuations:

| Exit Value | Debt Payoff | Preferred Liq Pref | Participation | Common Pool | Founder Take | Investor Take | Employee Take |
|-----------|------------|--------------------|----|-------------|-------------|---------------|---------------|
| $5M | $X | $X | $X | $X | $X (Y%) | $X (Y%) | $X (Y%) |
| $10M | $X | $X | $X | $X | $X (Y%) | $X (Y%) | $X (Y%) |
| $25M | $X | $X | $X | $X | $X (Y%) | $X (Y%) | $X (Y%) |
| $50M | $X | $X | $X | $X | $X (Y%) | $X (Y%) | $X (Y%) |
| $100M | $X | $X | $X | $X | $X (Y%) | $X (Y%) | $X (Y%) |

### Key Waterfall Scenarios

- **1x non-participating preferred** (standard): Investors choose the greater of their liquidation preference OR their pro-rata share as if converted to common.
- **1x participating preferred**: Investors get their liquidation preference AND their pro-rata share of remaining proceeds. Significantly reduces founder payout at moderate exits.
- **Capped participation**: Participating preferred with a cap (e.g., 3x). Once total return exceeds the cap, investor converts to common.

### SAFE Conversion in Waterfall

SAFEs convert at the lower of:
- Valuation cap price: `Cap / Fully Diluted Pre-Money Shares`
- Discount price: `Round Price x (1 - Discount %)`

Model each SAFE separately if caps or discounts differ. Stack them in the cap table at their respective conversion prices.

---

## Pre-Money and Post-Money Valuation

**Pre-money valuation:** Company value before the investment.

**Post-money valuation:** Company value after the investment.

```
Post-Money = Pre-Money + Investment Amount
Investor Ownership % = Investment Amount / Post-Money Valuation
```

**Example:**
- Pre-money: $8M
- Investment: $2M
- Post-money: $10M
- Investor gets: 20%

### Valuation Signals

Valuation is a negotiation, not a formula. But these inputs inform the range:

- Revenue multiples (ARR x multiple)
- Comparable recent rounds at same stage
- Traction metrics vs. benchmarks
- Team and market quality (qualitative)

---

## Valuation Methods

### Revenue Multiple

```
Valuation = ARR x Multiple
```

| Stage | Typical Multiple Range | Notes |
|-------|----------------------|-------|
| Pre-seed | N/A (too early) | Use milestones, not revenue |
| Seed | 10 - 30x ARR | If revenue exists |
| Series A | 15 - 40x ARR | Growth rate matters most |
| Series B+ | 10 - 30x ARR | Efficiency metrics matter |

Multiples vary by market conditions, sector, and growth rate. High-growth (3x+ YoY) commands premium multiples.

### Comparable Transactions

Look at recent rounds for companies at a similar stage, sector, and geography:

- Same business model (SaaS, marketplace, etc.)
- Similar revenue range
- Similar growth rate
- Same geographic market

Sources: Crunchbase, PitchBook, AngelList data, press releases.

### Berkus Method (Pre-Revenue)

Assign value to five risk categories (up to $500K each for a $2.5M max):

| Factor | Value Range |
|--------|-------------|
| Sound idea | $0 - $500K |
| Prototype | $0 - $500K |
| Quality team | $0 - $500K |
| Strategic relationships | $0 - $500K |
| Product rollout / sales | $0 - $500K |

Useful for pre-seed when there are no financial metrics to anchor on.

---

## Investment Instruments

### SAFE (Simple Agreement for Future Equity)

A SAFE is not debt. It converts to equity at a future priced round.

**Key Parameters:**

| Parameter | Description |
|-----------|-------------|
| **Valuation Cap** | Maximum valuation at which the SAFE converts |
| **Discount** | Percentage discount to the next round's price (typically 10-20%) |
| **MFN (Most Favored Nation)** | If a later SAFE has better terms, this SAFE upgrades to match |
| **Pro-rata rights** | Right to invest in future rounds to maintain ownership % |

**Conversion Mechanics:**

The SAFE converts at the lower of:
- Valuation cap / fully diluted shares = price per share
- Next round price x (1 - discount %)

**When to use:** Pre-seed and seed rounds. Fast to close (no board seat, no interest, no maturity date). Standard YC SAFE is the most common.

### Convertible Note

A convertible note is debt that converts to equity.

**Key Parameters:**

| Parameter | Description |
|-----------|-------------|
| **Valuation Cap** | Maximum conversion valuation |
| **Discount** | Discount to next round price |
| **Interest Rate** | Annual rate (typically 2-8%), accrues and converts |
| **Maturity Date** | When the note comes due if no conversion event (12-24 months typical) |

**Difference from SAFE:** Convertible notes accrue interest, have a maturity date, and are legally debt. If maturity hits without conversion, the investor can demand repayment (though this is usually renegotiated).

**When to use:** When investors require debt protections or in jurisdictions where SAFEs are less common.

### Priced Round (Preferred Equity)

A priced round issues preferred shares at a specific price per share.

**When to use:** Series A and beyond. Required when there is a lead investor who wants a board seat, governance rights, and defined terms.

**Key differences from SAFEs/notes:**
- Sets a definitive valuation
- Issues actual shares immediately
- Comes with a detailed term sheet and shareholder agreement
- Typically includes board seat, information rights, protective provisions

---

## Term Sheet Key Terms

### Economic Terms

| Term | What It Means | Founder Impact |
|------|--------------|----------------|
| **Liquidation Preference** | Investors get paid first in exit. 1x non-participating is standard. | Participating preferred reduces founder payout in modest exits |
| **Anti-Dilution** | Protects investor price in a down round. Broad-based weighted average is standard. | Full ratchet is aggressive — avoid if possible |
| **Dividends** | Usually non-cumulative for venture. | Cumulative dividends reduce founder value over time |
| **Option Pool** | Size of employee equity pool (created pre-money, dilutes founders). | Larger pool = more dilution to founders in the pre-money |

### Control Terms

| Term | What It Means | Founder Impact |
|------|--------------|----------------|
| **Board Composition** | Who sits on the board. | Maintain founder majority through Series A if possible |
| **Protective Provisions** | Investor veto rights on key decisions (fundraising, M&A, etc.) | Standard, but negotiate scope carefully |
| **Drag-Along** | Majority can force all shareholders to sell. | Protects against holdouts in an acquisition |
| **Information Rights** | Investor right to financial statements. | Standard — plan for quarterly reporting |

### Founder Terms

| Term | What It Means | Watch For |
|------|--------------|-----------|
| **Vesting** | Founder shares vest over time (typically 4 years, 1-year cliff). | Accelerated vesting on change of control is worth negotiating |
| **Non-Compete** | Restriction on starting competing business post-departure. | Negotiate duration and scope down |
| **ROFR** | Company/investors get first right to buy shares being sold. | Standard, but can limit secondary sales |

---

## Round Sizing

### How Much to Raise

```
Target Raise = Monthly Burn x Months to Next Milestone + Buffer (20-30%)
```

**Milestones by stage:**

| Stage | Typical Milestone | Typical Raise |
|-------|-------------------|---------------|
| Pre-seed | MVP + first users | $250K - $1M |
| Seed | Product-market fit signals | $1M - $4M |
| Series A | Repeatable growth engine | $5M - $15M |
| Series B | Scale proven model | $15M - $50M |

### Buffer Considerations

- Fundraising takes 3-6 months (plan for longer)
- Hire plan may slip or cost more than projected
- Market conditions can change mid-round
- Always raise enough to reach a meaningful milestone, not just survive

---

## Investor-Readiness Scoring

Rate the company 0-100 across six dimensions to produce an overall readiness score. Each dimension is scored 0-100, then weighted.

### Scoring Dimensions

| Dimension | Weight | What to Evaluate | Score Guide |
|-----------|--------|-----------------|-------------|
| **Unit Economics** | 25% | LTV:CAC > 3:1, payback < 12mo, margins at benchmark | 80+ = strong, 50-79 = developing, <50 = weak |
| **Growth** | 20% | MoM or YoY growth rate, consistency, acceleration | 80+ = >15% MoM, 50-79 = 5-15% MoM, <50 = <5% MoM |
| **Market** | 15% | TAM size, timing, competitive moat | 80+ = large + defensible, 50-79 = decent, <50 = crowded/small |
| **Team** | 15% | Domain expertise, prior exits, full-time commitment | 80+ = proven team, 50-79 = solid, <50 = gaps |
| **Product** | 15% | PMF signals, retention, NPS/usage data | 80+ = clear PMF, 50-79 = early signals, <50 = pre-PMF |
| **Financials** | 10% | Model quality, runway, capital efficiency | 80+ = detailed + efficient, 50-79 = basic model, <50 = no model |

### Overall Score Interpretation

| Score | Readiness Level | Recommendation |
|-------|----------------|----------------|
| 80-100 | Ready to raise | Proceed with fundraising; focus on storytelling |
| 60-79 | Nearly ready | Address 1-2 weak dimensions before approaching investors |
| 40-59 | Needs work | Significant gaps; prioritize improving weakest areas |
| 0-39 | Not ready | Too early for fundraising; focus on product and traction |

### Presentation Format

```
## Investor-Readiness Scorecard

| Dimension | Score | Weight | Weighted |
|-----------|-------|--------|----------|
| Unit Economics | X/100 | 25% | X |
| Growth | X/100 | 20% | X |
| Market | X/100 | 15% | X |
| Team | X/100 | 15% | X |
| Product | X/100 | 15% | X |
| Financials | X/100 | 10% | X |
| **Overall** | | | **X/100** |

Readiness: [Ready / Nearly Ready / Needs Work / Not Ready]
```

---

## Investor Narrative

When presenting to investors, structure the financial model around these points:

1. **Unit economics are healthy** — LTV:CAC > 3:1, payback < 12 months
2. **Growth trajectory is compelling** — month-over-month or year-over-year trends
3. **Path to profitability exists** — break-even visible in the base scenario
4. **Capital efficiency** — how much revenue generated per dollar of funding (burn multiple)
5. **This round gets to the next milestone** — clear use of funds tied to specific outcomes
