# Synthesis Methods Reference

<research_method name="affinity_diagramming">

## Affinity Diagramming

### What It Is

A bottom-up clustering technique that groups individual observations into themes. Start with raw data points, cluster by similarity, and label the clusters. The structure emerges from the data, not from predetermined categories.

### Process

1. **Extract observations** — one observation per note (physical sticky note or digital equivalent). Each note contains a single data point: a quote, behavior, or observation from one participant.
2. **Spread all notes** — lay them out without structure. Do not pre-sort.
3. **Cluster by similarity** — group notes that seem related. Move silently if working in a team (reduces groupthink). Do not force notes into groups — leave orphans aside.
4. **Label clusters** — write a descriptive label for each group. The label should capture the theme, not just list the contents.
5. **Build hierarchy** — group clusters into higher-level themes. Typical hierarchy: observations (50-200) → patterns (15-30) → themes (5-10) → insights (3-5).
6. **Review and refine** — check for clusters that are too broad (split them) or too narrow (merge or demote to sub-theme).

### Rules

- One observation per note — compound notes create ambiguous groupings
- Use participant quotes where possible — they carry more weight than researcher paraphrases
- Tag each note with participant ID — enables tracking how many participants contributed to a theme
- A theme supported by only 1 participant is an outlier, not a pattern (note it, do not promote it)
- The hierarchy is the analysis — the labels you write ARE the findings

</research_method>

---

<research_method name="thematic_coding">

## Thematic Coding

### What It Is

A systematic method for categorizing qualitative data. Codes are tags applied to segments of data (quotes, observations, notes) that label what the segment is about. Coding transforms raw data into structured, analyzable categories.

### Codebook Structure

| Field | Description | Example |
|-------|-------------|---------|
| **Code** | Short label | `TRUST_CONCERN` |
| **Definition** | What the code means | Participant expresses doubt about data security or privacy |
| **When to apply** | Inclusion criteria | Any mention of worry about personal data, hacking, or unauthorized access |
| **When NOT to apply** | Exclusion criteria | General dissatisfaction not related to trust or security |
| **Example** | Verbatim data excerpt | "I'm not sure I'd put my credit card info in there" |

### Coding Approaches

**Deductive coding** — start with codes derived from the research questions. Apply them to the data. Good when you know what you are looking for.

**Inductive coding** — let codes emerge from the data. Read through data, create codes as patterns appear. Good for exploratory research.

**Hybrid** — start with deductive codes from the research questions, then add inductive codes as unexpected patterns emerge. This is the recommended default for most user research.

### Coding Process

1. **First pass (open coding):** Read all data. Apply deductive codes. Create new codes for patterns that do not fit existing codes.
2. **Second pass (axial coding):** Review codes for overlap, split ambiguous codes, merge near-duplicates. Group codes into categories.
3. **Third pass (selective coding):** Identify the core themes. Map relationships between categories. This pass produces the story the data tells.

### Inter-Coder Reliability

If multiple people code the data:
- Code a 10% sample independently
- Compare codes and discuss disagreements
- Calculate agreement rate (target: 80%+)
- Refine codebook definitions based on disagreements
- Re-code the full dataset with the refined codebook

</research_method>

---

<research_method name="persona_creation">

## Persona Creation Template

### What a Persona Is

A research-backed archetype representing a user segment. A good persona is a design tool, not a marketing profile. It captures behaviors, goals, and pain points — not demographics alone.

### Template

```markdown
## Persona: [Name]

**Archetype:** [1-sentence role description]

### Demographics
- Role/title:
- Experience level:
- Technical proficiency:
- Relevant context: [industry, company size, etc.]

### Behaviors
- [Observed behavior pattern 1] — supported by P01, P04, P07
- [Observed behavior pattern 2] — supported by P02, P05, P08
- [Observed behavior pattern 3] — supported by P03, P06

### Goals
- Primary: [What they are trying to achieve]
- Secondary: [Supporting goals]

### Pain Points
- [Pain point 1] — severity: High/Medium/Low
  Evidence: "[Participant quote]" (P03)
- [Pain point 2] — severity: High/Medium/Low
  Evidence: "[Participant quote]" (P07)

### Current Workarounds
- [How they solve the problem today without the product]

### Decision Criteria
- [What matters when choosing a solution: price, speed, reliability, etc.]

### Key Quotes
- "[Quote that captures their essence]" — P01
- "[Quote that reveals a core pain point]" — P05
```

### Persona Quality Checklist

