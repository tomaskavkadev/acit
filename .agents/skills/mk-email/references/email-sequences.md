# Email Sequence Reference

Templates, subject line formulas, timing, segmentation, deliverability, and A/B testing for each campaign type.

---

## Subject Line Formulas

Use these patterns across all sequence types. Mix formulas within a sequence to avoid fatigue.

| Formula | Example | Best For |
|---------|---------|----------|
| **Benefit + Timeframe** | "Get your first report in 5 minutes" | Onboarding, launch |
| **Curiosity Gap** | "The one thing most teams miss about X" | Nurture |
| **Social Proof** | "Join 10,000 marketers who switched to X" | Launch, re-engagement |
| **Direct Question** | "Still looking for a better way to X?" | Re-engagement, winback |
| **Urgency / Scarcity** | "Last chance: offer expires tonight" | Launch, winback |
| **Personal + Name** | "{{first_name}}, here's what we built for you" | Onboarding, winback |
| **How-To** | "How to cut your onboarding time in half" | Nurture |
| **Loss Aversion** | "Don't lose your saved progress" | Re-engagement |

Guidelines:
- Keep subject lines under 50 characters when possible (mobile-friendly)
- Use preview text (40-90 chars) to extend the subject, not repeat it
- Personalization tokens (first name, company) lift open rates ~5-10%

---

## 1. Onboarding Sequence

**Trigger:** New user signup or account creation
**Goal:** Drive the user to their first "aha" moment within 14 days
**Segment:** All new signups; branch at Email 3 based on whether they completed setup

### Timing & Emails

| # | Name | Timing | Subject Line Formula | Purpose |
|---|------|--------|---------------------|---------|
| 1 | Welcome | Day 0 (immediate) | Personal + Name | Set expectations, single quick-start CTA |
| 2 | Quick Win | Day 1 | Benefit + Timeframe | Guide to first small success |
| 3a | Setup Complete | Day 3 (if setup done) | Social Proof | Deeper feature, show what power users do |
| 3b | Setup Nudge | Day 3 (if setup not done) | How-To | Re-explain setup with a simpler path |
| 4 | Core Feature | Day 5 | Curiosity Gap | Introduce the main differentiator |
| 5 | Social Proof | Day 8 | Social Proof | Customer story or case study |
| 6 | Feedback Ask | Day 12 | Direct Question | Request feedback, offer help |
| 7 | Upgrade / Next Step | Day 14 | Benefit + Timeframe | Transition to paid or advanced tier |

### Template: Email 1 (Welcome)

```
Subject: {{first_name}}, welcome to [Product] -- here's your first step
Preview: You're 2 minutes away from [key benefit]

Hi {{first_name}},

Thanks for signing up for [Product]. You made a great call -- [one-sentence value prop].

Here's the single most important thing to do right now:

  [Step with screenshot or GIF]

It takes about 2 minutes and unlocks [specific benefit].

[CTA: Get Started Now]

If you hit any snags, reply to this email -- a real human will help.

Cheers,
[Sender name], [Title] at [Product]
```

### Template: Email 4 (Core Feature)

```
Subject: The feature most [Product] users wish they'd found sooner
Preview: It changes how you think about [problem area]

Hi {{first_name}},

Most people discover [Feature] by accident around week 3. Let's skip ahead.

[Feature] lets you [specific capability]. Here's what that looks like in practice:

  - [Concrete example 1]
  - [Concrete example 2]

[Optional: embedded image or short video link]

[CTA: Try [Feature] Now]

Questions? Just reply.

-- [Sender]
```

---

## 2. Nurture Sequence

**Trigger:** Lead magnet download, webinar signup, or content engagement
**Goal:** Build trust and move the lead toward a purchase or demo decision within 30 days
**Segment:** By lead source; personalize examples to the content they originally engaged with

### Timing & Emails

| # | Name | Timing | Subject Line Formula | Purpose |
|---|------|--------|---------------------|---------|
| 1 | Value Delivery | Day 0 (immediate) | Benefit + Timeframe | Deliver the promised resource, set series expectations |
| 2 | Teaching Email | Day 3 | How-To | Teach one concept related to their interest |
| 3 | Story / Case Study | Day 7 | Social Proof | Real example of someone solving the problem |
| 4 | Myth Buster | Day 14 | Curiosity Gap | Challenge a common misconception |
| 5 | Soft Pitch | Day 21 | Direct Question | Connect the problem to your solution |
| 6 | Decision Helper | Day 28 | Benefit + Timeframe | Comparison, ROI calculator, or free trial offer |

