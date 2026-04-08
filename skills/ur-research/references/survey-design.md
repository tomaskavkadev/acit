# Survey Design Reference

<research_method name="survey_design">

## Question Types

### Likert Scale

Measures agreement, satisfaction, or frequency on a symmetric scale. Use odd-numbered scales (5 or 7 point) to provide a neutral midpoint.

**5-point agreement scale:**
1. Strongly disagree
2. Disagree
3. Neither agree nor disagree
4. Agree
5. Strongly agree

**7-point frequency scale:**
1. Never
2. Rarely
3. Occasionally
4. Sometimes
5. Frequently
6. Usually
7. Always

**Rules:**
- Use consistent scale direction throughout the survey (low-to-high or high-to-low, not mixed)
- Label all points, not just endpoints — unlabeled midpoints reduce reliability
- Avoid double-barreled items: "The product is fast and reliable" (which one?)
- Include reverse-coded items to detect acquiescence bias (e.g., "I find the interface confusing" alongside "I find the interface intuitive")

### Net Promoter Score (NPS)

Single-question loyalty metric: "How likely are you to recommend [X] to a friend or colleague?"

- Scale: 0-10
- Scoring: Promoters (9-10) - Detractors (0-6) = NPS (-100 to +100)
- Passives (7-8) are excluded from the calculation
- Always follow with an open-ended "Why did you give that score?" for qualitative context

### Open-Ended Questions

Free-text responses for qualitative depth within a quantitative instrument.

**When to use:**
- After a scaled question to capture "why"
- For suggestions and feature requests
- When response categories are unknown

**Rules:**
- Limit to 2-3 per survey — open-ended questions increase dropout
- Place after the related closed question, not before (the closed question primes the topic)
- Provide a text box size that signals expected response length (one line vs. paragraph)

### Matrix Questions

Multiple items rated on the same scale, displayed in a grid format.

**When to use:**
- Rating multiple attributes on the same dimension (satisfaction with features A, B, C)
- Comparing items directly

**Rules:**
- Maximum 7 rows per matrix — larger matrices cause straightlining (same answer for every row)
- Randomize row order across respondents to prevent order effects
- Do not combine different scale types in one matrix
- On mobile, matrices often break — consider individual questions instead

### Multiple Choice

Select one or more options from a predefined list.

**Rules:**
- Options must be mutually exclusive (single select) or clearly allow multi-select
- Always include "Other (please specify)" when the list may not be exhaustive
- Randomize option order to prevent primacy bias (first option selected more often)
- Limit to 7 options maximum — longer lists cause satisficing

### Ranking Questions

Participants order items by preference or importance.

**Rules:**
- Maximum 5-7 items to rank — cognitive load increases sharply beyond this
- Forced ranking (must rank all) vs. top-N ranking (pick your top 3) — top-N is less burdensome
- Consider whether ranking adds value over a simple rating — often it does not

---

## Survey Flow Design

### Optimal Structure

```
1. Screener (if needed)
   - 1-2 qualification questions
   - Disqualify ineligible respondents early (save their time and your data quality)

2. Introduction
   - Purpose statement (no hypothesis)
   - Estimated completion time
   - Anonymity/confidentiality statement

3. Warm-Up Questions
   - Easy, factual, non-threatening (demographics or usage frequency)
   - Build confidence in the survey format

4. Core Questions
   - Organized by topic, not by question type
   - Move from general to specific within each topic
   - Place most important questions in the first third (dropout increases over time)

5. Sensitive Questions
   - Place after engagement is established
   - Demographics, income, controversial topics go here
   - Always provide "Prefer not to answer" option

6. Closing
   - Open-ended feedback: "Is there anything else you'd like to share?"
   - Thank you message
   - Next steps (if applicable)
```

### Flow Rules

- **Progressive disclosure:** Start broad, narrow to specifics
- **Topic grouping:** Keep related questions together; topic switches increase cognitive load
- **Skip logic:** Route respondents past irrelevant sections based on prior answers
- **Piping:** Reference prior answers in later questions ("You mentioned using [X]. How satisfied are you with it?")
- **Page breaks:** Group 3-5 questions per page; show progress indicator
- **Estimated time:** 5-10 minutes for general surveys; 10-15 for specialized; over 15 minutes causes significant dropout

---

## Response Bias Mitigation

| Bias | Description | Mitigation |
|------|-------------|------------|
| **Acquiescence** | Tendency to agree with statements | Include reverse-coded items; use behavioral questions instead of opinion statements |
| **Social desirability** | Reporting socially acceptable answers | Emphasize anonymity; use indirect phrasing; normalize the "undesirable" behavior |
| **Primacy/Recency** | Selecting first or last option more often | Randomize option order across respondents |
| **Central tendency** | Avoiding extreme scale points | Use labeled endpoints with clear behavioral anchors |
| **Straightlining** | Same answer for every matrix row | Limit matrix size; include attention checks; randomize row order |
| **Satisficing** | Choosing "good enough" answers without thinking | Keep the survey short; place important questions early; use engagement checks |
| **Non-response** | Certain groups systematically skip the survey | Track response rates by segment; adjust recruitment to fill gaps |

### Attention Checks

Insert 1-2 attention checks in longer surveys:

- Instructed response: "Please select 'Strongly agree' for this question."
- Content trap: Include a statement that contradicts an earlier answer
- Open-ended trap: "Please type the word 'blue' in the box below."