- [ ] Based on research data, not assumptions (every behavior cites participant IDs)
- [ ] Represents a segment, not an individual participant
- [ ] Focuses on behaviors and goals, not just demographics
- [ ] Pain points are ranked by severity with evidence
- [ ] Includes current workarounds (shows the baseline to beat)
- [ ] Actionable: a designer can make decisions based on this persona

</research_method>

---

<research_method name="jtbd">

## Jobs-to-Be-Done (JTBD) Framework

### Core Concept

People do not buy products — they hire them to do a job. A "job" is the progress a person is trying to make in a given circumstance. Understanding the job reveals what to build.

### Job Statement Format

```
When [situation/context],
I want to [motivation/goal],
so I can [expected outcome].
```

**Example:**
```
When I'm preparing for a client presentation on short notice,
I want to quickly find and organize relevant data points,
so I can appear well-prepared and win the client's confidence.
```

### JTBD Analysis Template

```markdown
## Job: [Short job name]

### Job Statement
When [situation], I want to [motivation], so I can [outcome].

### Context
- Trigger: [What event or situation initiates the job]
- Frequency: [How often this job arises]
- Urgency: [How time-sensitive the job is]

### Current Solutions
| Solution | Satisfaction | Limitations |
|----------|------------|-------------|
| [Current tool/method 1] | Low/Med/High | [What's missing] |
| [Current tool/method 2] | Low/Med/High | [What's missing] |

### Desired Outcomes (ranked by importance)
1. Minimize the time it takes to [outcome]
2. Reduce the likelihood of [negative outcome]
3. Increase the ability to [positive outcome]

### Underserved Outcomes
[Outcomes ranked high in importance but low in current satisfaction — these are opportunities]

### Evidence
- Participants who described this job: P01, P03, P06, P09
- Key quotes:
  - "[quote]" — P03
  - "[quote]" — P09
```

### Identifying Jobs from Interview Data

Listen for:
- "I was trying to..." — reveals the job
- "The problem is..." — reveals obstacles
- "I wish I could..." — reveals desired outcomes
- "I ended up..." — reveals current workarounds (the competitor)
- "That's when I decided to..." — reveals switching triggers

</research_method>

---

<research_method name="journey_mapping">

## Journey Mapping

### What It Is

A visual representation of a user's experience over time as they try to accomplish a goal. Maps actions, thoughts, emotions, pain points, and opportunities across defined stages.

### Journey Map Template

```markdown
## Journey Map: [User type] — [Goal]

### Stages

| | Stage 1: [Name] | Stage 2: [Name] | Stage 3: [Name] | Stage 4: [Name] | Stage 5: [Name] |
|---|---|---|---|---|---|
| **Actions** | What they do | | | | |
| **Touchpoints** | Where/how they interact | | | | |
| **Thoughts** | What they're thinking | | | | |
| **Emotions** | How they feel (😊→😐→😤) | | | | |
| **Pain Points** | What frustrates them | | | | |
| **Opportunities** | How to improve this stage | | | | |
```

### Journey Map Quality Criteria

- [ ] Based on research data (participant citations at each stage)
- [ ] Stages reflect the user's perspective, not the business process
- [ ] Emotions are grounded in observed reactions, not assumed
- [ ] Pain points are specific and actionable
- [ ] Opportunities connect to pain points (not random feature ideas)
- [ ] Covers the full experience, including before and after product interaction

### Common Journey Types

| Type | Scope | Best For |
|------|-------|----------|
| **Current state** | How things work today | Identifying pain points and improvement opportunities |
| **Future state** | How things should work | Aligning team on the target experience |
| **Day-in-the-life** | Full context of the user's day | Understanding where the product fits in broader workflow |
| **Service blueprint** | Frontend + backend processes | Identifying backstage failures that cause frontend problems |

</research_method>

---

<research_method name="insight_extraction">

## Insight Extraction

### What an Insight Is

An insight is not an observation. An observation is what you saw. An insight is the underlying truth that explains what you saw and implies what to do about it.

| Level | Example |
|-------|---------|
| **Observation** | 4 of 6 participants did not find the export button. |
| **Pattern** | Users look for export functionality in the toolbar, not the menu. |
| **Insight** | Users expect data manipulation actions to live where they interact with data, not in global navigation. Actions should be contextual. |

### From Data to Insight Pipeline

```
Raw data → Codes → Patterns → Themes → Insights → Recommendations
```

1. **Raw data:** Individual quotes, observations, metrics
2. **Codes:** Labels applied to data segments
3. **Patterns:** Recurring codes across participants (frequency + consistency)
4. **Themes:** Named groupings of related patterns
5. **Insights:** The "why" behind the themes — the underlying truth
6. **Recommendations:** What to do, prioritized by impact and confidence

### Insight Quality Test

