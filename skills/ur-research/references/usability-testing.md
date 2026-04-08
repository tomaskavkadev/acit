# Usability Testing Reference

<research_method name="task_based_testing">

## Task-Based Testing Protocol

### Core Principle

Usability testing measures whether real users can complete real tasks. The test is about the design, not the participant. Every session produces observable data: success/failure, time, errors, and qualitative observations.

### Protocol Structure

```
1. Pre-Session (5 min)
   - Welcome and consent
   - Background questions (brief: role, experience level, relevant tools used)
   - Explain the think-aloud method (if moderated)
   - Set expectations: "We're testing the design, not you"

2. Task Execution (20-35 min)
   - Present tasks one at a time
   - Observe without intervening (moderated) or record session (unmoderated)
   - Capture metrics: success, time, errors, path
   - Note qualitative observations: hesitations, verbal comments, facial expressions

3. Post-Task Questions (per task, 1-2 min)
   - "How easy or difficult was that?" (7-point scale)
   - "What, if anything, was confusing?"
   - "What would you have expected to happen?"

4. Post-Session (5-10 min)
   - Overall impression questions
   - SUS questionnaire (if applicable)
   - "What was the most frustrating part?"
   - "What was the easiest part?"
   - Open: "Any other feedback?"

5. Debrief (internal, after participant leaves)
   - Note top 3 issues observed
   - Record severity for each issue
   - Flag design elements that worked well
```

---

## Think-Aloud Method

### What It Is

Participants verbalize their thoughts as they interact with the design. This reveals their mental model, expectations, and confusion points in real time.

### Instructions to Participants

> "As you work through each task, please think out loud. Tell me what you're looking at, what you're trying to do, what you expect to happen, and what you're thinking. There are no wrong answers — I'm interested in your honest reactions. If you go quiet, I may remind you to keep talking."

### Moderator Behavior

| Do | Don't |
|----|-------|
| Remind them to think aloud if they go silent | Ask leading questions ("Did you notice the button?") |
| Use neutral prompts: "What are you thinking?" | Express agreement or disappointment |
| Let them struggle (within reason) | Provide help unless they are completely stuck |
| Note when they express confusion or surprise | Explain how the interface works |
| Record direct quotes | Interrupt their thought process |

### When to Intervene

- Participant has been stuck for more than 2 minutes with no progress
- Participant is visibly frustrated and about to quit the task
- A technical error (not a design issue) blocks progress
- Participant asks a direct question — redirect: "What would you try next?"

If you must intervene, note it in the data as "assisted completion" — it is not a success.

---

## Task Scenario Design

### Writing Good Task Scenarios

A task scenario provides context and a goal without revealing how to accomplish it.

**Template:**
> "Imagine you are [context/situation]. You want to [goal]. Please [action]."

**Good example:**
> "You just received a notification that your subscription is about to renew. You want to change to the annual plan. Please do that now."

**Bad example:**
> "Click on Settings, then Billing, then change your plan to Annual."

### Task Design Rules

| Rule | Rationale |
|------|-----------|
| Give context, not instructions | Instructions test memory, not usability |
| Use realistic goals | Artificial tasks produce artificial behavior |
| One goal per task | Compound tasks make it hard to isolate issues |
| Avoid interface language | Saying "click the hamburger menu" teaches the participant where to look |
| Order from easy to hard | Build confidence; place critical tasks in the middle (after warm-up, before fatigue) |
| Limit to 5-8 tasks per session | Fatigue degrades data quality after 35-40 minutes |

### Task Types

| Type | Purpose | Example |
|------|---------|---------|
| **Exploratory** | Assess initial impressions and navigation | "Take a look at this page and tell me what you think this product does." |
| **Specific** | Test whether a task can be completed | "Find the return policy for this item." |
| **Comparative** | Evaluate alternatives | "Which of these two checkout flows feels faster?" |
| **Recovery** | Test error handling | "You accidentally added the wrong item. Remove it from your cart." |

---

## Moderated vs. Unmoderated Testing

### Moderated

A facilitator guides the session in real time (in-person or remote).

**Best for:**
- Exploratory research where follow-up questions are valuable
- Complex tasks that may require clarification
- Sensitive topics where participants need rapport
- Early-stage prototypes that may have gaps

**Trade-offs:**
- Higher per-session cost (facilitator time)
- Smaller sample sizes (typically 5-8 participants)
- Richer qualitative data
- Possible moderator influence on behavior

### Unmoderated

Participants complete tasks independently, guided by written instructions. Sessions are recorded.

**Best for:**
- Validating specific flows with larger sample sizes
- Benchmarking task completion rates and times
- Geographic diversity (participants anywhere)
- Quick turnaround testing

**Trade-offs:**
- No follow-up questions in the moment
- Higher dropout rate (no facilitator to re-engage)
- Less qualitative depth
- Participants may misunderstand tasks with no one to clarify

