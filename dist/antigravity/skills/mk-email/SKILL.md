---
name: mk-email
description: >
  Use when the user needs email campaign sequences — onboarding, nurture, launch,
  or winback campaigns. Also use when the user says "design an email sequence",
  "write onboarding emails", or "create a drip campaign".
  Triggers on /acit:mk-email <campaign-type>.
disable-model-invocation: true
argument-hint: "<campaign-type>"
license: MIT
compatibility: Claude Code, Codex CLI, Antigravity CLI. Optional tools are used when installed.
metadata:
  acit-domain: mk
  acit-tier: balanced
  acit-side-effects: sends-messages
effort: medium
---

# mk-email — Email Campaign Sequence Builder

## Overview

Builds complete, ready-to-send email campaign sequences. You provide the campaign type and context; this skill produces subject lines, body copy, CTAs, timing cadence, and segmentation criteria — all gated by AC approval before writing begins.

```
/acit:mk-email <campaign-type>
```

Where `<campaign-type>` is one of: `onboarding`, `nurture`, `launch`, `re-engagement`, `winback`.


## When NOT to Use

- **Single content piece** → use `/acit:mk-content`
- **Sales outreach** → use `/acit:sl-outreach`
- **Marketing strategy** → use `/acit:mk-strategy`
- **Onboarding flow design** → use `/acit:cs-onboard`

## Workflow

| Phase | Name | Mode | Description |
|-------|------|------|-------------|
| 1 | **Goal Definition** | Interactive | Clarify campaign objective, audience, and desired outcome |
| 2 | **Criteria Proposal** | Interactive | Propose measurable acceptance criteria for the campaign |
| 3 | **AC Approval Gate** | Interactive | AC reviews and approves criteria before any writing begins |
| 4 | **Sequence Design** | Autonomous | Design email count, flow logic, and segmentation strategy |
| 5 | **Email Writing** | Autonomous | Write subject lines, body copy, and CTAs for every email |
| 6 | **Timing & Delivery** | Autonomous | Define send cadence, triggers, and conditional branching |

---

## Phase 1: Goal Definition

Gather essential inputs before designing anything. Ask the user one question at a time with numbered options where applicable:

1. **Campaign type** — Confirm the argument matches a supported type. If invalid, list the five types and ask the user to pick one.

| Type | Goal | Typical Length | Key Metric |
|------|------|---------------|------------|
| `onboarding` | Activate new signups, drive first value | 5-7 emails / 14 days | Activation rate |
| `nurture` | Build trust, move leads toward conversion | 5-6 emails / 30 days | MQL-to-SQL rate |
| `launch` | Generate excitement and sales | 4-5 emails / 10 days | Launch revenue |
| `re-engagement` | Win back inactive subscribers | 4-5 emails / 21 days | Reactivation rate |
| `winback` | Recover churned customers | 4-5 emails / 30 days | Win-back conversion |

2. **Target audience** — Who receives this? Segment characteristics, lifecycle stage, prior engagement level.
3. **Primary goal** — What should the recipient do after completing the sequence? (activate, purchase, re-engage, etc.)
4. **Brand voice** — Tone, formality level, personality traits. Ask for examples or reference material if available.
5. **Key constraints** — Compliance requirements (CAN-SPAM, GDPR), frequency caps, exclusion rules, platform limitations.

Accept numbered responses or free text. Adapt follow-up questions based on previous answers.

## Phase 2: Criteria Proposal

Based on Phase 1 answers, propose concrete acceptance criteria:

```
Proposed Acceptance Criteria:
1. Sequence contains [N] emails covering [stages]
2. Each email includes: subject line (+ A/B variant), preview text, body, CTA, send trigger
3. Timing cadence follows [pattern] with [rationale]
4. Segmentation criteria defined for sequence entry and exit
5. Subject lines follow proven formula patterns from reference
6. [Campaign-specific criterion based on the type]
```

Present to AC and wait for approval.

## Phase 3: AC Approval Gate

