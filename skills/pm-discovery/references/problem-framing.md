# Problem Framing Techniques

Reference material for Phase 2 of `pm-discovery`. These techniques help the AC articulate the problem space before any solutioning begins. The goal is not to use every technique on every initiative --- pick the ones that fit the situation.

<problem_vs_solution_space>

## Problem Space vs. Solution Space

Before applying any framing technique, distinguish which space the conversation is in. Mixing the two leads to premature commitment to solutions that may not address the real problem.

| Aspect | Problem Space | Solution Space |
|--------|--------------|----------------|
| **Focus** | Who has the problem, what it is, why it matters | How to solve it, what to build |
| **Questions** | "What happens when...?", "Why does this hurt?" | "What if we built...?", "How should it work?" |
| **Outputs** | Problem statements, JTBD, pain points, opportunity scores | Wireframes, architecture, feature specs |
| **Owner** | `pm-discovery` | `pm-spec`, `ux-design`, `de-implement` |
| **Risk of premature entry** | None --- this is where discovery starts | Solving the wrong problem, anchoring on one approach |

### Staying in the Problem Space

When the AC drifts into solution space during discovery:

1. **Acknowledge** the idea: "That's an interesting approach."
2. **Extract** the underlying problem: "What problem would that solve?"
3. **Record** the solution idea as context for downstream skills
4. **Redirect** back: "Let's make sure we fully understand the problem first, so we can evaluate all possible approaches."

</problem_vs_solution_space>

---

## Jobs-to-Be-Done (JTBD) Framing

JTBD shifts focus from what the product does to what the person is trying to accomplish. This matters because people do not want a quarter-inch drill; they want a quarter-inch hole. Framing around the job prevents premature attachment to a specific solution.

### The JTBD Statement Format

```
When [situation], I want to [motivation], so I can [expected outcome].
```

### Components

| Component | What to capture | Example |
|-----------|----------------|---------|
| **Situation** | The triggering context --- when and where does the need arise? | "When I onboard a new team member..." |
| **Motivation** | The action the person wants to take | "...I want to give them access to all relevant systems..." |
| **Expected outcome** | The higher-level goal behind the action | "...so they can be productive within their first week." |

### Functional vs. Emotional Jobs

- **Functional job:** The practical task ("get the new hire set up in 5 systems")
- **Emotional job:** How the person wants to feel ("confident that nothing was missed")
- **Social job:** How the person wants to be perceived ("organized and competent onboarding lead")

Capture all three when relevant. Emotional and social jobs often explain why functional solutions fail --- they solve the task but leave the person anxious or embarrassed.

### Applying JTBD in Discovery

Ask the AC:
- "What is the person trying to accomplish when they encounter this problem?"
- "What would they hire a solution to do for them?"
- "If they could wave a magic wand, what outcome would they have?"

---

## 5 Whys Analysis

A root-cause technique that peels back symptoms to find the underlying problem. Surface-level problem statements lead to surface-level solutions that recur.

### Process

Start with the observed problem and ask "Why?" five times, each answer becoming the subject of the next question.

### Example

| Level | Question | Answer |
|-------|----------|--------|
| **Problem** | Customer churn increased 15% this quarter | --- |
| **Why 1** | Why did churn increase? | Customers are not renewing after the trial period |
| **Why 2** | Why are they not renewing? | They do not reach the "aha moment" during the trial |
| **Why 3** | Why don't they reach the aha moment? | The onboarding flow does not guide them to the core feature |
| **Why 4** | Why doesn't onboarding guide them? | Onboarding was designed for the V1 feature set and was never updated |
| **Why 5** | Why wasn't it updated? | No team owns the onboarding experience post-launch |

The root cause (no ownership of onboarding) is a very different problem to solve than "customers are churning."

### When to Use

- The problem feels symptomatic rather than fundamental
- Multiple solutions have been tried without lasting effect
- The AC describes the problem in terms of outcomes ("revenue is down") rather than causes

### When to Stop Early

If a "Why" reaches an immovable external constraint (regulation, physics, market reality), stop there. Continuing past a fixed constraint produces frustration, not insight.

---

## Problem Statement Templates

A well-structured problem statement prevents scope drift and keeps the team aligned on what they are solving. Bad problem statements are either too vague ("improve the customer experience") or too solution-oriented ("build a chatbot").

