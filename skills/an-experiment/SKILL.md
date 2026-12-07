---
name: an-experiment
description: >
  Use when the user wants to design a rigorous experiment, needs A/B test setup,
  or wants to validate a product hypothesis with statistical rigor. Also use when
  the user says "let's test this", "set up an A/B test", or "validate this hypothesis".
  Triggers on /acit:an-experiment <hypothesis>.
argument-hint: "<hypothesis>"
license: MIT
compatibility: Claude Code, Codex CLI, Antigravity CLI. Optional tools are used when installed.
metadata:
  acit-domain: an
  acit-tier: balanced
  acit-side-effects: none
effort: medium
---

# an-experiment — Experiment Design

## Overview

Transforms a product hypothesis into a rigorous, launch-ready experiment plan. Every experiment goes through an AC-approved acceptance criteria gate before design begins, ensuring alignment on what success looks like before committing resources.

```
/acit:an-experiment <hypothesis>
```

Where `<hypothesis>` is the product hypothesis to validate (e.g., "adding social proof badges increases checkout conversion by 5%").


## When NOT to Use

- **Analyzing existing data** → use `/acit:an-analyze`
- **Market validation** → use `/acit:bp-validate`
- **Feature implementation** → use `/acit:de-implement`
- **Quick user feedback** → use `/acit:cs-feedback`

## Workflow

| Phase | Name | Mode | Description |
|-------|------|------|-------------|
| 1 | **Formulate** | Interactive | Refine the raw hypothesis into a testable, falsifiable statement with clear IV/DV |
| 2 | **Criteria** | Interactive | Propose acceptance criteria for the experiment design; AC approves before proceeding |
| 3 | **Design** | Autonomous | Select experiment type, define control/treatment groups, identify confounding variables |
| 4 | **Sample Size** | Autonomous | Calculate minimum sample size using baseline metrics, MDE, and power requirements |
| 5 | **Guardrails** | Interactive | Define guardrail metrics that must not degrade; AC confirms thresholds |
| 6 | **Duration** | Autonomous | Estimate experiment runtime based on traffic, sample size, and seasonality |
| 7 | **Analysis Plan** | Autonomous | Pre-register the statistical analysis approach, decision criteria, and reporting format |
| 8 | **Review** | Interactive | Present the complete experiment plan for AC approval; iterate if needed |

## Phase Details

<experiment_phase>

### Phase 1: Formulate

Transform the user's hypothesis into a structured, testable statement:

- **Independent variable** — what you are changing
- **Dependent variable** — what you are measuring
- **Expected direction** — increase, decrease, or no change
- **Magnitude** — minimum detectable effect (MDE) that matters to the business

Ask clarifying questions if the hypothesis is ambiguous. A well-formed hypothesis follows the pattern: "Changing [IV] will [direction] [DV] by at least [magnitude] because [rationale]."

</experiment_phase>

<experiment_phase>

### Phase 2: Acceptance Criteria

Before designing the experiment, propose acceptance criteria to the AC:

- What constitutes a successful experiment (not a successful outcome)?
- Definition of statistical significance threshold
- Minimum runtime commitment
- Required guardrail metrics
- Decision framework: ship / iterate / kill

**Gate**: AC must approve criteria before Phase 3 begins.

</experiment_phase>

<experiment_phase>

### Phase 3: Design

For detailed experiment design patterns, read [references/experiment-design.md](references/experiment-design.md).

Select the appropriate experiment type and define:

- Control and treatment group(s)
- Randomization unit (user, session, device)
- Allocation ratio and strategy
- Confounding variables and mitigation approach
- Interaction effects with concurrent experiments

For Bayesian vs Frequentist framework selection and multi-armed bandit considerations (Thompson sampling, UCB, hybrid approaches), read [references/experiment-design.md](references/experiment-design.md) and [references/statistical-methods.md](references/statistical-methods.md).

</experiment_phase>

<experiment_phase>

### Phase 4: Sample Size