### Template: Email 2 (Teaching Email)

```
Subject: How to [achieve specific outcome] in [timeframe]
Preview: A step-by-step approach that works even if [common objection]

Hi {{first_name}},

In our last email we shared [resource]. Today, let's go one level deeper.

Here's a simple framework for [topic]:

1. **[Step 1]** -- [Brief explanation]
2. **[Step 2]** -- [Brief explanation]
3. **[Step 3]** -- [Brief explanation]

The key insight: [one-sentence takeaway that reframes their thinking].

Want to see this in action? [Link to blog post, video, or tool].

[CTA: Read the Full Guide]

-- [Sender]
```

### Template: Email 5 (Soft Pitch)

```
Subject: Still struggling with [pain point]?
Preview: Here's how [Product] makes it disappear

Hi {{first_name}},

Over the past few weeks, we've covered:
- [Topic from Email 2]
- [Topic from Email 3]
- [Topic from Email 4]

There's a pattern: [pain point] keeps showing up. That's exactly the problem [Product] was built to solve.

Here's what's different about our approach:

  [2-3 bullet points: differentiation, not features]

No pressure -- but if you'd like to see it firsthand:

[CTA: Start a Free Trial] or [CTA: Book a 15-Min Demo]

-- [Sender]
```

---

## 3. Launch Sequence

**Trigger:** Product launch date or pre-launch signup
**Goal:** Generate excitement, drive purchases/signups in a concentrated window
**Segment:** Waitlist vs. general audience; past customers vs. new prospects

### Timing & Emails

| # | Name | Timing | Subject Line Formula | Purpose |
|---|------|--------|---------------------|---------|
| 1 | Teaser | Day -7 (pre-launch) | Curiosity Gap | Build anticipation, collect waitlist |
| 2 | Reveal | Day 0 (launch day) | Personal + Name | Full announcement, early access or launch offer |
| 3 | Social Proof | Day 2 | Social Proof | Early results, testimonials, press mentions |
| 4 | Objection Buster | Day 5 | Direct Question | Address top 2-3 hesitations |
| 5 | Last Chance | Day 9 | Urgency / Scarcity | Final reminder, deadline approaching |

### Template: Email 2 (Reveal)

```
Subject: {{first_name}}, [Product/Feature] is live -- here's your early access
Preview: Plus an exclusive [discount/bonus] for being on the waitlist

Hi {{first_name}},

The wait is over. [Product/Feature] is officially live.

**What it does:** [One clear sentence]
**Why it matters:** [One clear sentence]
**What you get today:** [Launch offer -- discount, bonus, extended trial]

[CTA: Get [Product] Now]

Quick highlights:
- [Benefit 1]
- [Benefit 2]
- [Benefit 3]

This [offer/price] is available until [deadline]. After that, it goes to [regular price/terms].

[CTA: Claim Your Launch Offer]

-- [Sender]
```

### Template: Email 5 (Last Chance)

```
Subject: Closing tonight: [offer] for [Product]
Preview: After midnight, this goes away

Hi {{first_name}},

Quick heads-up: the [launch offer] for [Product] closes at midnight tonight.

Here's what you'd miss:
- [Key benefit 1]
- [Key benefit 2]
- [Launch-exclusive bonus]

After tonight, [Product] goes to [regular price/terms].

[CTA: Get [Product] Before Midnight]

If you have any last questions, reply now -- I'm here.

-- [Sender]
```

---

## 4. Re-engagement Sequence

**Trigger:** Subscriber inactive for 30-90 days (no opens or clicks)
**Goal:** Reactivate or clean the list -- both outcomes are valuable
**Segment:** By last activity date; customize messaging for 30-day vs. 60-day vs. 90-day inactive

### Timing & Emails

| # | Name | Timing | Subject Line Formula | Purpose |
|---|------|--------|---------------------|---------|
| 1 | We Miss You | Day 0 | Personal + Name | Friendly check-in, highlight what's new |
| 2 | Best Of | Day 5 | Benefit + Timeframe | Curate top content they missed |
| 3 | Incentive | Day 10 | Urgency / Scarcity | Exclusive offer to come back |
| 4 | Last Chance | Day 18 | Loss Aversion | Warn about list removal, make it easy to stay |
| 5 | Goodbye | Day 21 | Direct Question | Final email, unsubscribe or confirm interest |

