# Onboarding Design Reference

## Time-to-First-Value (TTFV)

TTFV measures how quickly a new user goes from signup to experiencing the product's core benefit. It is the single most important onboarding metric.

### TTFV Benchmarks

| Product Type | Target TTFV | Example |
|-------------|-------------|---------|
| **Simple SaaS** | Under 5 minutes | Canva: first design created |
| **Collaboration tool** | Under 30 minutes | Slack: first team message sent |
| **Developer tool / API** | Under 1 hour | Stripe: first test payment processed |
| **Complex B2B SaaS** | Under 1 day | Salesforce: first deal tracked |
| **Enterprise platform** | Under 1 week | Workday: first workflow configured |

### Reducing TTFV

- **Eliminate unnecessary steps** before the user reaches value (defer account details, preferences, profile completion)
- **Pre-populate defaults** so users see a working state immediately
- **Use templates and examples** instead of blank slates
- **Inline guidance** over separate tutorials
- **Allow skipping** non-essential steps with easy return paths

### TTFV Measurement

| Component | How to Measure |
|-----------|---------------|
| **Start timestamp** | The moment the user completes signup (account creation confirmed) |
| **End timestamp** | The moment the primary activation event fires |
| **TTFV value** | End timestamp - Start timestamp |
| **Aggregation** | Use median (not mean) to avoid outlier distortion |
| **Segmentation** | Track TTFV by user segment, signup source, and onboarding variant |

### Aha-Moment Identification

The "aha moment" is the earliest user action that correlates with long-term retention. To identify it:

1. **Cohort users** by retained (active at Day 30+) vs. churned
2. **Compare action frequencies** — which actions do retained users perform significantly more?
3. **Find the threshold** — at what frequency or count does the action predict retention? (e.g., "users who create 3+ projects in week 1 retain at 2x the rate")
4. **Validate across segments** — ensure the aha moment is consistent across user segments
5. **Design toward it** — the onboarding flow should guide users to this action as directly as possible

## Activation Events

An activation event is a specific, measurable user action that correlates with long-term retention. Users who complete the activation event are significantly more likely to become paying, retained customers.

### Characteristics of Good Activation Events

- **Specific and measurable**: "Created first project" not "understood the product"
- **Correlated with retention**: users who do this action retain at 2x+ the rate of those who do not
- **Within user control**: the user can achieve it without external dependencies
- **Achievable early**: reachable within the activation window (first session or first week)
- **Tied to core value**: directly relates to the product's primary benefit

### Activation Event Examples

| Product | Primary Activation Event | Activation Window |
|---------|------------------------|-------------------|
| Dropbox | Uploaded first file to a synced folder | First session |
| Slack | Sent 2,000 team messages (team-level) | First 30 days |
| Notion | Created and shared a page | First 7 days |
| GitHub | Pushed first commit | First session |
| Zoom | Hosted a meeting with 2+ participants | First 7 days |
| Figma | Created first design with a shared link | First 7 days |

### Defining Activation Events

1. **Analyze retained vs churned users**: find the action that most differentiates them
2. **Check correlation, not causation**: forcing the action does not guarantee retention
3. **Layer secondary events**: primary activation + 2-3 supporting signals
4. **Set an activation window**: time limit creates urgency in the onboarding design
5. **Validate with cohort analysis**: confirm the event predicts retention across segments

## Progressive Disclosure

Progressive disclosure reveals information and features incrementally, matching the user's growing expertise. It prevents overwhelm during onboarding.

### Disclosure Layers

| Layer | When | What to Show | What to Hide |
|-------|------|-------------|-------------|
| **First use** | Signup to activation | Core workflow only, minimal UI | Settings, advanced features, integrations |
| **Activated** | After first value moment | Secondary features, customization | Admin tools, API access, bulk operations |
| **Power user** | After repeated successful use | Advanced workflows, shortcuts, automation | Enterprise features, developer tools |
| **Admin/Owner** | Role-based, not time-based | Team management, billing, security settings | Only shown to admin roles |

### Progressive Disclosure Patterns

- **Empty states with CTAs**: blank screens that teach by prompting the first action
- **Contextual tooltips**: appear when the user first encounters a feature area
- **Feature announcements**: surface new capabilities after the user masters basics
- **Complexity toggles**: "Simple mode" vs "Advanced mode" switches
- **Checklists**: visible progress through onboarding milestones
- **Coach marks**: step-by-step overlays highlighting UI elements

### Complexity Layering

Design features to reveal complexity gradually:

| Layer | Complexity | Example |
|-------|-----------|---------|
| **Layer 1: Essential** | Single action, obvious outcome | "Create new" button with minimal form |
| **Layer 2: Customizable** | Options appear after first use | Advanced settings panel revealed after first item created |
| **Layer 3: Powerful** | Bulk operations, automation, shortcuts | Available after user has created 5+ items |
| **Layer 4: Expert** | API access, custom integrations, scripting | Documented but not surfaced in UI until requested |

### Feature Introduction Timing

| User Maturity | Features to Introduce | Mechanism |
|--------------|----------------------|-----------|
| **New** (Day 0-1) | Core workflow only | Guided onboarding, empty states |
| **Activated** (Day 1-7) | Secondary features, basic customization | Feature announcement banner, contextual tooltip |
| **Engaged** (Week 2-4) | Advanced features, integrations | Email drip, in-app notification |
| **Power user** (Month 2+) | Shortcuts, automation, API access | Documentation link, power-user guide |

### Tooltip and Walkthrough Design

| Pattern | When to Use | Design Rules |
|---------|-------------|-------------|
| **Non-blocking tooltip** | Optional guidance for secondary features | Dismissible with X; shows once per feature; anchored to UI element |
| **Blocking modal** | Critical setup steps that cannot be deferred | Clear title, single CTA, skip option if possible; max 1 per session |
| **Step-by-step walkthrough** | First-time core workflow completion | Max 3-5 steps; each step highlights one UI element; can be replayed |
| **Inline hint** | Contextual help at point of need | Appears below/beside the relevant input; collapses after first use |

## Onboarding Step Design

### Step Structure

Each onboarding step should have:
- **Clear objective**: one sentence explaining what the user will accomplish
- **Single action**: one primary thing to do (not multiple choices)
- **Visual guidance**: screenshot, animation, or highlighted UI element
- **Completion signal**: immediate feedback when the step is done (checkmark, success message)
- **Escape hatch**: ability to skip or defer without penalty

### Step Sequencing Rules

1. **Value first, setup second**: show what the product can do before asking for configuration
2. **Quick wins early**: first 2-3 steps should feel effortless and rewarding
3. **Max 5 core steps**: keep the critical path short; additional steps are post-activation
4. **No dead ends**: every step leads clearly to the next
5. **Resumable**: users who leave mid-flow can pick up where they left off

### UI Patterns Per Step Type

| Step Type | Best Pattern | When to Use |
|-----------|-------------|-------------|
| **Account setup** | Inline form, minimal fields | Only if required before value |
| **Feature introduction** | Tooltip or coach mark | First encounter with key feature |
| **First action** | Empty state with CTA | User needs to create/do something |
| **Configuration** | Wizard with defaults | Multi-option setup required |
| **Team invite** | Modal with skip option | Collaboration products |
| **Integration** | Checklist item, deferrable | After core value is established |

## Onboarding Checklists

Checklists are the most effective onboarding pattern for multi-step flows. They provide visible progress, allow non-linear completion, and create a sense of accomplishment.

### Checklist Design Rules

- **3-7 items**: fewer feels trivial, more feels overwhelming
- **First item pre-completed**: gives momentum ("You already did step 1!")
- **Progress indicator**: percentage or fraction (e.g., "3 of 5 complete")
- **Reward at completion**: celebration moment, badge, or unlocked feature
- **Persistent but dismissible**: visible on dashboard, collapsible after completion
- **Smart ordering**: required items first, optional items last

### Checklist Item Format

```
[ ] Item label (verb + object)
    Brief description of why this matters
    [CTA Button] → opens the relevant feature/screen
```

## Segment-Specific Onboarding

### Segmentation Strategies

| Segmentation Axis | How to Detect | Onboarding Variation |
|-------------------|---------------|---------------------|
| **User role** | Self-selection at signup ("What is your role?") | Admin: setup + team config; End user: core feature introduction; Viewer: read-only tour |
| **Company size** | Signup field or billing plan | Solo: streamlined self-serve; SMB: guided setup + template suggestions; Enterprise: dedicated CSM + phased rollout |
| **Use case** | Self-selection or first action taken | Each use case gets a tailored "first value" path and relevant templates |
| **Technical sophistication** | Signup field ("developer" vs. "non-technical") or detected (API key created) | Technical: API-first onboarding, CLI quickstart; Non-technical: GUI-guided flow, more hand-holding |

### Implementation Pattern

1. **Collect segmentation data early** — Use 1-2 questions at signup or in the welcome step
2. **Branch the onboarding flow** — Different step sequences per segment, sharing common steps where appropriate
3. **Customize content** — Same feature, different explanation depth and language per segment
4. **Track per segment** — Measure activation rate, TTFV, and completion rate per segment independently
5. **Iterate per segment** — Optimize the lowest-performing segment first