### Template 1: Gap Statement

```
[Problem owners] currently [current painful state].
The desired state is [desired state].
The gap exists because [root cause].
This gap results in [measurable impact].
```

**Example:**
"Sales managers currently spend 4 hours per week manually compiling pipeline reports from three different tools. The desired state is a single dashboard that updates automatically. The gap exists because each tool was adopted independently with no integration plan. This gap results in delayed forecast submissions and an estimated $200K/year in lost productivity across the team."

### Template 2: Situation-Complication-Resolution

```
Situation: [Context that everyone agrees on]
Complication: [What changed or what went wrong]
Question: [The core question this initiative must answer]
```

**Example:**
"Situation: Our customer base grew 3x in 18 months. Complication: Support ticket volume grew 5x because the self-service documentation was designed for power users, not the new mainstream segment. Question: How do we enable new customers to self-serve without degrading the experience for power users?"

### Template 3: User-Problem-Impact

```
[User segment] struggles with [specific problem] when [context/trigger],
which leads to [negative consequence] and costs [quantified impact].
```

**Example:**
"Enterprise customers struggle with permission configuration when onboarding departments of 50+ users, which leads to IT administrators spending 3 days per department and costs an estimated 2 weeks of delayed time-to-value per enterprise deal."

### Choosing a Template

| Template | Best for |
|----------|----------|
| Gap Statement | Internal process problems, operational inefficiency |
| Situation-Complication-Resolution | Strategic shifts, market changes, growth-induced problems |
| User-Problem-Impact | User-facing product problems, UX issues |

---

## Current State vs. Desired State Analysis

Mapping the current and desired states side by side reveals the true gap and prevents both under-scoping (missing pain points) and over-scoping (solving problems that do not exist).

### Analysis Framework

| Dimension | Current State | Desired State | Gap |
|-----------|--------------|---------------|-----|
| **Process** | How is this done today? | How should it work? | What changes? |
| **People** | Who is involved? What are their pain points? | Who should be involved? What improves for them? | Roles that change, skills needed |
| **Tools** | What tools are used? | What tools are needed? | Gaps in capability |
| **Data** | What data exists? What is its quality? | What data is needed? | Missing data, quality issues |
| **Metrics** | What is measured today? What are current numbers? | What should be measured? What are targets? | New metrics, improved baselines |

### Conducting the Analysis

1. **Map current state first** --- Do not let the desired state bias the current-state description. Ask: "Walk me through exactly how this works today, step by step."

2. **Quantify pain** --- For each current-state pain point, ask: "How often does this happen? How long does it take? What does it cost?"

3. **Map desired state independently** --- Ask: "If you could design this from scratch, ignoring constraints, what would it look like?"

4. **Identify the gap** --- Compare side by side. The gaps are the requirements for the initiative.

5. **Prioritize gaps** --- Not all gaps are equal. Ask: "If you could only close one of these gaps, which would have the biggest impact?"

---

## "Why Now?" Analysis

Every initiative competes for attention and resources. "Why now?" separates urgent problems from chronic complaints. If the AC cannot articulate why now, the initiative may lack the organizational momentum to succeed.

### Trigger Categories

| Trigger Type | Examples | Signal Strength |
|-------------|----------|----------------|
| **Crisis** | System outage, security breach, key customer threatening to leave | Strongest --- immediate action required |
| **Regulatory** | New compliance deadline, legal requirement, industry mandate | Strong --- external deadline creates urgency |
| **Competitive** | Competitor launched a feature, market shift, new entrant | Moderate --- urgency depends on competitive pressure |
| **Growth** | Current process does not scale, hitting capacity limits | Moderate --- urgency increases as growth continues |
| **Strategic** | New company direction, leadership change, funding round | Varies --- depends on executive commitment |
| **Opportunity** | New technology available, partnership possibility, market window | Weakest alone --- needs pairing with another trigger |

### Questions to Ask

- "What would happen if we did nothing for 6 months?"
- "Has something changed recently that makes this more urgent than before?"
- "Is there a deadline we are working toward?"
- "What is the cost of delay --- per week, per month, per quarter?"

### Red Flags

