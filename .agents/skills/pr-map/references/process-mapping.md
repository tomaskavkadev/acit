# Process Mapping Reference

Practical reference for BPMN-style process mapping, ASCII swimlane diagrams, bottleneck identification, automation assessment, value stream mapping, and process improvement patterns.

---

## BPMN Notation Guide

Business Process Model and Notation (BPMN) provides a standardized visual language for describing processes. For ASCII-based mapping, use these simplified elements:

### Events

Events represent things that happen during a process. BPMN distinguishes three event positions:

| Symbol | Type | Position | Usage |
|--------|------|----------|-------|
| `(O)` | Start event | Beginning | The trigger that kicks off the process |
| `(X)` | End event | End | The process reaches a terminal state |
| `(!)` | Error event | Intermediate | An exception or failure occurs mid-process |
| `(T)` | Timer event | Intermediate | A time-based trigger or deadline mid-process |
| `(@)` | Message event | Intermediate | A message is sent or received between participants |
| `(S)` | Signal event | Intermediate | A broadcast signal (one-to-many notification) |

**Start events** can be:
- **None** `(O)` — manual trigger or unspecified
- **Timer** `(OT)` — process starts on schedule
- **Message** `(O@)` — process starts when message received
- **Signal** `(OS)` — process starts on broadcast signal

**End events** can be:
- **None** `(X)` — process simply ends
- **Error** `(X!)` — process ends due to error
- **Terminate** `(X#)` — all parallel paths immediately stop

### Activities

| Symbol | Meaning | Usage |
|--------|---------|-------|
| `[Action]` | Task | A single unit of work performed by one actor |
| `[[Subprocess]]` | Subprocess | A group of tasks that can be expanded |
| `[Action]*` | Loop task | A task that repeats until a condition is met |
| `[Action]+` | Multi-instance | A task that runs for each item in a collection |

**Task types** (annotate in step details):
- **User task** — performed by a human with system assistance
- **Service task** — performed automatically by a system
- **Manual task** — performed by a human without system assistance
- **Script task** — executed by a script engine

### Gateways (Decision Points)

| Symbol | Meaning | Usage | Behavior |
|--------|---------|-------|----------|
| `<X>` | Exclusive gateway | Exactly one path is taken (if/else) | Evaluates conditions in order; takes first true |
| `<+>` | Parallel gateway | All paths are taken simultaneously | Splits into parallel and synchronizes (fork/join) |
| `<O>` | Inclusive gateway | One or more paths may be taken | Evaluates all conditions; takes all that are true |
| `<E>` | Event-based gateway | Path depends on which event occurs first | Waits for events; takes the one that fires first |

**Gateway pairing rules:**
- Every split gateway should have a corresponding join gateway
- Exclusive splits rejoin at exclusive joins
- Parallel splits rejoin at parallel joins (all paths must complete)
- Mark the default path on exclusive gateways with `*`

### Connectors

| Symbol | Meaning | When to Use |
|--------|---------|-------------|
| `-->` | Sequence flow | Normal progression within a pool |
| `==>` | Message flow | Communication between pools (different organizations) |
| `...>` | Association | Links data objects or annotations to elements |
| `- ->` | Conditional flow | Flow that depends on a condition (label the condition) |

---

## Swimlane Diagrams in ASCII

Swimlanes show which actor (person, team, or system) performs each step. They make handoffs visible at a glance.

### Construction Rules

1. **One row per actor** — each actor gets a horizontal lane
2. **Left-to-right flow** — time progresses from left to right
3. **Vertical lines for handoffs** — when work moves between actors, draw a vertical connector
4. **Consistent column width** — align steps vertically when they happen at the same stage

### Swimlane Conventions

| Element | Convention | Example |
|---------|-----------|---------|
| **Actor lanes** | Label on the left; group related actors | `Developer`, `CI System`, `Reviewer` |
| **Handoff points** | Vertical arrow between lanes with label | `↓ PR submitted` |
| **SLA markers** | Annotate time constraints at handoffs | `[< 4hr SLA]` |
| **Pool boundaries** | Double line for organizational boundaries | `================` |
| **Subprocesses** | Double brackets with expand reference | `[[See: Deploy subprocess]]` |