### Template: Email 1 (We Miss You)

```
Subject: {{first_name}}, it's been a while
Preview: Here's what you've missed (and a quick way back in)

Hi {{first_name}},

We noticed you haven't opened our emails in a while, and that's okay -- inboxes are busy places.

But a few things have changed since we last connected:

- [New feature or content piece 1]
- [New feature or content piece 2]
- [New feature or content piece 3]

If any of that sounds interesting, just click below and we'll keep you in the loop.

[CTA: Yes, Keep Me Updated]

If not, no worries -- you can unsubscribe anytime using the link below. No hard feelings.

-- [Sender]
```

### Template: Email 4 (Last Chance)

```
Subject: We're about to remove you from our list
Preview: Click to stay -- takes 1 second

Hi {{first_name}},

We only want to email people who want to hear from us. Since we haven't heard from you, we'll remove you from our list in 3 days.

If you'd like to keep receiving [type of content]:

[CTA: Keep My Subscription]

Otherwise, you don't need to do anything. We'll take care of it.

Thanks for being part of the community, even for a while.

-- [Sender]
```

---

## 5. Winback Sequence

**Trigger:** Customer cancels subscription or hasn't purchased in 60-120 days
**Goal:** Recover churned customers by addressing their reason for leaving
**Segment:** By cancellation reason (if known); by customer lifetime value (high-value gets more generous offers)

### Timing & Emails

| # | Name | Timing | Subject Line Formula | Purpose |
|---|------|--------|---------------------|---------|
| 1 | Acknowledgment | Day 3 post-churn | Personal + Name | Acknowledge the departure, ask for reason |
| 2 | What's New | Day 10 | Curiosity Gap | Share improvements made since they left |
| 3 | Incentive | Day 18 | Benefit + Timeframe | Targeted offer based on their history |
| 4 | Social Proof | Day 25 | Social Proof | Story of someone who came back and succeeded |
| 5 | Final Offer | Day 30 | Urgency / Scarcity | Best offer, clear deadline |

### Template: Email 1 (Acknowledgment)

```
Subject: {{first_name}}, we're sorry to see you go
Preview: Quick question -- can we learn from this?

Hi {{first_name}},

We noticed you recently [cancelled/haven't purchased in a while], and we respect that decision.

If you have 30 seconds, we'd love to know what drove it:

- [ ] Too expensive
- [ ] Didn't use it enough
- [ ] Missing a feature I needed
- [ ] Found a better alternative
- [ ] Other

[CTA: Share Quick Feedback]

Your feedback directly shapes what we build next. And if there's anything we can do to help, reply to this email.

-- [Sender]
```

### Template: Email 3 (Incentive)

```
Subject: Come back to [Product] -- [X% off / free month] waiting for you
Preview: A special offer for former members, valid for [timeframe]

Hi {{first_name}},

We've been working on [Product] since you left, and we think you'd like what's changed:

- [Improvement 1 -- ideally addresses common churn reasons]
- [Improvement 2]
- [Improvement 3]

To make it easy to give us another try, here's an exclusive offer:

  **[Specific offer: 30% off for 3 months / free month / extended trial]**

This is reserved for you and expires on [date].

[CTA: Reactivate My Account]

-- [Sender]
```

---

## Timing & Cadence Guidelines

| Principle | Guideline |
|-----------|-----------|
| **Respect the inbox** | No more than 3 emails per week during any sequence |
| **Time of day** | Send between 9-11 AM recipient's local time (highest open rates) |
| **Day of week** | Tuesday-Thursday for B2B; Tuesday and Saturday for B2C |
| **Frequency decay** | Start tight (daily for onboarding), widen as the sequence progresses |
| **Trigger-based > calendar-based** | Prefer event triggers (signup, abandonment) over fixed schedules |
| **Suppress during sequences** | Exclude users in an active sequence from broadcast campaigns |

---

## Segmentation Strategies

| Strategy | How to Apply |
|----------|-------------|
| **Behavior-based** | Branch sequences based on actions (opened, clicked, completed setup) |
| **Lifecycle stage** | Tailor messaging to trial, active, at-risk, churned |
| **Engagement tier** | High-engagement users get deeper content; low-engagement gets re-engagement |
| **Source/channel** | Personalize based on how they found you (ad, referral, organic) |
| **Purchase history** | Winback offers should reflect past spend (high-value = more generous) |
| **Demographic** | Vary messaging by role, company size, industry when data is available |
| **Engagement scoring** | Assign points for opens, clicks, page visits; trigger sequences at score thresholds |

