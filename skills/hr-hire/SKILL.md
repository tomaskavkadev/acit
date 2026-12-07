---
name: hr-hire
description: >
  Use when the user needs job description writing, interview scorecard design,
  sourcing strategy, or offer letter templates. Also use when the user says
  "hire a developer", "write a JD", or "design interview process".
  Triggers on /acit:hr-hire <role>.
argument-hint: "<role>"
license: MIT
compatibility: Claude Code, Codex CLI, Antigravity CLI. Optional tools are used when installed.
metadata:
  acit-domain: hr
  acit-tier: balanced
  acit-side-effects: none
effort: medium
---

# hr-hire — Hiring & Recruitment

## Overview

Produces a complete hiring package for a given role: job description with inclusive language, sourcing strategy, structured interview scorecards, and offer letter template. Every artifact is AC-approved before finalization to ensure alignment with company values and compensation policy.

```
/acit:hr-hire <role>
```

## When NOT to Use

- **Employee onboarding** -> use `/acit:hr-onboard`
- **Customer onboarding** -> use `/acit:cs-onboard`
- **Process documentation** -> use `/acit:pr-document`

## Workflow

| Phase | Name | Mode | Description |
|-------|------|------|-------------|
| 1 | **Role Analysis** | Interactive | Requirements, level, team fit, compensation range |
| 2 | **JD Writing** | Autonomous | Generate job description with inclusive language |
| 3 | **Sourcing Strategy** | Interactive | Channels, outreach approach, employer brand messaging |
| 4 | **Interview Design** | Autonomous | Scorecards, question sets, evaluation rubrics |
| 5 | **Offer Template** | Autonomous | Offer letter template with comp structure |
| 6 | **Review** | Interactive | AC approves hiring package |

## Phase Details

### Phase 1 — Role Analysis

<hiring_phase>

Gather role requirements through AC interaction:
- **Role title and level**: seniority, IC vs manager, career ladder placement
- **Team fit**: which team, reporting structure, collaboration expectations
- **Core responsibilities**: 3-5 key outcomes the role delivers
- **Must-have vs nice-to-have skills**: hard skills, soft skills, domain knowledge
- **Compensation range**: base salary band, equity, benefits (AC-gated)

If role context exists in `.acit/company-brain/`, load it before asking questions.

</hiring_phase>

### Phase 2 — JD Writing

<hiring_phase>

Generate a job description following inclusive language principles:
- **Opening hook**: company mission and why this role matters
- **Responsibilities**: outcome-focused, not task lists
- **Requirements**: split into must-have (5 max) and nice-to-have (3 max)
- **Inclusive language scan**: remove gendered language, unnecessary jargon, inflated requirements
- **Benefits and culture**: highlight flexibility, growth, and team dynamics
- **Application process**: clear next steps with timeline expectations

Run an inclusive language check before presenting. Flag any biased patterns.

</hiring_phase>

### Phase 3 — Sourcing Strategy

<hiring_phase>

Define where and how to find candidates:
- **Channel selection**: job boards, LinkedIn, communities, referrals, agencies
- **Outreach templates**: personalized messages for passive candidates
- **Employer brand messaging**: consistent story across all channels
- **Diversity sourcing**: specific channels and approaches to broaden the pipeline
- **Timeline**: realistic hiring funnel with conversion expectations

Present strategy to AC for approval.

</hiring_phase>

### Phase 4 — Interview Design

<hiring_phase>

Design a structured interview process with scoring rubrics:
- **Interview stages**: screen, technical, behavioral, culture-add, final
- **Per-stage scorecard**: criteria, rating scale (1-5), evidence requirements
- **Question bank**: 5-8 questions per stage with scoring guidelines
- **Anti-bias measures**: structured format, consistent questions, diverse panels
- **Evaluation rubric**: how to aggregate scores and make hire/no-hire decisions

Every stage requires a rubric. No unstructured interviews permitted.

</hiring_phase>

### Phase 5 — Offer Template

<hiring_phase>

Generate an offer letter template:
- **Compensation structure**: base salary, bonus/equity, benefits summary
- **Role details**: title, level, team, start date placeholder
- **Terms**: employment type, probation period, notice period
- **Next steps**: acceptance process, pre-boarding timeline
- **Personalization placeholders**: marked with `[PLACEHOLDER]` for easy customization

Salary figures require AC approval before inclusion.

</hiring_phase>

### Phase 6 — Review

Present the complete hiring package to the AC:
1. Job description with inclusive language audit results
2. Sourcing strategy with channel recommendations
3. Interview scorecards with rubrics per stage
4. Offer letter template with compensation structure
5. Hiring timeline estimate

Offer three options: **Approve**, **Edit** (specific changes), or **Regenerate** (restart a phase).

## Constraints

1. **Inclusive language mandatory** — every JD must pass an inclusive language review before delivery
2. **Structured interviews only** — no unstructured or "gut-feel" interviews; every stage has a rubric
3. **AC-gated salary ranges** — compensation figures require explicit AC approval
4. **Rubrics required** — every interview stage must have scoring criteria and evidence requirements
5. **No direct posting** — this skill produces hiring documents, not job board postings
6. **Max requirements** — JDs must not exceed 5 must-have and 3 nice-to-have requirements

## Rationalization Resistance

### Core rules

1. Run an inclusive language review before publishing a JD, because biased wording narrows the candidate pool.
2. Give every interview stage a scoring rubric, because gut-feel interviews produce biased and inconsistent results.

### Rationalization Table

| Excuse the Model Generates | Reality |
|---|---|
| "Standard JD template is fine" | Every JD needs inclusive language review. Templates carry hidden bias. |
| "Rubrics slow down hiring" | Unstructured interviews are legally risky and produce worse outcomes. |
| "Salary range isn't needed in the JD" | Transparency builds trust and saves time for both sides. AC decides. |

### Red Flags

- "If you find yourself writing requirements lists longer than 8 items, stop." -> Trim to essentials; long lists deter qualified candidates.
- "If you find yourself designing interviews without rubrics, stop." -> Every stage needs scoring criteria.

## Integration

| Direction | Skills |
|-----------|--------|
| **Called By** | `run`, `pipeline` |
| **Calls** | `hr-onboard` (after hire is made) |
| **Consumes** | `.acit/company-brain/*` (company context, values, comp bands) |
| **Produces** | JD, sourcing strategy, interview scorecards, offer template |

## Error Recovery

| Situation | Detection | Response | Escalation |
|-----------|-----------|----------|------------|
| Role is too vague | Cannot determine level or team | Ask AC 2-3 clarifying questions about scope and seniority | Proceed with best-guess assumptions flagged in deliverable |
| No comp data available | Company brain has no salary bands | Ask AC for target range directly | Note compensation TBD in offer template |
| AC rejects JD 3+ times | Revision round limit reached | Finalize with best version incorporating all feedback | Note unresolved items in deliverable |

## Session Artifacts

| Artifact | Location | Created By | Consumed By |
|----------|----------|------------|-------------|
| Role requirements summary | Phase 1 output | Role Analysis | All subsequent phases |
| Job description | Phase 2 output | JD Writing | Review, publishing team |
| Sourcing strategy | Phase 3 output | Sourcing Strategy | Review, recruiting team |
| Interview scorecards | Phase 4 output | Interview Design | Review, interview panels |
| Offer letter template | Phase 5 output | Offer Template | Review, HR team |
| Complete hiring package | Phase 6 output | Review | AC, HR team |

## References

- **Company Brain** — `.acit/company-brain/*` for company values, culture, and compensation data
