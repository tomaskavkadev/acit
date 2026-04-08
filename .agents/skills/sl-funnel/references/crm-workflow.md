# CRM Workflow Reference

## Pipeline Stages

A CRM pipeline translates funnel stages into actionable deal management. Each pipeline stage has defined entry criteria, required actions, and exit conditions.

### Standard Pipeline Template

| Pipeline Stage | Funnel Mapping | Required Fields | Probability Weight |
|---------------|----------------|-----------------|-------------------|
| **New Lead** | Awareness | Source, contact info, initial interest | 5% |
| **Qualified** | Interest | Budget range, timeline, authority confirmed | 15% |
| **Discovery** | Interest/Decision | Needs documented, use case identified | 25% |
| **Proposal Sent** | Decision | Proposal document, pricing, scope | 50% |
| **Negotiation** | Decision/Action | Revised terms, objection log | 70% |
| **Verbal Commit** | Action | Verbal yes, pending paperwork | 85% |
| **Closed Won** | Action | Signed contract, payment received | 100% |
| **Closed Lost** | — | Loss reason, competitor (if any) | 0% |

### Stage Customization Rules

- **Match stages to your actual sales process** — do not force-fit a template
- **Minimum 4 stages, maximum 8** — fewer loses visibility; more creates overhead
- **Every stage must have a clear exit action** — what happens to move the deal forward
- **Include at least one "lost" stage** — track why deals fail for funnel optimization

## Lead Scoring

### Behavioral Scoring

Score leads based on actions that signal intent:

| Action | Score | Rationale |
|--------|-------|-----------|
| Visits pricing page | +15 | High purchase intent |
| Downloads whitepaper | +10 | Active research |
| Attends webinar | +10 | Time investment signals interest |
| Opens 3+ emails | +5 | Engaged with content |
| Requests demo | +25 | Direct buying signal |
| Visits careers page | -10 | Likely a job seeker, not a buyer |
| No activity in 30 days | -20 | Going cold |

### Demographic Scoring

Score leads based on fit with your ideal customer profile (ICP):

| Attribute | High Fit (+20) | Medium Fit (+10) | Low Fit (+0) |
|-----------|---------------|------------------|--------------|
| Company size | Target range | Adjacent range | Outside range |
| Industry | Primary vertical | Related vertical | Unrelated |
| Job title | Decision-maker | Influencer | Individual contributor |
| Geography | Target market | Expansion market | Unsupported region |
| Budget | Confirmed match | Likely match | Unknown or too low |

### PQL (Product Qualified Lead) Scoring Integration

For product-led growth funnels, supplement behavioral and demographic scoring with product usage signals:

| Product Signal | Score | CRM Action |
|---------------|-------|-----------|
| Completed onboarding/activation | +15 | Update lead stage to "Activated" |
| Used 3+ core features | +10 | Tag as "Feature Engaged" |
| Invited team members | +25 | Flag for expansion opportunity |
| Hit usage limit (80%+) | +30 | Trigger upgrade sequence |
| Attempted premium feature | +20 | Send feature-specific upgrade email |
| Daily active for 5+ days | +10 | Route to sales if score > threshold |
| Inactive 14+ days after activation | -15 | Trigger re-engagement sequence |
| Exported data or deleted account | -25 | Flag for churn risk review |

### Scoring Thresholds

| Score Range | Classification | Action |
|-------------|---------------|--------|
| 0-25 | Cold lead | Nurture sequence only |
| 26-50 | Warm lead | Marketing-qualified, continue nurturing |
| 51-75 | MQL | Route to sales for qualification |
| 76-100 | SQL | Active sales engagement |
| 100+ | Hot lead | Priority follow-up within 1 hour |

## Follow-Up Automation

### Cadence Templates

#### Inbound Lead (MQL)

| Day | Action | Channel |
|-----|--------|---------|
| 0 | Immediate acknowledgment + resource | Email (automated) |
| 1 | Personal outreach from assigned rep | Email or phone |
| 3 | Follow-up if no response | Email |
| 5 | Alternative channel attempt | LinkedIn or phone |
| 7 | Value-add content send | Email |
| 14 | Final attempt + "closing the loop" message | Email |
| 14+ | Return to nurture sequence | Automated drip |

#### Outbound Prospect (Cold)