Flag respondents who fail attention checks. Decide before data collection whether to exclude them.

---

## Sample Size Calculations

### Quick Reference

| Confidence Level | Margin of Error | Required Sample (50% response distribution) |
|-----------------|----------------|---------------------------------------------|
| 95% | +/- 10% | 96 |
| 95% | +/- 5% | 384 |
| 95% | +/- 3% | 1,067 |
| 99% | +/- 5% | 663 |

### Practical Guidelines

- **Minimum viable:** 30 responses per segment for basic analysis
- **Comparative analysis:** 100+ per group for meaningful comparisons between segments
- **Factor analysis / regression:** 5-10 responses per variable (e.g., 20-item survey needs 100-200 responses)
- **Account for dropout:** Recruit 30-50% more than needed (survey dropout rates range 10-40%)

### Formula

```
n = (Z^2 * p * (1-p)) / E^2

Where:
  n = required sample size
  Z = Z-score (1.96 for 95% confidence, 2.576 for 99%)
  p = expected proportion (use 0.5 if unknown — maximum variance)
  E = margin of error (e.g., 0.05 for +/- 5%)
```

---

## Pilot Testing

### Purpose

Test the survey instrument before full deployment. A pilot catches:
- Ambiguous questions participants interpret differently
- Missing response options
- Technical issues (skip logic, mobile rendering)
- Duration estimate accuracy
- Questions that produce zero variance (everyone picks the same answer)

### Protocol

1. Recruit 5-10 participants from the target population
2. Have them complete the survey with think-aloud commentary (or follow up with a brief interview)
3. Track completion time, dropout points, and questions that cause confusion
4. Review response distributions — questions with 90%+ same response need revision
5. Revise and re-pilot if changes are substantial

---

## Validated Scales

### System Usability Scale (SUS)

- **Purpose:** Overall usability assessment
- **Format:** 10 items, 5-point Likert (Strongly disagree to Strongly agree)
- **Scoring:** Complex scoring formula; result is 0-100. Average SUS score is 68; above 80.3 is "A" grade.
- **When to use:** After participants have used a product or prototype
- **Source:** Brooke, J. (1996). "SUS: A quick and dirty usability scale."

### Customer Satisfaction Score (CSAT)

- **Purpose:** Measure satisfaction with a specific interaction, product, or service
- **Format:** Single question: "How satisfied are you with [X]?" on a 1-5 scale
- **Scoring:** % of respondents selecting 4 (Satisfied) or 5 (Very Satisfied)
- **When to use:** Immediately after an experience (transaction, support interaction)

### Customer Effort Score (CES)

- **Purpose:** Measure ease of completing a task or resolving an issue
- **Format:** Single question: "[Company] made it easy for me to [handle my issue]." on a 1-7 scale
- **Scoring:** Average score. Lower effort correlates with higher loyalty.
- **When to use:** After task completion, support interaction, or onboarding

### Net Promoter Score (NPS)

- **Purpose:** Measure loyalty and likelihood to recommend
- **Format:** "How likely are you to recommend [X] to a friend or colleague?" on 0-10 scale
- **Scoring:** % Promoters (9-10) minus % Detractors (0-6). Range: -100 to +100.
- **Benchmarks vary by industry.** B2B SaaS average: 30-40. Consumer tech: 40-50.

---

## Question Writing Rules

### Do

- Use simple, everyday language (8th-grade reading level)
- Ask about one thing per question
- Provide balanced scale options (equal positive and negative points)
- Define ambiguous terms ("recently" means what? Specify: "in the last 30 days")
- Test every question with the "So what?" test — if the answer does not inform a decision, remove it

### Don't

- Use double negatives ("How much do you not disagree?")
- Use jargon or acronyms without defining them
- Assume knowledge ("How satisfied are you with our new feature?" — they may not know about it)
- Use absolute terms ("always," "never," "every") — they create false dichotomies
- Ask two things in one question ("Is the product fast and reliable?")
- Use leading phrasing ("Don't you agree that...?", "How much did you enjoy...?")
- Front-load with company branding that triggers social desirability

### Question Review Checklist

For each question, verify:

- [ ] Single topic (no double-barrel)
- [ ] Neutral phrasing (no leading words)
- [ ] All respondents can answer it (no assumed experience)
- [ ] Response options are exhaustive and mutually exclusive
- [ ] The answer directly informs a research question or decision
- [ ] Reading level is appropriate for the audience
- [ ] No jargon or undefined acronyms

</research_method>

---

<edge_cases>

## Survey Edge Cases

| Scenario | Detection | Response |
|----------|-----------|----------|
| Very small target population (<30 people) | Known during research brief | Switch to interviews or mixed method; survey data will not be statistically meaningful |
| Mobile-only respondents | Target audience is mobile-primary | Avoid matrix questions; use single-column layout; keep under 5 minutes |
| International/multilingual audience | Multiple languages needed | Design for translation: avoid idioms, culturally specific references, and humor |
| Sensitive topics (health, finance, politics) | Topic identified in research brief | Add "Prefer not to answer" to every question; emphasize anonymity; place sensitive items late in survey |
| High expected dropout (>40%) | Survey length >15 min or low-motivation audience | Front-load critical questions; provide save-and-resume; shorten to essentials |
| Low literacy audience | Known from participant profile | Use visual scales (smiley faces), simpler language, audio option if possible |

</edge_cases>