### Basic Template

```
                  Stage 1        Stage 2        Stage 3        Stage 4
            +--------------+--------------+--------------+--------------+
 Requester  | (O) Submit   |              | Review resp  |              |
            |     req  ----+--\           |  <---+-------+--\           |
            +--------------+   \  --------+--------------+   \  --------+
 Approver   |              |    \--> Rev  |              |    \--> Done |
            |              |    [Review]--+--> <X> ------+-> [Notify]   |
            +--------------+--------------+  /    \      +--------------+
 System     |              |              | /approve\    | (X) Close    |
            |              |              | \reject/     |     ticket   |
            +--------------+--------------+--------------+--------------+
```

### Tips for Readable ASCII Diagrams

- Keep step labels short (2-3 words max inside brackets)
- Use `|` for lane boundaries, `+` for corners, `-` for horizontal lines
- Show decision outcomes on branches: label with `yes/no` or condition names
- If the process is long, split into multiple diagrams by phase rather than one massive diagram
- Number each step in the diagram so annotations can reference them: `[1.Submit]`, `[2.Review]`

### Multi-Path Example

When a gateway splits the flow:

```
            +--------------------------------------------------+
 Developer  | [1.Write code] --> [2.Run tests] --> <X> --------+--\
            |                                     / pass \     |   \
            +--------------------------------------------------+    \
 CI System  |                                     \ fail /---> [3.Fix] --> (back to 2)
            |                    [4.Deploy] <------/ pass      |
            +--------------------------------------------------+
 Reviewer   |                    [5.Review] --> <X> approve -> [6.Merge]
            |                                   \ reject / --> [7.Request changes] --> (back to 1)
            +--------------------------------------------------+
```

---

## Value Stream Mapping

Value stream mapping (VSM) provides a higher-level view than process maps, focusing on the flow of value from request to delivery.

### Current State Map

Document the process as-is, capturing:

```
┌─────────┐    ┌─────────┐    ┌─────────┐    ┌─────────┐
│ Step 1  │───>│ Step 2  │───>│ Step 3  │───>│ Step 4  │
│         │    │         │    │         │    │         │
│ PT: 30m │    │ PT: 2h  │    │ PT: 15m │    │ PT: 1h  │
│ LT: 2d  │    │ LT: 3d  │    │ LT: 1d  │    │ LT: 1d  │
│ %C&A:95%│    │ %C&A:70%│    │ %C&A:99%│    │ %C&A:85%│
└─────────┘    └─────────┘    └─────────┘    └─────────┘

PT = Process Time (actual work)
LT = Lead Time (total elapsed, including waits)
%C&A = % Complete and Accurate (quality entering this step)
```

### Future State Map

After identifying improvements, map the target state:

1. Remove non-value-adding steps (see TIMWOOD below)
2. Reduce lead time by eliminating waits
3. Improve %C&A by adding upstream quality checks
4. Add pull-based flow where possible (work pulled by next step, not pushed)

### Lead Time vs. Process Time

This distinction is the core insight of value stream mapping:

| Metric | Definition | Example |
|--------|------------|---------|
| **Process time** | Time spent actively working on the item | Developer spends 2 hours coding a feature |
| **Lead time** | Total time from request to delivery | Feature takes 5 days from ticket creation to production |
| **Wait time** | Lead time minus process time | 5 days - 2 hours = ~4.75 days of waiting |
| **Flow efficiency** | Process time / Lead time x 100% | 2h / 40h = 5% flow efficiency |

Target: flow efficiency above 15% is good; below 5% indicates severe bottlenecks.

### Waste Identification (TIMWOOD)

TIMWOOD categorizes seven types of waste. Apply to each step in the process:

| Waste Type | Description | Process Mapping Indicator | Example |
|------------|-------------|--------------------------|---------|
| **T**ransportation | Unnecessary movement of information | Data copied between systems manually | Copy-pasting from email to Jira |
| **I**nventory | Work items piling up between steps | Large queues or backlogs between steps | 50 PRs waiting for review |
| **M**otion | Unnecessary human effort | Context switching, searching for info | Developer checking 3 channels for updates |
| **W**aiting | Idle time between steps | Lead time >> process time | PR approved after 3 days, actual review = 15 min |
| **O**ver-processing | Doing more than required | Steps that add effort but no value | Generating reports nobody reads |
| **O**ver-production | Creating outputs nobody needs | Deliverables without consumers | Building features no customer requested |
| **D**efects | Errors requiring rework | Rework loops, rollbacks | 40% of deployments require hotfixes |