- **No clear trigger:** "We've always wanted to do this" suggests low urgency. Flag this to the AC and recommend validating demand before investing.
- **Solution in search of a problem:** "The new AI tool can do X" is a trigger about technology, not about a user problem. Redirect to who benefits and why they need it now.
- **HIPPO-driven:** "The CEO wants it" is a stakeholder signal, not a problem signal. Ask what problem the CEO observed that prompted the request.

---

## Competitive Alternatives Assessment

People do not compare your initiative's output to perfection --- they compare it to what they have today, including doing nothing. Understanding the alternatives reveals the real bar for success.

### Alternative Categories

| Category | Description | Example |
|----------|-------------|---------|
| **Direct competitors** | Other products/services that solve the same problem | Competing SaaS tool |
| **Indirect competitors** | Different approaches to the same underlying job | Hiring a consultant instead of building a tool |
| **Workarounds** | Manual or improvised solutions | Spreadsheets, email chains, sticky notes |
| **Non-consumption** | Choosing to live with the problem | "We just accept the 4-hour report delay" |

### Assessment Questions

For each alternative, ask:

1. **What does it cost?** (money, time, cognitive load, opportunity cost)
2. **What does it do well?** (switching costs exist because alternatives have real value)
3. **Where does it fall short?** (the specific gaps your initiative would address)
4. **What keeps people using it?** (inertia, switching costs, relationships, "good enough")

### Switching Cost Analysis

Even a superior solution fails if switching costs are too high. Assess:

- **Financial:** Licenses, migration, training
- **Operational:** Downtime during transition, dual-running period
- **Political:** Relationships with current vendor, internal champions of the status quo
- **Cognitive:** Learning curve, habit change, new workflows

Include switching costs as constraints in the initiative brief. They directly affect feasibility and timeline.

---

<ideation_frameworks>

## SCAMPER Ideation Framework

SCAMPER helps reframe existing problems by systematically applying seven lenses. Use it when the AC feels stuck on "how things are" and cannot see the problem from fresh angles. SCAMPER does not generate solutions --- it generates new problem perspectives.

| Lens | Question | Discovery Application |
|------|----------|----------------------|
| **Substitute** | What if we replaced a key element of the current process? | "What if a different person/team owned this?" |
| **Combine** | What if we merged this with another process or need? | "Are there adjacent problems that share the same root cause?" |
| **Adapt** | What has worked in analogous situations? | "How do other industries handle this type of problem?" |
| **Modify** | What if we changed the scale, frequency, or intensity? | "What if this happened 10x more often? 10x less?" |
| **Put to other use** | What if the existing capability served a different need? | "Who else could benefit from solving this?" |
| **Eliminate** | What if we removed a step, constraint, or assumption? | "What if this process step didn't exist at all?" |
| **Reverse** | What if we did the opposite or reversed the sequence? | "What if the user initiated this instead of waiting?" |

### When to Use SCAMPER in Discovery

- The problem feels well-understood but the AC cannot articulate why current approaches fail
- The initiative is an improvement to an existing process (not a greenfield problem)
- Phase 2 answers are converging too quickly on the obvious framing

### How to Apply

Pick 2-3 SCAMPER lenses most relevant to the initiative. Ask one SCAMPER question per lens as a follow-up in Phase 2. Record any new problem dimensions that emerge.

---

## TRIZ Contradiction Analysis

TRIZ identifies inherent contradictions in a problem --- situations where improving one aspect worsens another. Surfacing contradictions during discovery prevents downstream skills from discovering them during implementation.

### The Contradiction Format

```
Improving [parameter A] worsens [parameter B].
```

### Common Contradiction Types

| Type | Example | Discovery Question |
|------|---------|-------------------|
| **Technical** | Making the process faster reduces accuracy | "What trade-offs exist in the current approach?" |
| **Physical** | The system needs to be both simple (for new users) and powerful (for experts) | "Does this problem look different to different user segments?" |
| **Organizational** | Centralizing improves consistency but reduces team autonomy | "What would we lose if we solved this problem?" |

### Applying TRIZ in Discovery

1. After the AC describes the desired state, ask: "What would get worse if we achieved that?"
2. Record each contradiction in the initiative brief under Constraints
3. Do not try to resolve contradictions during discovery --- that is solution-space work. Flag them for `pm-spec`.

---

## Blue Ocean Strategy Canvas