### Decision Matrix

| Factor | Moderated | Unmoderated |
|--------|-----------|-------------|
| Sample size needed | 5-8 | 15-50+ |
| Budget per session | Higher | Lower |
| Qualitative depth | Deep | Surface |
| Turnaround time | Days-weeks | Hours-days |
| Prototype fidelity | Low-high | Medium-high |
| Task complexity | Any | Simple-medium |

---

## Severity Rating Scale

Rate each identified usability issue on a 4-point severity scale. This prioritizes fixes.

| Severity | Label | Definition | Action |
|----------|-------|------------|--------|
| **4** | Critical | User cannot complete the task. Data loss or security risk. | Fix before launch. Blocks release. |
| **3** | Major | User completes the task but with significant difficulty or errors. Many users affected. | Fix in current cycle. High priority. |
| **2** | Minor | User notices the issue but can work around it. Causes mild frustration. | Fix when possible. Medium priority. |
| **1** | Cosmetic | User may not notice. Aesthetic or minor inconsistency. | Fix if time allows. Low priority. |

### Severity Assessment Criteria

For each issue, evaluate:
- **Impact:** How much does it affect task completion?
- **Frequency:** How many participants encountered it?
- **Persistence:** Does it occur once or every time the user performs the action?

| Frequency | 1 participant (of 5) | 2-3 participants | 4-5 participants |
|-----------|---------------------|-------------------|-------------------|
| High impact | Minor (2) | Major (3) | Critical (4) |
| Medium impact | Cosmetic (1) | Minor (2) | Major (3) |
| Low impact | Cosmetic (1) | Cosmetic (1) | Minor (2) |

---

## Heuristic Evaluation Connection

Usability testing findings often map to Nielsen's 10 heuristics. Tagging findings by heuristic helps identify systemic patterns.

| # | Heuristic | Common Test Observations |
|---|-----------|-------------------------|
| 1 | Visibility of system status | User unsure if action completed; missing loading indicators |
| 2 | Match between system and real world | User confused by jargon; mental model mismatch |
| 3 | User control and freedom | No undo; trapped in a flow with no exit |
| 4 | Consistency and standards | Same action looks different across pages |
| 5 | Error prevention | User easily makes mistakes; no confirmation for destructive actions |
| 6 | Recognition over recall | User must remember information from a previous screen |
| 7 | Flexibility and efficiency | No shortcuts for expert users; repetitive actions |
| 8 | Aesthetic and minimalist design | Cluttered screens; irrelevant information competes for attention |
| 9 | Help users recognize and recover from errors | Error messages are vague or blame the user |
| 10 | Help and documentation | User cannot find help; help content does not address their question |

---

## Metrics

### Primary Metrics

| Metric | Definition | How to Capture |
|--------|------------|---------------|
| **Task success rate** | % of participants who complete the task without assistance | Binary: success or failure per task per participant |
| **Time on task** | Duration from task start to completion | Timer from task read to task completion (or abandonment) |
| **Error rate** | Number of errors per task | Count wrong clicks, backtracking, incorrect entries |
| **Task-level satisfaction** | Self-reported ease after each task | Post-task rating (SEQ: Single Ease Question, 7-point scale) |

### Secondary Metrics

| Metric | Definition | How to Capture |
|--------|------------|---------------|
| **Clicks/taps to completion** | Number of interactions to finish a task | Screen recording analysis |
| **Lostness score** | How much unnecessary navigation occurred | (Unique pages visited - Optimal pages) / Optimal pages |
| **Assists** | Times the moderator had to help | Count and categorize assists |
| **SUS score** | Overall usability score | Post-session SUS questionnaire |

### Benchmarks

| Metric | Poor | Average | Good | Excellent |
|--------|------|---------|------|-----------|
| Task success | < 50% | 50-70% | 70-85% | > 85% |
| Time on task | > 2x optimal | 1.5-2x optimal | 1-1.5x optimal | Near optimal |
| Error rate | > 3 per task | 1-3 per task | 0-1 per task | 0 per task |
| SUS score | < 50 | 50-68 | 68-80 | > 80 |

---

## Sample Size Guidance

### The "5 Users" Rule

Nielsen's research suggests 5 participants uncover approximately 80% of usability issues for a given design. This applies to:
- Qualitative usability testing (finding issues)
- Moderated, task-based testing
- A single user group

**When to test more:**
- Multiple distinct user groups: 3-5 per group
- Quantitative benchmarking: 20+ for statistical reliability
- Comparing two designs (A/B): 20+ per condition
- High-stakes decisions: 8-12 for higher confidence

### Iterative Testing

Prefer 3 rounds of 5 users over 1 round of 15. Each round tests a revised design, catching new issues created by fixes. This produces better results for the same budget.

</research_method>

---