### Segmentation Implementation

| Segment Type | Data Required | ESP Feature |
|-------------|--------------|-------------|
| Behavioral triggers | Event tracking (signup, purchase, feature use) | Automation workflows, event-based triggers |
| Demographic | Profile data (role, company, industry) | Custom fields, dynamic content blocks |
| Engagement scoring | Open/click tracking, page visits | Lead scoring, engagement scores |
| Lifecycle stage | Account status, subscription state | Tags, lifecycle stage fields |
| Purchase history | Transaction data, plan level | E-commerce integration, RFM scoring |

---

## Deliverability Guide

### Email Authentication

| Protocol | Purpose | Configuration |
|----------|---------|--------------|
| **SPF** | Authorizes sending servers | Add sending platform's servers to DNS SPF record; use `~all` (softfail) or `-all` (hardfail) |
| **DKIM** | Verifies email integrity and sender | Enable DKIM signing in ESP; publish DKIM public key in DNS |
| **DMARC** | Policy for handling authentication failures | Start with `p=none` (monitor), progress to `p=quarantine`, then `p=reject` |
| **BIMI** | Brand logo in inbox (optional) | Requires DMARC `p=quarantine` or `p=reject`; publish BIMI DNS record with logo SVG |

### Domain Warm-Up Schedule

For new sending domains or domains with no recent sending history:

| Day | Daily Volume | Target Audience |
|-----|-------------|-----------------|
| 1-3 | 50-100 | Most engaged subscribers (recent openers) |
| 4-7 | 200-500 | Engaged subscribers (opened in last 30 days) |
| 8-14 | 500-2,000 | Active subscribers (opened in last 90 days) |
| 15-21 | 2,000-10,000 | Full engaged list |
| 22-30 | 10,000+ | Full list including dormant segments |

**Warm-up rules:**
- Increase volume by 25-50% per day (never more than double)
- Monitor bounce rate daily; pause if > 5%
- Monitor complaint rate; pause if > 0.1%
- Send to most engaged segments first to build positive reputation

### Bounce Management