Calculate the minimum sample size required:

- Baseline conversion rate or metric value
- Minimum detectable effect (from Phase 1)
- Statistical power (default: 80%)
- Significance level (default: 5%)
- Account for variance, clustering, and dropout

For calculation methods, read [references/statistical-methods.md](references/statistical-methods.md).

For sample size formulas, MDE selection guidance, runtime estimation, and adjustment factors (attrition, unequal allocation, multiple comparisons), read [references/experiment-design.md](references/experiment-design.md) (Sample Size Calculation section).

</experiment_phase>

<experiment_phase>

### Phase 5: Guardrails

Define metrics that must not degrade during the experiment:

- Identify 3-5 guardrail metrics (e.g., error rate, latency, revenue per user)
- Set degradation thresholds for each (e.g., "error rate must not increase by more than 0.5%")
- Define monitoring cadence and alerting criteria
- Specify kill criteria — conditions that trigger immediate experiment shutdown

For guardrail metric categories, typical thresholds, and kill criteria definitions, read [references/experiment-design.md](references/experiment-design.md) (Guardrail Metrics section).

**Gate**: AC confirms guardrail thresholds are appropriate.

</experiment_phase>

<experiment_phase>

### Phase 6: Duration

Estimate how long the experiment needs to run:

- Traffic volume and allocation percentage
- Days to reach required sample size
- Full-week cycles to account for day-of-week effects
- Seasonality and external event considerations
- Novelty effect burn-in period

</experiment_phase>

<experiment_phase>

### Phase 7: Analysis Plan

Pre-register the analysis approach before data collection begins:

- Primary metric and success threshold
- Secondary and exploratory metrics
- Statistical test selection and justification
- Segmentation plan (cohorts, platforms, geographies)
- Multiple comparison correction method
- Decision matrix: what action to take for each outcome scenario