Do not proceed past this point without explicit AC approval. If AC requests changes:
- Revise criteria and re-present
- Maximum 3 revision rounds before escalating — ask AC how to proceed

## Phase 4: Sequence Design

For campaign-type-specific patterns, templates, and subject line formulas, read [references/email-sequences.md](references/email-sequences.md).

Design the full sequence structure. For each email, define:

- **Position** in sequence (Email 1, 2, 3...)
- **Name** (e.g., "Welcome", "Quick Win", "Last Chance")
- **Purpose** (welcome, educate, convert, re-activate...)
- **Send trigger** (time-based delay, behavioral event, or conditional)
- **Subject line formula** to use (from reference)
- **Exit conditions** (when a recipient should leave the sequence)

Include conditional branches where behavior-based splits apply (e.g., "setup complete" vs. "setup not done").

Apply segmentation strategies and automation triggers from the reference (behavioral, demographic, lifecycle, engagement-based, purchase history segmentation; event-based, time-based, behavior-based, and threshold-based triggers).

## Phase 5: Email Writing

Write every email in the sequence. Each email must include:

| Component | Requirements |
|-----------|-------------|
| **Subject line** | Primary + 1 A/B variant; follows a proven formula from reference |
| **Preview text** | Complements subject, 40-90 characters |
| **Body** | Matches brand voice from Phase 1, scannable, single focus per email |
| **CTA** | One primary CTA per email, clear action verb |
| **Personalization** | Merge tags (name, company, behavior data) where relevant |
| **Segmentation note** | Who receives this email vs. a variant |

For A/B testing methodology (elements, sample sizes, statistical significance), refer to [references/email-sequences.md](references/email-sequences.md).

## Phase 6: Timing & Delivery

Define the operational layer:

- **Send cadence** — Delay between emails (hours/days)
- **Send time optimization** — Recommended day-of-week and time windows
- **Conditional branches** — If opened/clicked, if not opened, if converted early
- **Suppression rules** — Who should be excluded mid-sequence
- **Sequence exit** — Conditions that remove a recipient (converted, unsubscribed, bounced)

---

## Output Format

Present the complete campaign as a single structured document:

```
# [Campaign Name] — [Campaign Type] Sequence

## Campaign Overview
- Goal: ...
- Audience: ...
- Entry trigger: ...
- Exit conditions: ...

## Sequence Map
[Visual flow: Email 1 -> delay -> Email 2 -> branch...]

## Emails

### Email 1: [Name]
- **Timing:** [when to send]
- **Subject:** [subject line]
- **Subject (A/B):** [variant]
- **Preview:** [preview text]
- **Segment:** [who receives this]

[Body copy]

**CTA:** [button text]

---

### Email 2: [Name]
...

## Timing Cadence
[Table of delays and triggers]

## Segmentation
[Entry criteria, exit criteria, suppression rules]

## A/B Testing Plan
[Elements to test, sample sizes, success criteria]

## Deliverability Checklist
[Authentication, warm-up, compliance items]

## Campaign Metrics
- Target benchmarks by metric
- Underperformance thresholds and response actions
- A/B testing analysis schedule

## Campaign Notes
- Key metrics to track
- A/B testing suggestions
- Follow-up actions if campaign underperforms
```
---

## Constraints

- **No sending** — This skill produces campaign copy and strategy, not API calls or platform configuration. Sending is also gated by the plugin's PreToolUse guard (`hooks/guard-side-effects.sh`), which asks the user before a send goes out.
- **AC approval required** — Phase 3 must complete before any email writing begins
- **One campaign type per invocation** — Run the skill again for a different type
- **Evidence over claims** — Timing and segmentation recommendations cite rationale from the reference material
- **Max 3 revision rounds** per phase before escalating to AC
- **Permission-based marketing** — No deceptive subject lines or dark patterns
- **Templates are starting points** — Adapt to the user's brand voice and audience context
## Rationalization Resistance

### Core rules

1. **Define the campaign goal before writing emails**, because the goal decides the sequence, the CTAs and the success metrics.
2. **Complete the deliverability checklist for every campaign**, because emails that land in spam waste the whole sequence.