The Blue Ocean canvas maps competing factors to reveal where an initiative can create uncontested value. Use it when the problem involves competitive positioning or market differentiation.

### Building the Canvas

1. **List competing factors** --- The dimensions on which alternatives compete (price, speed, features, ease of use, support, customization, etc.)
2. **Rate each alternative** --- Score 1-5 on each factor for: current solution, competitor A, competitor B, non-consumption
3. **Identify the strategy canvas** --- Where does every alternative score similarly? Those are commodity factors. Where do scores diverge? Those are differentiation opportunities.

### Canvas Template

| Factor | Current Solution | Competitor A | Competitor B | Non-Consumption |
|--------|-----------------|-------------|-------------|-----------------|
| <factor 1> | <1-5> | <1-5> | <1-5> | <1-5> |
| <factor 2> | <1-5> | <1-5> | <1-5> | <1-5> |

### Four Actions Framework

After building the canvas, apply four questions to reframe the problem:

| Action | Question | Purpose |
|--------|----------|---------|
| **Eliminate** | Which factors can be eliminated entirely? | Remove assumptions about what the problem requires |
| **Reduce** | Which factors can be reduced below the industry standard? | Identify over-served aspects of the problem |
| **Raise** | Which factors should be raised above the industry standard? | Find under-served pain points |
| **Create** | Which factors should be created that the industry has never offered? | Discover unaddressed problem dimensions |

### When to Use in Discovery

- The AC frames the problem as "we need to be better than [competitor]"
- The competitive alternatives assessment (above) reveals crowded factor space
- The initiative targets a new market segment or non-consumers

</ideation_frameworks>

---

<assumption_mapping>

## Assumption Mapping

Every initiative brief contains assumptions --- things the team believes to be true but has not validated. Assumption mapping makes these explicit and prioritizes which ones to validate first. Unvalidated risky assumptions are the leading cause of initiative failure.

### The Assumption Matrix

```
                     Risk if Wrong
                     Low              High
                 +--------------+--------------+
   Known         |   Safe       |   Validate   |
   (evidence     |   Bets       |   First      |
    exists)      |              |              |
                 +--------------+--------------+
   Unknown       |   Research   |   Leap of    |
   (no evidence) |   Later      |   Faith      |
                 +--------------+--------------+
```

### Quadrant Strategies

| Quadrant | Action | Example |
|----------|--------|---------|
| **Safe Bets** (known, low risk) | Accept and move on. These are validated and low-stakes. | "Our API can handle the expected load" (load-tested last month) |
| **Validate First** (known, high risk) | Evidence exists but is weak or outdated. Validate before committing. | "Users prefer self-service" (based on 2-year-old survey) |
| **Research Later** (unknown, low risk) | No evidence, but getting it wrong is not catastrophic. Defer to execution. | "Users will prefer dark mode" (nice-to-have feature) |
| **Leap of Faith** (unknown, high risk) | No evidence, and getting it wrong could derail the initiative. Top priority for validation. | "Enterprise customers will pay 3x for this capability" (no pricing research done) |

### How to Surface Assumptions in Discovery

During Phase 2, listen for assumption signals:

| AC Statement Pattern | Hidden Assumption | Classification Question |
|---------------------|-------------------|------------------------|
| "Obviously, users want..." | User preference is assumed, not validated | "How do we know users want this? What's the evidence?" |
| "We've always done it this way" | Current approach is assumed optimal | "Has the context changed since this was established?" |
| "The market is moving toward..." | Market direction is assumed | "What data supports this trend? Could it reverse?" |
| "It shouldn't be hard to..." | Technical feasibility is assumed | "Have we built something similar before? What surprised us?" |
| "Customers will pay for..." | Willingness-to-pay is assumed | "Have we tested pricing? What alternatives exist at what price?" |

### Recording Assumptions in the Brief

Add an Assumptions section to the initiative brief:

| ID | Assumption | Classification | Evidence | Validation Method | Priority |
|----|-----------|---------------|----------|-------------------|----------|
| A1 | <what is assumed> | Safe Bet / Validate First / Research Later / Leap of Faith | <what evidence exists, if any> | <how to validate> | <High/Med/Low> |

Flag all "Leap of Faith" assumptions in the Risk Register as well, since they represent the highest risk to the initiative.

</assumption_mapping>

---

<opportunity_scoring>