For sequential testing and early stopping rules (O'Brien-Fleming, Pocock, alpha spending, mSPRT), read [references/statistical-methods.md](references/statistical-methods.md) (Sequential Testing section). For interaction effects and holdout group design, read [references/experiment-design.md](references/experiment-design.md) (Interaction Effects section).

</experiment_phase>

<experiment_phase>

### Phase 8: Review

Present the complete experiment plan covering all phases. AC reviews and either approves or requests changes. Iterate until approved.

</experiment_phase>

## Output

The skill produces a structured experiment plan document containing:

- Testable hypothesis statement
- Experiment design (type, groups, randomization)
- Statistical framework selection (frequentist or Bayesian) with justification
- Sample size calculation with assumptions
- Guardrail metrics and thresholds
- Duration estimate with rationale
- Pre-registered analysis plan (including monitoring/early stopping rules)
- Interaction effects assessment
- Decision framework
## Constraints

- **No peeking** — the analysis plan is pre-registered; do not adjust methodology based on interim results
- **AC gates** — Phases 2 and 5 require explicit AC approval before proceeding
- **Evidence-based** — all sample size and duration estimates must show their calculations
- **Conservative defaults** — when uncertain, prefer larger samples and longer durations
- **Max 3 attempts** per phase before escalating to AC for resolution
- **Framework commitment** — choose Bayesian or frequentist before data collection; do not switch post-hoc
## Rationalization Resistance

### Core rules

1. Calculate the sample size before launch, because underpowered experiments waste traffic and time without producing a reliable result.
2. Define success metrics before seeing results, because metrics chosen afterwards turn the experiment into post-hoc rationalization.

### Rationalization Table

| Excuse the Model Generates | Reality |
|---|---|
| "We don't need a control group" | Without a control, results are uninterpretable. |
| "Sample size doesn't matter for this" | Statistical power matters. Always calculate. |
| "Let's just launch and see" | An experiment without a plan is just guessing. |

### Red Flags

- "If you find yourself defining guardrails after the experiment runs, stop." → Guardrails are set before.
- "If you find yourself skipping the duration estimation, stop." → Experiments need time bounds.


## Integration

| Direction | Skills |
|-----------|--------|
| **Called By** | User directly, `run` (iteration) |
| **Calls** | — |
| **Consumes** | Hypothesis, product metrics from `bi-instrumentation` |
| **Produces** | Experiment design doc, analysis plan |

## Error Recovery

| Situation | Detection | Response | Escalation |
|-----------|-----------|----------|------------|
| Baseline metric unavailable or unreliable | Historical data query returns insufficient data or high variance | Use proxy metric with documented assumptions; widen confidence intervals; increase sample size by 50% as buffer | Report to AC with proxy metric proposal; do not proceed without approval |
| Traffic too low for required sample size | Runtime estimation exceeds 8 weeks | Increase MDE (detect only larger effects), find higher-traffic surface, consider bandit approach, or propose qualitative research instead | Present tradeoff to AC: larger MDE vs longer runtime vs alternative method |
| Concurrent experiment conflicts detected | Experiment registry shows overlapping experiments on same surface | Propose layer isolation, sequential scheduling, or interaction effect monitoring plan | If isolation is not possible, escalate to AC with risk assessment |
| Sample ratio mismatch (SRM) detected during experiment | Chi-squared test on group sizes shows p < 0.01 | Halt analysis, investigate assignment mechanism (bot traffic, caching, redirects) | Do not trust results until SRM cause is identified and resolved |
| Guardrail metric breaches threshold | Monitoring alert fires on guardrail metric | Verify breach is real (not noise), check if treatment-specific, prepare kill recommendation | Immediately notify AC with data; recommend kill if breach confirmed for 2+ periods |
| Hypothesis cannot be made falsifiable | Phase 1 yields vague or untestable statement after 3 iterations | Propose alternative, more specific hypotheses or suggest user research instead | Present options to AC: reformulated hypothesis vs qualitative investigation |
## Edge Cases

| Scenario | Handling |
|----------|----------|
| Experiment affects a two-sided marketplace (both buyers and sellers) | Use cluster randomization at the market/geography level; measure effects on both sides; accept reduced statistical power |
| Treatment cannot be reversed (e.g., email sent, notification pushed) | Use one-shot experiment design; ensure sample size is calculated for a single measurement; cannot extend duration |
| Very low baseline conversion rate (<1%) | Use exact tests instead of normal approximation; consider using revenue or engagement as primary metric instead; dramatically increase sample size |
| Users can switch devices mid-experiment | Randomize at user-account level, not device level; exclude logged-out traffic or assign by cookie with merge logic |
| Seasonal event occurs mid-experiment (holiday, major event) | If known in advance, extend duration to cover equal pre/post-event periods; if unexpected, analyze pre-event and post-event periods separately |
| The treatment is a personalization (different users see different variants of the treatment) | This is a within-treatment variation, not a confound; measure the treatment as a policy ("show personalized vs non-personalized") rather than individual variants |
## Session Artifacts

| Artifact | Location | Created By | Consumed By |
|----------|----------|------------|-------------|
| Experiment plan document | `.acit/outcomes/<session>/experiment-plan.md` | Phases 1-7 | AC review, engineering implementation |
| Sample size calculation | Section in experiment plan | Phase 4 | Phase 6 (Duration), AC review |
| Guardrail specification | Section in experiment plan | Phase 5 | Monitoring setup, kill criteria evaluation |
| Pre-registered analysis plan | Section in experiment plan | Phase 7 | Post-experiment analysis (prevents post-hoc rationalization) |
| Decision framework matrix | Section in experiment plan | Phase 7 | Post-experiment decision making |

## References

- **[Experiment Design](references/experiment-design.md)** — Hypothesis formulation, control/treatment patterns, sample size formulas, guardrail frameworks, duration estimation, multi-armed bandits, interaction effects
- **[Statistical Methods](references/statistical-methods.md)** — Significance testing, p-values, confidence intervals, Bayesian vs frequentist, sequential testing, peeking problem, common pitfalls