<research_method name="rapid_testing">

## Rapid Research Methods

Quick-turnaround testing methods for when full usability testing is too slow or too expensive.

### 5-Second Test

**Purpose:** Assess first impressions and visual hierarchy. Shows a design for 5 seconds, then asks what the participant remembers.

**Protocol:**
1. Show the screen/page for exactly 5 seconds
2. Hide it
3. Ask recall questions:
   - "What is this page about?"
   - "What do you remember seeing?"
   - "What would you do first on this page?"
   - "Who do you think this is for?"

**Success criteria:**
- 80%+ participants correctly identify the page purpose
- Primary CTA is mentioned by 60%+ participants
- No participant confuses the page purpose with a different product/feature

**When to use:**
- Testing landing page effectiveness
- Validating visual hierarchy (do users see the right thing first?)
- Comparing two design options for first-impression clarity

**Sample size:** 20-30 participants (quick, remote, unmoderated)

### First-Click Testing

**Purpose:** Validate whether users know where to start a task. Research shows that users who click correctly on the first click succeed 87% of the time; those who click wrong succeed only 46%.

**Protocol:**
1. Show the interface (screenshot or interactive prototype)
2. Present a task: "Where would you click to [goal]?"
3. Record the first click location
4. Measure: time to first click, click accuracy, click location heatmap

**Success criteria:**
- 70%+ participants click in the correct zone
- Average time to first click < 10 seconds
- No competing click zones with >20% of clicks

**Analysis:**
- Generate click heatmap (tool-dependent)
- Calculate success rate per task
- Identify "confusion zones" where clicks scatter

**When to use:**
- Validating navigation label clarity
- Testing whether a CTA is discoverable
- Comparing two layout options for task initiation

**Sample size:** 20-50 participants

### Tree Testing

**Purpose:** Validate information architecture without visual design influence. Participants navigate a text-only tree to find items.

**Protocol:**
1. Create a text-only hierarchy (no visual design, no descriptions — just labels)
2. Present tasks: "Where would you find [X]?"
3. Record: path taken, final destination, time, directness (did they go straight or backtrack?)

**Metrics:**
| Metric | Definition | Target |
|--------|-----------|--------|
| Success rate | % who found the correct location | >70% |
| Directness | % who navigated without backtracking | >50% |
| Time | Average seconds to complete | <30s for shallow items, <60s for deep |

**When to use:**
- Before building navigation UI — validate the underlying structure
- After card sorting — test whether the resulting categories work
- Comparing two IA proposals

**Sample size:** 30-50 participants

### Hallway Testing

**Purpose:** Ultra-quick feedback from anyone available. Even quicker than guerrilla testing — grab someone walking by and ask them one question.

**Best for:** Binary design decisions ("A or B?"), label clarity checks, icon recognition testing.

**Protocol:**
1. Have one question or one quick task ready
2. Ask the first person available (colleague from a different team, visitor, anyone)
3. Capture their response and immediate reaction
4. Repeat with 3-5 people

**Limitations:** Not representative; useful only for catching obvious issues. Never use hallway testing as the sole research input for a product decision.

</research_method>

---

<research_method name="research_ops">

## Research Operations

### Research Repository Patterns

Organize research outputs for cross-study analysis and institutional memory:

```
research/
  ├── studies/
  │     ├── 2026-Q1-onboarding-interviews/
  │     │     ├── brief.md
  │     │     ├── instruments.md
  │     │     ├── raw-data/
  │     │     ├── analysis.md
  │     │     └── report.md
  │     └── 2026-Q1-checkout-usability/
  │           └── ...
  ├── insights/
  │     ├── by-theme/
  │     │     ├── onboarding.md
  │     │     ├── navigation.md
  │     │     └── error-handling.md
  │     └── by-persona/
  │           ├── power-user.md
  │           └── casual-user.md
  ├── instruments/
  │     ├── reusable-screeners/
  │     └── validated-scales/
  └── meta/
        ├── research-log.md        (chronological list of all studies)
        └── question-backlog.md    (questions awaiting research)
```

### Insight Management

When insights accumulate across studies, track them systematically:

| Field | Description |
|-------|-------------|
| Insight ID | Unique identifier (e.g., INS-2026-015) |
| Statement | The insight in standard format |
| Source studies | Which studies contributed to this insight |
| Confidence | High/Medium/Low |
| Last validated | Date of most recent supporting evidence |
| Status | Active / Superseded / Archived |
| Connected insights | Related insights that reinforce or contradict |

### Cross-Study Analysis

When multiple studies exist on related topics:

1. **Triangulation check** — do different methods agree on the same insight?
2. **Longitudinal tracking** — have user attitudes or behaviors changed over time?
3. **Contradiction identification** — flag insights where newer data contradicts older findings
4. **Gap analysis** — identify research questions that have never been studied

</research_method>