## Opportunity Solution Trees (OST)

The Opportunity Solution Tree pattern, developed by Teresa Torres, connects desired outcomes to opportunities to solutions. During discovery, we build the top two levels (outcome and opportunities) --- solutions are downstream.

### Tree Structure

```
Desired Outcome (from success metrics)
├── Opportunity 1 (unmet need or pain point)
│   ├── Sub-opportunity 1a
│   └── Sub-opportunity 1b
├── Opportunity 2
│   └── Sub-opportunity 2a
└── Opportunity 3
```

### Building the Tree in Discovery

1. **Start with the desired outcome** --- Pull from Phase 2 success signals. Frame as a measurable outcome, not an activity. "Reduce onboarding time from 5 days to 1 day" not "Improve onboarding."

2. **Identify opportunities** --- Each opportunity is a specific user pain point, unmet need, or desire that, if addressed, would move the outcome metric. Source these from:
   - Phase 2 problem framing answers
   - Current-state analysis pain points
   - JTBD functional, emotional, and social jobs
   - Assumption mapping "Leap of Faith" items

3. **Score opportunities** --- Use the following criteria to prioritize which opportunities to pursue:

### Opportunity Scoring Matrix

| Criterion | Weight | Score (1-5) | Description |
|-----------|--------|-------------|-------------|
| **Importance** | High | How much does this matter to the problem owner? | 5 = critical daily pain, 1 = minor annoyance |
| **Satisfaction** | High | How well is this addressed by current alternatives? | 5 = completely unaddressed, 1 = well-served |
| **Frequency** | Medium | How often does the problem owner encounter this? | 5 = multiple times daily, 1 = rarely |
| **Reach** | Medium | What percentage of target users experience this? | 5 = nearly all, 1 = edge case |
| **Strategic fit** | Low | How well does this align with company strategy? | 5 = core strategic priority, 1 = tangential |

**Opportunity Score** = (Importance + Satisfaction) x 2 + Frequency + Reach + Strategic Fit

### Interpreting Scores

| Score Range | Action |
|-------------|--------|
| 25-35 | Top-priority opportunity --- include in initiative brief as primary focus |
| 15-24 | Strong opportunity --- include in brief, may require phasing |
| 8-14 | Lower priority --- mention in brief but recommend deferral |
| <8 | Deprioritize --- omit from brief or note as future consideration |

### Recording in the Brief

Include the top 3-5 scored opportunities in the initiative brief under a new "Opportunity Landscape" section, linking each opportunity to the success metrics it would move.

</opportunity_scoring>

---

<jtbd_integration>

## JTBD Integration with Problem Framing

Jobs-to-Be-Done is not just a standalone technique --- it integrates with every other framing method in this reference. This section maps JTBD to the broader discovery workflow.

### JTBD Across Discovery Phases

| Phase | JTBD Application |
|-------|-----------------|
| **Phase 1: Context** | Scan Company Brain for existing JTBD statements or user research that reveals jobs |
| **Phase 2: Problem Framing** | Use JTBD questions to uncover functional, emotional, and social jobs |
| **Phase 4: Stakeholder Analysis** | Map stakeholders to the jobs they hire the initiative to do |
| **Phase 5: Initiative Brief** | Include JTBD statements in the Problem Statement and Target Users sections |

### From JTBD to Opportunity Solution Tree

Each job maps to one or more opportunities:

```
Job: "When [situation], I want to [motivation], so I can [outcome]."
  ├── Opportunity: The situation occurs but no tool is available → unmet need
  ├── Opportunity: The motivation is partially met but with friction → underserved need
  └── Opportunity: The outcome is achieved but the emotional job is unmet → satisfaction gap
```

### JTBD Interview Prompts for Phase 2

Beyond the basic JTBD questions listed in the main section above, use these advanced prompts:

- **Timeline:** "Walk me through the last time you encountered this situation. What happened before, during, and after?"
- **Hiring and firing:** "What did you 'hire' to solve this last time? Why did you 'fire' the previous approach?"
- **Compensating behaviors:** "What extra steps do you take because the current approach falls short?"
- **Emotional jobs:** "How do you feel when you encounter this situation? How do you want to feel?"
- **Social jobs:** "How does dealing with this affect how others perceive you or your team?"

</jtbd_integration>