| Day | Action | Channel |
|-----|--------|---------|
| 0 | Personalized cold outreach | Email |
| 2 | LinkedIn connection request | LinkedIn |
| 4 | Follow-up with value proposition | Email |
| 7 | Phone call attempt | Phone |
| 10 | Case study or social proof send | Email |
| 14 | Break-up email ("Not a fit?") | Email |
| 30 | Re-engage if new trigger event | Email or LinkedIn |

#### Post-Proposal Follow-Up

| Day | Action | Channel |
|-----|--------|---------|
| 0 | Send proposal + confirm receipt | Email |
| 2 | Check-in: questions or concerns | Email or phone |
| 5 | Address common objections proactively | Email |
| 7 | Decision timeline check | Phone |
| 10 | Executive sponsor outreach (if stalled) | Email |
| 14 | Revised offer or urgency trigger | Email |

#### PQL-to-Sales Handoff

| Day | Action | Channel |
|-----|--------|---------|
| 0 | PQL threshold crossed — auto-assign to rep | CRM automation |
| 0 | Rep reviews product usage data in CRM | Internal |
| 1 | Personalized outreach referencing product usage | Email |
| 2 | Contextual in-app message (if available) | In-app |
| 4 | Follow-up with relevant case study for their use case | Email |
| 7 | Call attempt — reference specific feature usage | Phone |
| 10 | Offer concierge onboarding or custom demo | Email |
| 14 | If no response, return to product-led nurture | In-app + email |

### Automation Rules

| Trigger | Action | Condition |
|---------|--------|-----------|
| New lead created | Assign to rep via round-robin | Based on territory/segment |
| Lead score crosses MQL threshold | Notify assigned rep + create task | Score >= 51 |
| PQL score crosses threshold | Route to sales with product usage summary | PQL score >= 80 |
| Deal stalled > 7 days | Send stalled-deal alert to rep | No activity in stage |
| Proposal viewed | Notify rep immediately | Real-time tracking |
| Email opened 3+ times | Bump priority + suggest call | Within 24 hours |
| Deal marked Closed Lost | Trigger loss review task + add to win-back sequence | Always |
| Deal marked Closed Won | Trigger onboarding workflow + notify CS team | Always |
| Usage hits 80% of plan limit | Notify CSM + trigger upgrade sequence | Usage-based pricing |

## Deal Tracking

### Required Deal Fields

| Field | Purpose | When Set |
|-------|---------|----------|
| Deal name | Identification | Creation |
| Deal value | Revenue forecasting | Qualification |
| Close date (expected) | Pipeline forecasting | Discovery |
| Deal stage | Pipeline management | Ongoing |
| Next action | Accountability | Every stage change |
| Decision-maker | Contact strategy | Qualification |
| Competition | Win/loss strategy | Discovery |
| Loss reason | Funnel optimization | Closed Lost |

### Forecast Categories

| Category | Definition | Typical Weighting |
|----------|-----------|-------------------|
| Pipeline | Early-stage, not yet qualified | 10% of value |
| Best case | Progressing well, some risk | 50% of value |
| Commit | High confidence, verbal or written agreement | 85% of value |
| Closed | Signed and booked | 100% of value |

### Pipeline Health Metrics

| Metric | Healthy Range | Action if Unhealthy |
|--------|--------------|---------------------|
| Pipeline coverage | 3-4x quota | If low: increase top-of-funnel activity |
| Average deal age | < 2x average sales cycle | If high: review stalled deals |
| Stage distribution | Pyramid (more early, fewer late) | If inverted: lead generation problem |
| Win rate | 20-35% (B2B SaaS) | If low: review qualification criteria |
| Average deal size | Stable or growing | If shrinking: review pricing/discounting |
| Sales cycle length | Stable or shortening | If lengthening: review process bottlenecks |

## Reporting Cadence

| Report | Frequency | Audience | Content |
|--------|-----------|----------|---------|
| Pipeline snapshot | Weekly | Sales team | Stage distribution, movement, stalled deals |
| Forecast report | Weekly | Sales leadership | Commit vs. best case vs. pipeline |
| Conversion analysis | Monthly | Sales + Marketing | Stage-to-stage rates, funnel leaks |
| Win/loss review | Monthly | Cross-functional | Patterns in wins and losses |
| Funnel health | Quarterly | Executive | End-to-end performance, CAC, LTV trends |