---

## RACI Matrix Template

For each process step, assign responsibilities:

| Step | Responsible | Accountable | Consulted | Informed |
|------|------------|-------------|-----------|----------|
| [Step 1] | [Who does the work] | [Who owns the outcome] | [Who provides input] | [Who is notified] |
| [Step 2] | ... | ... | ... | ... |

**Rules:**
- **R** (Responsible) — the person(s) who do the work. Can be multiple.
- **A** (Accountable) — the single person who owns the outcome. Exactly one per step.
- **C** (Consulted) — people whose input is sought before or during the step. Two-way communication.
- **I** (Informed) — people who are notified after the step completes. One-way communication.

**Common RACI problems:**
- No "A" for a step = nobody owns it (add one)
- Too many "R"s = unclear who actually does the work (clarify)
- "A" and "R" always the same person = potential bottleneck (consider delegation)
- No "C" or "I" = people surprised by outcomes (add stakeholders)

### RACI Quick Reference

```
┌──────────────┬──────┬──────┬──────┬──────┐
│ Step         │  R   │  A   │  C   │  I   │
├──────────────┼──────┼──────┼──────┼──────┤
│ Submit PR    │ Dev  │ Dev  │  —   │ Team │
│ Code review  │ Rev  │ Lead │ Dev  │  —   │
│ Approve      │ Lead │ Lead │ Rev  │ Dev  │
│ Deploy       │ CI   │ Lead │ Ops  │ Team │
│ Monitor      │ Ops  │ Ops  │ Dev  │ Lead │
└──────────────┴──────┴──────┴──────┴──────┘
```

---

## Process Metrics

### Core Metrics

| Metric | Formula | Target Range | Measurement Method |
|--------|---------|-------------|-------------------|
| **Cycle time** | End timestamp - Start timestamp | Depends on process | Track start/end per run |
| **Process time** | Sum of active work time per step | < 20% of cycle time | Time tracking per step |
| **Throughput** | Completed runs / Time period | Stable or increasing | Count completions per week |
| **Error rate** | Runs with rework / Total runs | < 5% | Track rework loops |
| **First-pass yield** | Runs without rework / Total runs | > 95% | Track successful first attempts |
| **Automation %** | Automated steps / Total steps | Increase over time | Count by step type |
| **Wait ratio** | (Cycle time - Process time) / Cycle time | < 80% | Derived from timing data |
| **Handoff count** | Number of actor transitions per run | Minimize | Count from process map |

### Metric Collection Template

```
Process: <name>
Measurement period: <start> to <end>
Sample size: <number of runs observed>

| Metric           | Value   | Previous | Trend    |
|------------------|---------|----------|----------|
| Avg cycle time   |         |          | ↑/↓/→   |
| Avg process time |         |          | ↑/↓/→   |
| Throughput       |         |          | ↑/↓/→   |
| Error rate       |         |          | ↑/↓/→   |
| Wait ratio       |         |          | ↑/↓/→   |
```

---

## Bottleneck Identification

Bottlenecks are points where flow is constrained, causing delays, errors, or waste. Identifying them requires looking at both the process map and the timing/volume data from the interview.

### Analysis Dimensions

| Dimension | What to Look For |
|-----------|-----------------|
| **Wait time** | Steps where work sits idle waiting for approval, input, or handoff |
| **Rework loops** | Steps that frequently require corrections or re-doing |
| **Manual toil** | Repetitive steps a human does that a system could handle |
| **Handoff friction** | Points where context is lost between actors or systems |
| **Decision bottleneck** | Approvals or decisions that block downstream work |
| **Information gaps** | Steps where actors lack data they need, causing delays |
| **Over-processing** | Steps that add more effort than the value they deliver |
| **Batch dependency** | Steps that wait to accumulate a batch before proceeding |

### Detection Patterns