## Activation Metrics Framework

### Core Metrics

| Metric | Formula | Target Range |
|--------|---------|-------------|
| **Activation rate** | Users who activated / Total signups | 20-60% depending on product |
| **TTFV** | Median time from signup to first value | See TTFV benchmarks above |
| **Onboarding completion** | Users who finished all steps / Users who started | 40-70% |
| **Step drop-off rate** | Users who abandoned at step N / Users who reached step N | Under 20% per step |
| **Day-1 retention** | Users active on day 1 / Total signups | 30-60% |
| **Day-7 retention** | Users active on day 7 / Total signups | 15-40% |

### Health Score Model

Assign weights to onboarding signals to create a 0-100 health score:

| Signal | Weight | Example Thresholds |
|--------|--------|--------------------|
| **Core setup complete** | 30% | 0 = not started, 100 = all steps done |
| **Activation event hit** | 30% | 0 = not activated, 100 = activated |
| **Engagement frequency** | 20% | Sessions in first 7 days (0-5+) |
| **Feature breadth** | 10% | Number of distinct features used |
| **Team adoption** | 10% | Invites sent and accepted (collab products) |

### Health Score Design Details

#### Leading Indicators

Identify early signals (within the first 3 days) that predict onboarding success:

| Indicator | Measurement | Why It Matters |
|-----------|-------------|----------------|
| **First session duration** | Time spent in first visit | Longer first sessions correlate with activation |
| **Return within 24 hours** | Did the user come back within 24 hours? | Early return is the strongest Day-7 retention predictor |
| **Second action completion** | Did the user take a second meaningful action? | Shows intent beyond curiosity |
| **Help content accessed** | Did the user read docs or watch guides? | Self-service learning behavior predicts stickiness |
| **Invite sent** | Did the user invite a colleague? | Team adoption dramatically increases retention |

#### Weighted Scoring Implementation

1. **Normalize each signal** to a 0-100 scale
2. **Apply weights** based on correlation with desired outcome (e.g., 30-day retention)
3. **Sum weighted scores** for the composite health score
4. **Re-calibrate weights** quarterly based on actual retention data
5. **Segment-specific weights** — different signal importance per user segment

### Intervention Triggers

| Health Score | Segment | Action |
|-------------|---------|--------|
| 80-100 | **On track** | No intervention; send encouragement |
| 60-79 | **At risk** | Automated nudge email with next step |
| 40-59 | **Stalling** | Targeted in-app message + email sequence |
| 20-39 | **Disengaging** | Human outreach (CSM or automated calendar link) |
| 0-19 | **Churning** | Win-back campaign after 7-day quiet period |

## Onboarding A/B Testing

### Test Design

| Component | Specification |
|-----------|--------------|
| **Primary metric** | Activation rate (% of signups completing primary activation event) |
| **Secondary metrics** | Onboarding completion rate, TTFV, Day-7 retention, support ticket volume |
| **Guardrail metrics** | Support ticket volume (must not increase >10%), NPS (must not decrease) |
| **Minimum sample size** | Calculate based on: baseline activation rate, minimum detectable effect (typically 5-10% relative improvement), 80% statistical power, 95% confidence |
| **Duration** | Run until sample size is met; minimum 2 weeks to capture weekly patterns |

### Common Onboarding Experiments

| Hypothesis | Variant A | Variant B | Primary Metric |
|-----------|-----------|-----------|----------------|
| Fewer steps increase activation | Current 5-step flow | Reduced 3-step flow | Activation rate |
| Templates increase TTFV | Blank slate start | Pre-populated template | TTFV |
| Video intro increases completion | Text-based welcome | Video welcome | Onboarding completion |
| Checklist increases engagement | No checklist | Visible checklist widget | Day-7 retention |
| Personalized path increases activation | Generic flow | Role-based branching | Activation rate |

### Drop-Off Analysis

For each onboarding step, measure and analyze:

1. **Arrival rate** — % of users who reach this step
2. **Completion rate** — % of users who complete this step
3. **Drop-off rate** — % who arrive but do not complete
4. **Time on step** — How long users spend (too long = confusion; too short = skipping)
5. **Return rate** — % who left this step but came back later

Focus optimization on the step with the **highest drop-off rate** — this is the bottleneck. Small improvements to the worst step yield larger gains than polishing steps that are already working well.

### Experiment Plan Template

For each onboarding variant, define:
- **Hypothesis**: "Changing X will improve Y by Z%"
- **Primary metric**: the one number that determines success
- **Sample size**: minimum users per variant for statistical significance
- **Duration**: how long to run before evaluating
- **Guardrail metrics**: metrics that must not degrade (e.g., support ticket volume)