An insight is strong if it:
- [ ] Explains behavior, not just describes it
- [ ] Is supported by evidence from multiple participants
- [ ] Is actionable — it implies a design or product direction
- [ ] Is non-obvious — the team did not already know this
- [ ] Is specific — it applies to a defined user segment or context

### Insight Statement Format

```
[User segment] [behavior/need] because [underlying reason].
This means we should [implication/recommendation].
Confidence: High/Medium/Low — based on [evidence summary].
```

**Example:**
```
New users abandon the onboarding wizard at step 3 because the required
information (API key) isn't available to them at that moment in their setup process.
This means we should allow skipping step 3 and returning to it later, or
provide the API key inline during onboarding.
Confidence: High — 5 of 7 participants encountered this; 3 verbalized the exact blocker.
```

---

## Confidence Levels

Assign confidence to every finding. This prevents over-indexing on weak signals.

| Level | Criteria | How to Report |
|-------|----------|---------------|
| **High** | Pattern observed in 60%+ of participants; consistent across segments; supported by multiple data types (quotes + behavior + metrics) | State as a finding. Recommend action. |
| **Medium** | Pattern observed in 30-60% of participants; or strong signal from one data type but not corroborated | State as a finding with caveats. Recommend further investigation or cautious action. |
| **Low** | Pattern observed in < 30% of participants; or single data type only; or contradicted by other data | Report as a signal worth monitoring. Do not recommend major action. |

---

## Reporting Formats

### Executive Summary (1 page)

For stakeholders who need the headlines:
- Research question (1 sentence)
- Method and sample (1-2 sentences)
- Top 3-5 findings (bullet points with confidence levels)
- Key recommendation (1-2 sentences)
- What to do next (1-2 sentences)

### Full Research Report

```markdown
## [Research Title]

### 1. Executive Summary
[See above]

### 2. Research Objectives
- Primary question:
- Secondary questions:
- Decision this research informs:

### 3. Methodology
- Method: [interviews / survey / usability / card sort]
- Participants: [N participants, recruitment criteria]
- Duration: [dates, session length]
- Analysis method: [thematic coding / affinity mapping / statistical]

### 4. Key Findings
#### Finding 1: [Title]
- **Insight:** [insight statement]
- **Evidence:** [supporting data — quotes, metrics, observation counts]
- **Confidence:** High/Medium/Low
- **Implication:** [what this means for the product/design]

[Repeat for each finding]

### 5. Artifacts
[Personas, JTBD statements, journey maps — as applicable]

### 6. Recommendations
| Priority | Recommendation | Based on Finding | Confidence |
|----------|---------------|-----------------|------------|
| 1 | [action] | Finding N | High |
| 2 | [action] | Finding N | Medium |

### 7. Limitations
- [Sample size, recruitment bias, method limitations]
- [What the research cannot tell us]

### 8. Appendix
- Participant demographics summary
- Full codebook
- Instrument used
- Raw data summary (anonymized)
```

### Findings Presentation (for team workshops)

- One finding per slide/section
- Lead with the insight, then show the evidence
- Use participant quotes liberally — they are more persuasive than researcher summaries
- Include video/audio clips if available and consented
- End with "What should we do?" not "What did we find?"

</research_method>

---

<research_method name="longitudinal_synthesis">

## Longitudinal Research Synthesis

### Synthesizing Diary Study Data

Diary studies produce data over time, requiring time-aware synthesis methods:

**Step 1: Entry-level coding**
- Apply standard thematic codes to each diary entry
- Add temporal codes: early/middle/late in study, day-of-week, time-of-day

**Step 2: Participant timelines**
- Create a per-participant timeline showing coded entries over the study period
- Identify individual patterns: increasing/decreasing frequency, recurring contexts, emotional arcs

**Step 3: Cross-participant temporal patterns**
- Overlay participant timelines to find shared temporal patterns
- Look for: common early struggles, adaptation patterns, plateau effects, sustained pain points

**Step 4: Change detection**
- Track how attitudes, behaviors, or satisfaction metrics change over the study period
- Report as: "In week 1, X% reported difficulty; by week 3, X% had adapted"

### Insight Decay and Refresh

Research insights are not permanent. Track validity over time:

| Insight Age | Action |
|------------|--------|
| 0-6 months | Active — use confidently |
| 6-12 months | Monitor — look for disconfirming signals |
| 12-24 months | Validate — run a lightweight check (survey, 5-second test) |
| 24+ months | Stale — do not use without fresh validation |

Exceptions: foundational behavioral insights (e.g., "users scan in F-pattern") decay much slower than product-specific findings.

</research_method>