#### Wait-Time Bottleneck
**Signal:** A step has a duration measured in days when the actual work takes minutes.
**Example:** "Approval takes 3 days" but the approver only spends 5 minutes reviewing.
**Root cause:** The work sits in a queue. The bottleneck is the queue, not the task.
**On the map:** Look for steps where duration >> effort. Mark with a wait indicator.

#### Handoff Bottleneck
**Signal:** Information is lost or reformatted when work passes between actors.
**Example:** Developer writes a summary, then PM re-enters the same data into a different tool.
**Root cause:** Actors use different tools or formats, forcing translation.
**On the map:** Look for vertical transitions between swimlanes, especially where tools change.

#### Decision Bottleneck
**Signal:** A gateway blocks all downstream work until one person decides.
**Example:** VP approval required before any deployment, but VP reviews in batches weekly.
**Root cause:** Authority is concentrated and the decision-maker has competing priorities.
**On the map:** Look for exclusive gateways where one lane holds up all others.

#### Rework Loop
**Signal:** A step frequently sends work back to a previous step.
**Example:** 40% of code reviews result in "request changes" cycling back to development.
**Root cause:** Quality issues upstream or unclear requirements.
**On the map:** Look for backward arrows, especially those that cross multiple stages.

#### Serial Constraint
**Signal:** Steps that could run in parallel are executed sequentially.
**Example:** Legal review, security review, and compliance review happen one after another.
**Root cause:** Process was designed when volume was lower, or coordination seems harder than serialization.
**On the map:** Look for long chains where no step depends on the previous step's output.

#### Volume Mismatch
**Signal:** A step handles 10x more items than it was designed for.
**Example:** A single analyst manually processes 200 reports/week that used to be 20.
**Root cause:** Process grew organically without scaling.
**On the map:** Annotate volume on each step; look for sudden multipliers.

### Quantifying Bottlenecks

When possible, estimate the impact:

```
Bottleneck: <name>
  Step:           Step N — <description>
  Wait time:      <how long work sits idle at this point>
  Frequency:      <how often this bottleneck activates, e.g., "80% of runs">
  Downstream:     <what gets blocked — list affected steps>
  Cost estimate:  <hours/week wasted, or qualitative: "blocks 3 teams">
```

---

## Automation Assessment Criteria

Not every inefficiency should be automated. Use these criteria to evaluate candidates.

### Good Automation Candidates

| Criterion | Why It Matters |
|-----------|---------------|
| **Rule-based** | The step follows clear, documented rules with few judgment calls |
| **Repetitive** | It runs frequently enough that manual effort adds up |
| **Stable** | The process doesn't change every week — automation ROI needs time to accumulate |
| **Data-driven** | Inputs and outputs are structured data, not unstructured conversations |
| **Error-prone** | Manual execution frequently introduces mistakes |
| **High-volume** | Each run is small, but the aggregate volume justifies tooling |

### Poor Automation Candidates

| Criterion | Why It's Risky |
|-----------|---------------|
| **Judgment-heavy** | Requires nuance, context, or relationship management |
| **Rarely triggered** | Runs so infrequently that automation cost never pays back |
| **Rapidly evolving** | The process changes often enough to break automation |
| **Exception-dominated** | The "happy path" is rare; most runs require human handling |
| **Political** | The step exists for governance/compliance reasons and removing it requires policy change |

### Automation Approaches

Match the bottleneck type to the right automation approach:

| Bottleneck Type | Automation Approach |
|-----------------|-------------------|
| **Wait time** | Notification/escalation automation, SLA alerts, auto-routing |
| **Handoff friction** | Integration between tools, shared data formats, APIs |
| **Manual toil** | Scripts, bots, scheduled jobs, template generation |
| **Decision bottleneck** | Auto-approve for low-risk items, delegation rules, pre-screening |
| **Rework loops** | Upstream validation, checklists, linting, pre-submission checks |
| **Serial constraint** | Parallel execution, async reviews, fan-out/fan-in patterns |
| **Information gaps** | Dashboard automation, context injection, data enrichment |

### ROI Quick Estimate

For each automation candidate, do a rough back-of-envelope calculation:

```
Time saved per run:     <minutes saved>
Runs per month:         <frequency>
Monthly savings:        <time saved x runs>
Implementation effort:  <estimated hours to build>
Payback period:         <effort / monthly savings>
```

A quick win has a payback period under 1 month. A strategic win has payback under 6 months but requires more investment. Anything beyond 6 months should be scrutinized carefully.

---

## Process Improvement Patterns (ESAI)

Before jumping to automation, apply improvements in this order:

### 1. Eliminate

**Question:** Can we remove this step entirely?

- Does the step add value from the customer's perspective?
- Would anyone notice if we stopped doing it?
- Is the step a legacy artifact from a previous process design?
- Is the output consumed by anyone?

If a step adds no value, eliminate it. This is the cheapest improvement.

### 2. Simplify

**Question:** Can we make this step simpler without technology?

- Can we reduce the number of fields in a form?
- Can we eliminate an approval layer?
- Can we standardize the input format?
- Can we provide a template or checklist?

Simplification reduces effort and errors without automation cost.

### 3. Automate

**Question:** Can technology handle this step?

- Is the step rule-based and repetitive?
- Can inputs and outputs be structured?
- Is the step stable enough for automation ROI?

Apply automation criteria from the section above.

### 4. Integrate

**Question:** Can we combine this step with another?

- Are two steps in different swimlanes doing similar work?
- Can data flow directly between systems without human intermediary?
- Can a handoff be eliminated by giving one actor access to both tools?

Integration reduces handoffs and context loss.

### ESAI Priority Matrix

```
┌──────────────┬─────────┬────────────┬──────────────┐
│ Improvement  │ Cost    │ Time to    │ Risk         │
│ Type         │         │ implement  │              │
├──────────────┼─────────┼────────────┼──────────────┤
│ Eliminate    │ Zero    │ Immediate  │ Low          │
│ Simplify     │ Low     │ Days       │ Low          │
│ Automate     │ Medium  │ Weeks      │ Medium       │
│ Integrate    │ High    │ Weeks-Months│ Medium-High │
└──────────────┴─────────┴────────────┴──────────────┘
```

---

## Process Complexity Indicators

Use these to calibrate how detailed the mapping needs to be:

| Indicator | Low Complexity | High Complexity |
|-----------|---------------|-----------------|
| **Actors** | 1-2 people/teams | 5+ people/teams |
| **Steps** | Under 10 | 20+ |
| **Decision points** | 0-1 | 3+ |
| **Exception paths** | Rare | Common (>20% of runs) |
| **Tool variety** | 1-2 tools | 5+ tools |
| **Cross-team handoffs** | 0-1 | 3+ |

For high-complexity processes, consider breaking the map into sub-processes (each mapped as its own swimlane diagram) rather than one monolithic diagram.

---

## Interview Question Dimensions

Select 5-8 dimensions most relevant to the process being mapped:

| Dimension | Example Questions |
|-----------|------------------|
| **Trigger** | What event starts this process? How often does it run? |
| **Actors** | Who is involved? What are their roles? |
| **Steps** | Walk me through the process step by step. What happens first? |
| **Handoffs** | Where does work pass from one person/team to another? |
| **Decisions** | Where are the decision points? What criteria determine the path? |
| **Tools** | What systems, tools, or documents are used at each step? |
| **Timing** | How long does each step take? Where do things wait? |
| **Exceptions** | What goes wrong? How are errors or edge cases handled? |
| **Volume** | How many times per day/week/month does this process run? |
| **Pain points** | What frustrates the people involved? Where do things break down? |

### Bottleneck Severity Scale

| Severity | Meaning |
|----------|---------|
| **Critical** | Blocks the entire process; causes failures or major delays |
| **High** | Significant time waste or quality impact; affects most runs |
| **Medium** | Noticeable inefficiency; affects some runs or adds friction |
| **Low** | Minor annoyance; optimization opportunity rather than problem |

### Effort/Impact Quadrant

```
                    HIGH IMPACT
                        |
     Quick Wins         |    Strategic Wins
     (Do first)         |    (Plan & invest)
                        |
  LOW EFFORT -----------+----------- HIGH EFFORT
                        |
     Fill-ins           |    Reconsider
     (Do if easy)       |    (Probably skip)
                        |
                    LOW IMPACT
```