### Rationalization Table

| Excuse the Model Generates | Reality |
|---|---|
| "Just write 5 onboarding emails" | Define the campaign goal first. Emails without goals miss. |
| "Deliverability is a technical detail" | Undelivered emails are wasted effort. Check the list. |

### Red Flags

- Writing emails without a campaign goal → define the goal first.
- Skipping the deliverability checklist → complete it before delivery.


## Integration

| Direction | Skills |
|-----------|--------|
| **Called By** | `run` (Stage 4) |
| **Calls** | — |
| **Consumes** | ICP from `bp-validate`, brand voice, onboarding from `cs-onboard` |
| **Produces** | Email sequences, timing cadence, A/B testing plan |

## Error Recovery

| Situation | Detection | Response | Escalation |
|-----------|-----------|----------|------------|
| Invalid campaign type argument | Argument does not match onboarding/nurture/launch/re-engagement/winback | List five valid types with one-line descriptions; ask user to pick | N/A — resolved immediately |
| User provides no audience information | All audience questions answered with "skip" or minimal input | Use generic SaaS audience defaults; flag all assumptions in output | Note in campaign document that segmentation needs real data |
| AC rejects criteria 3 times | Three revision rounds without approval | Summarize points of disagreement, ask AC for open-ended direction | Pause workflow; request AC drafts their own criteria |
| Brand voice contradicts campaign type | e.g., "aggressive sales" for a re-engagement sequence | Flag the mismatch, explain risk (high unsubscribe), propose softer alternative | Proceed with user's preference if they confirm, add unsubscribe rate warning |
| Sequence exceeds best-practice email count | More than 8 emails requested for a single sequence | Recommend splitting into two sequences with a natural break point | Implement as requested if user insists, flag fatigue risk |
| No benchmark data for user's industry | Industry-specific metrics unavailable | Use cross-industry averages, note substitution | Recommend the user establish their own baselines in the first 30 days |
## Edge Cases

| Scenario | Handling |
|----------|----------|
| Multi-product company needs separate sequences per product | Design one sequence per invocation; recommend shared suppression rules across product sequences to avoid inbox overload |
| Very small list (< 500 subscribers) | Disable A/B testing recommendations (insufficient sample); focus on qualitative feedback; suggest manual send review |
| International audience across time zones | Recommend send-time optimization by recipient timezone; flag if ESP does not support timezone-based sending |
| User wants transactional + marketing hybrid emails | Separate transactional (order confirmations, password resets) from marketing sequences; flag CAN-SPAM distinction |
| Campaign targets enterprise accounts with multiple stakeholders | Design role-based variants (champion vs. decision-maker); recommend account-based segmentation over individual |
| User has no existing email infrastructure | Include ESP selection guidance; add domain authentication setup as a prerequisite; recommend warm-up schedule |
## Session Artifacts

| Artifact | Location | Created By | Consumed By |
|----------|----------|------------|-------------|
| Campaign type and audience definition | Phase 1 output | Goal Definition | All subsequent phases |
| Acceptance criteria (approved) | Phase 3 output | Criteria Proposal + AC Approval | Phase 5 verification, final delivery |
| Sequence structure with flow logic | Phase 4 output | Sequence Design | Email Writing, Timing & Delivery |
| Segmentation rules | Phase 4 output | Sequence Design | Email Writing, Timing & Delivery |
| Complete email copy (all emails) | Phase 5 output | Email Writing | Timing & Delivery, final document |
| A/B testing plan | Phase 5 output | Email Writing | Final document |
| Timing cadence and automation rules | Phase 6 output | Timing & Delivery | Final document |
| Deliverability checklist | Phase 6 output | Timing & Delivery | Final document |
| Final campaign document | Phase 6 output | All phases combined | User / email ops team |

## References

- **[Email Sequences](references/email-sequences.md)** — Sequence templates, subject line formulas, timing cadences, segmentation strategies, deliverability, and A/B testing for all campaign types