| Bounce Type | Definition | Action |
|-------------|-----------|--------|
| **Hard bounce** | Permanent delivery failure (invalid address, domain doesn't exist) | Remove immediately; never retry |
| **Soft bounce** | Temporary failure (full mailbox, server down, message too large) | Retry up to 3 times over 72 hours; convert to hard bounce after 3 consecutive failures |
| **Block/reject** | ISP or spam filter rejection | Investigate cause (blacklist, content, authentication); resolve before retrying |

### Complaint Rate Management

| Rate | Status | Action |
|------|--------|--------|
| < 0.05% | Healthy | Monitor; maintain current practices |
| 0.05-0.1% | Caution | Review recent campaigns for issues; check list quality |
| 0.1-0.3% | Warning | Reduce volume; tighten segmentation; review content for spam triggers |
| > 0.3% | Critical | Pause sending; audit list, authentication, content; re-warm domain |

---

## A/B Testing for Email

### What to Test

| Element | Variants | Impact Level |
|---------|----------|-------------|
| **Subject line** | 2 variants per email | High — directly affects open rate |
| **Send time** | 2-3 time windows | Medium — affects open rate |
| **From name** | Personal name vs. brand name | Medium — affects open rate and trust |
| **CTA copy** | Button text variants | High — affects click-through rate |
| **Content length** | Short vs. long body | Medium — affects engagement and clicks |
| **Personalization depth** | Name only vs. behavioral personalization | Medium — affects engagement |
| **Design** | HTML rich vs. plain-text style | Medium — depends on audience |

### Testing Methodology

| Step | Requirement |
|------|------------|
| **Sample size** | Minimum 1,000 recipients per variant for subject line tests; 500 for other elements |
| **Test duration** | Send to test group; wait 4-6 hours; deploy winner to remainder |
| **Winner selection** | Open rate for subject lines; CTR for CTA/content tests |
| **Statistical significance** | 95% confidence (p < 0.05) for production decisions; 90% acceptable for directional learning |
| **Test frequency** | Test at least 1 element per email in the sequence; never test more than 1 element simultaneously |

---

## Email Metrics Benchmarks

### By Industry

| Industry | Open Rate | CTR | CTOR | Unsubscribe |
|----------|----------|-----|------|-------------|
| B2B SaaS | 20-30% | 2-5% | 10-15% | < 0.3% |
| B2C / E-commerce | 15-25% | 2-4% | 10-18% | < 0.5% |
| B2B Services | 25-35% | 3-6% | 12-18% | < 0.2% |
| Media / Publishing | 20-28% | 3-5% | 12-16% | < 0.3% |
| Education | 25-35% | 3-5% | 12-15% | < 0.3% |

### By Campaign Type

| Campaign Type | Expected Open Rate | Expected CTR | Notes |
|--------------|-------------------|-------------|-------|
| Onboarding | 50-70% | 10-20% | High engagement — new signups are motivated |
| Nurture | 20-35% | 2-5% | Varies by lead quality and content relevance |
| Launch | 30-50% | 5-15% | High if audience is warmed; lower for cold lists |
| Re-engagement | 10-20% | 1-3% | Low by definition — targeting inactive users |
| Winback | 15-25% | 2-5% | Depends on churn reason and offer strength |

---

## Anti-Spam Compliance Reference

### CAN-SPAM (United States)

| Requirement | Details |
|------------|---------|
| Sender identification | Clear "From" name and email address |
| Physical address | Valid postal address in every email footer |
| Unsubscribe mechanism | Functional one-click unsubscribe; process within 10 business days |
| Subject line accuracy | No misleading or deceptive subject lines |
| Content labeling | Mark as advertisement if applicable |
| Honor opt-outs | Cannot send to unsubscribed addresses; cannot sell/transfer unsubscribed addresses |

### GDPR (European Union)

| Requirement | Details |
|------------|---------|
| Consent | Explicit opt-in required; pre-checked boxes do not count |
| Consent records | Document when, how, and what consent was given |
| Right to erasure | Delete all personal data on request |
| Data processing purpose | State why you collect and use email data |
| Withdrawal | Unsubscribing must be as easy as subscribing |
| Data portability | Provide data in machine-readable format on request |

### CASL (Canada)

| Requirement | Details |
|------------|---------|
| Express consent | Required for all commercial electronic messages |
| Implied consent | Expires after 2 years (existing business relationship) or 6 months (inquiry) |
| Identification | Sender name, contact info, physical address |
| Unsubscribe | Functional mechanism; process within 10 business days |

### General Best Practices

- Include one-click unsubscribe in email header (RFC 8058 / List-Unsubscribe)
- Use a real, monitored reply-to address
- Include a plain-text version of every HTML email
- Never use purchased or scraped email lists
- Double opt-in for new subscribers (recommended, not always required)
- Maintain a suppression list of unsubscribed addresses across all sending systems

---

## Automation Trigger Reference

### Event-Based Triggers

| Event | Sequence to Trigger | Notes |
|-------|-------------------|-------|
| New signup | Onboarding | Immediate send (within minutes) |
| Lead magnet download | Nurture | Deliver resource, then begin nurture |
| Free trial expiration (3 days before) | Upgrade nudge | Part of onboarding or standalone |
| Purchase completed | Post-purchase / cross-sell | Wait 1-3 days before first email |
| Subscription cancelled | Winback | Wait 3 days; give time to reconsider |
| Support ticket resolved (positive) | Review/testimonial request | Wait 1-2 days after resolution |

### Time-Based Triggers

| Condition | Sequence to Trigger | Notes |
|-----------|-------------------|-------|
| 30 days since last login | Re-engagement | Use behavioral data to personalize |
| 60 days since last purchase | Replenishment / winback | Product-dependent timing |
| 90 days since last email open | List cleaning | Re-engagement then removal |
| Account anniversary | Celebration / upsell | Positive touchpoint opportunity |

### Behavior-Based Triggers

| Behavior | Sequence Action | Notes |
|----------|----------------|-------|
| Opened but didn't click | Resend with new subject line | Wait 48 hours before resend |
| Clicked but didn't convert | Follow-up with objection handling | Send within 24 hours |
| Visited pricing page | Sales-assisted email or demo offer | High-intent signal |
| Abandoned cart | Cart recovery sequence | Send within 1 hour, then 24 hours, then 72 hours |
| Used feature X for first time | Feature depth email | Capitalize on engagement momentum |
