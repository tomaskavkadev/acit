---
name: lc-check
description: >
  Use when the user needs a legal compliance assessment, wants to check GDPR/SOC2
  compliance, or needs a compliance gap analysis. Also use when the user says "are
  we compliant", "check regulations", or "what legal requirements apply".
  Triggers on /acit:lc-check <scope>.
allowed-tools: Read, Grep, Glob
argument-hint: "<scope>"
license: MIT
compatibility: Claude Code, Codex CLI, Antigravity CLI. Optional tools are used when installed.
metadata:
  acit-domain: lc
  acit-tier: balanced
  acit-side-effects: none
effort: medium
---

# lc-check — Legal Compliance Checker


## Overview

> **LEGAL DISCLAIMER — READ BEFORE USE**
>
> This skill provides **informational guidance only** and does **not** constitute legal advice.
> All outputs — checklists, gap analyses, compliance assessments — are preliminary and
> **must be reviewed by a qualified legal professional** before any reliance or action.
> Regulations change frequently; this tool may not reflect the latest amendments or
> jurisdiction-specific interpretations. The authors and contributors accept **no liability**
> for decisions made based on this skill's output. Always consult a licensed attorney or
> certified compliance officer for binding legal guidance.

---

## Quick Start

```
/acit:lc-check <scope>
```

Where `<scope>` describes the compliance area to check: `gdpr`, `ccpa`, `hipaa`, `eu-ai-act`, `soc2`, `data-security`, `terms`, or a combination like `gdpr + data-security`. Free-text descriptions also work (e.g., "we process EU user data and need cookie compliance").


## When NOT to Use

- **Privacy impact assessment** → use `/acit:lc-privacy`
- **Architecture decisions** → use `/acit:de-architecture`
- **Security testing** → use `/acit:qa-test`

## Workflow

| Phase | Name | Mode | Description |
|-------|------|------|-------------|
| 1 | **Identify** | Autonomous | Parse scope, identify applicable regulations and frameworks |
| 2 | **Criteria** | Autonomous | Propose compliance criteria checklist based on identified regulations |
| 3 | **Approve** | Interactive | Present criteria to AC for approval, adjustment, or scope narrowing |
| 4 | **Check** | Autonomous | Systematically check codebase, configs, and docs against approved criteria |
| 5 | **Checklist** | Autonomous | Generate structured compliance checklist with status per criterion |
| 6 | **Gaps** | Autonomous | Highlight gaps, risks, and recommended remediation actions |

## Phase Details

### Phase 1 — Identify Regulations

Parse the user's `<scope>` argument and determine which regulatory frameworks apply:

1. Match scope keywords to known frameworks (GDPR, CCPA/CPRA, HIPAA, EU AI Act, SOC 2, ISO 27001, etc.)
2. If scope is free-text, infer applicable frameworks from context
3. List all identified frameworks with a brief rationale for each
4. If scope is ambiguous, ask a single clarifying question before proceeding

<regulatory_framework>

Use the **Regulatory Applicability Table** to determine which frameworks apply based on project characteristics:

| Trigger | GDPR | CCPA/CPRA | HIPAA |
|---------|------|-----------|-------|
| Processing EU/EEA resident data | Yes | No | No |
| California consumer data (>50k consumers or >$25M revenue) | No | Yes | No |
| Protected Health Information (PHI) | No | No | Yes |
| Offering goods/services to EU market | Yes | No | No |
| Data broker selling personal info | No | Yes | No |
| Covered entity or business associate | No | No | Yes |
| Monitoring behavior of EU residents | Yes | No | No |

</regulatory_framework>

**Reference loading** — Load only the references needed for the identified scope:
- For GDPR / privacy / cookies: read [references/gdpr.md](references/gdpr.md)
- For CCPA / CPRA / California privacy: read [references/gdpr.md](references/gdpr.md) (CCPA section)
- For HIPAA / health data: read [references/data-security.md](references/data-security.md) (HIPAA section)
- For AI Act / AI risk: read [references/eu-ai-act.md](references/eu-ai-act.md)
- For security / SOC 2 / ISO 27001: read [references/data-security.md](references/data-security.md)
- For terms / policies / legal docs: read [references/terms-templates.md](references/terms-templates.md)

### Phase 2 — Propose Criteria

Based on the identified frameworks and reference material:

1. Generate a numbered checklist of compliance criteria
2. Group criteria by framework/regulation
3. Each criterion must be **verifiable** — something that can be checked in code, config, or documentation
4. Mark each criterion with priority: `[REQUIRED]`, `[RECOMMENDED]`, or `[BEST PRACTICE]`
5. Keep the list focused — 10-30 criteria depending on scope breadth

### Phase 3 — AC Approval

Present the proposed criteria to the user (AC) for approval:

1. Display the full numbered criteria list grouped by framework
2. Ask the AC to approve, modify, add, or remove criteria
3. Accept responses like "approved", "remove 5, 7", "add: must encrypt PII at rest"
4. Once approved, lock the criteria — no silent additions later

### Phase 4 — Compliance Check

Systematically check each approved criterion:

1. For each criterion, search the codebase, configuration files, and documentation
2. Use file search (Glob), content search (Grep), and file reading (Read) to gather evidence
3. Classify each criterion as:
   - **PASS** — evidence found that the criterion is met
   - **FAIL** — evidence found that the criterion is NOT met, or required element is missing
   - **PARTIAL** — some aspects met, others missing
   - **N/A** — criterion does not apply to this project's current state
4. Record the evidence (file paths, line numbers, relevant snippets) for each classification
5. Maximum 3 search attempts per criterion before marking as FAIL with "insufficient evidence"
### Phase 5 — Compliance Checklist

Generate a structured compliance report:

```markdown
## Compliance Checklist — <scope>

**Date:** <date>
**Scope:** <frameworks checked>
**Status:** X/Y criteria passing

| # | Criterion | Priority | Status | Evidence |
|---|-----------|----------|--------|----------|
| 1 | ... | REQUIRED | PASS | `path/to/file.ts:42` |
| 2 | ... | REQUIRED | FAIL | No consent mechanism found |
| ... |
```
### Phase 6 — Gap Analysis

For every FAIL and PARTIAL criterion:

1. Describe the specific gap
2. Assess risk level: `HIGH`, `MEDIUM`, `LOW`
3. Propose concrete remediation steps (what to implement, where)
4. Estimate effort: `trivial`, `moderate`, `significant`
5. Note any dependencies between gaps

```markdown
## Gap Analysis

### GAP-1: <title>
- **Criterion:** #N — <criterion text>
- **Risk:** HIGH / MEDIUM / LOW
- **Current state:** <what exists now>
- **Required state:** <what compliance requires>
- **Remediation:** <concrete steps>
- **Effort:** trivial / moderate / significant

> **Reminder:** This gap analysis is informational. Consult legal counsel before
> prioritizing or acting on these recommendations.
```
Close with a final reminder that the entire output requires professional legal review.

## Compliance Monitoring

After the initial compliance check, ongoing obligations include:

| Obligation | Frequency | Details |
|-----------|-----------|---------|
| Compliance review | Annual | Re-run the compliance check against current criteria |
| Regulation tracking | Quarterly | Monitor for regulatory amendments and new guidance |
| Breach notification readiness | Ongoing | Maintain and test notification procedures |
| Training verification | Annual | Confirm staff awareness training is current |
| Third-party audit | Per contract | Re-assess vendor compliance |
| Record of Processing Activities | On change | Update RoPA when processing activities change |

### Breach Notification Timelines

| Framework | Notification to Authority | Notification to Individuals |
|-----------|--------------------------|----------------------------|
| GDPR | 72 hours | Without undue delay (if high risk) |
| CCPA/CPRA | N/A (no authority deadline) | Most expedient time possible |
| HIPAA | 60 days | 60 days (individual); annual (if <500 individuals) |
| SOC 2 | Per incident response plan | Per incident response plan |

## Constraints

- **Read-only** — never modifies project files; only reads and analyzes
- **Evidence-based** — every PASS/FAIL verdict must cite specific files, lines, or absence of expected elements
- **AC-gated** — criteria must be approved before checking begins
- **No legal advice** — all outputs are informational and require professional review
- **Max 3 attempts** per criterion search before marking as FAIL with "insufficient evidence"
- **Scope-bounded** — only checks criteria the AC approved; no silent scope expansion
## Rationalization Resistance

### Core rules

1. Flag gaps for professional legal review instead of issuing compliance verdicts, because this skill is informational and can't give legal advice.
2. Run the regulation identification phase first, because the applicable regulations determine what gets checked.

### Rationalization Table

| Excuse the Model Generates | Reality |
|---|---|
| "We only need to check GDPR" | Identify all applicable regulations first. |
| "The code looks compliant" | Compliance requires systematic checking, not glancing. |

### Red Flags

- "If you find yourself issuing definitive legal verdicts, stop." → Flag for professional review.
- "If you find yourself skipping regulation identification, stop." → Scope determines regulations.


## Integration

| Direction | Skills |
|-----------|--------|
| **Called By** | `run` (Step 2.5) |
| **Calls** | — |
| **Consumes** | Codebase, `.acit/outcomes/<slug>/outcome.md` |
| **Produces** | Compliance checklist, gap analysis |

## Error Recovery

| Situation | Detection | Response | Escalation |
|-----------|-----------|----------|------------|
| Ambiguous scope | Framework cannot be determined from input | Ask AC one clarifying question | If still unclear after clarification, list candidate frameworks and ask AC to pick |
| No matching regulation | Scope describes a domain with no known framework | Inform AC that no standard framework was found | Suggest general security best practices or ask AC to provide a custom checklist |
| Criterion not verifiable | Criterion requires information outside codebase | Mark as N/A with explanation | Ask AC whether to remove or convert to documentation-check |
| Search yields no results | 3 Grep/Glob attempts return empty | Mark criterion as FAIL with "insufficient evidence" | Note in gap analysis; suggest where evidence should exist |
| Conflicting evidence | Code and documentation disagree | Report the conflict explicitly | Let AC resolve which is authoritative |
| Large codebase timeout | Search takes too long | Narrow search to most likely directories first | Ask AC to specify directories to focus on |
## Edge Cases

| Scenario | Handling |
|----------|----------|
| Project has no personal data processing | Complete Phase 1 assessment, note absence, confirm with AC whether to proceed with non-PII frameworks (security, terms) |
| Multi-jurisdiction project (e.g., EU + California + Brazil) | Check all applicable frameworks; flag where requirements conflict and note the strictest standard |
| Pre-launch project with no deployed code | Assess architecture and config files; mark runtime checks as N/A with note to re-check post-launch |
| Microservices architecture spanning multiple repos | Ask AC to identify all relevant repos; check each and consolidate into single report |
| Third-party-only processing (no in-house data storage) | Focus on DPA checks, vendor compliance, and data sharing agreements |
| Open-source project with unknown user base | Apply broadest plausible framework; flag uncertainty in report |
## Session Artifacts

| Artifact | Location | Created By | Consumed By |
|----------|----------|------------|-------------|
| Compliance checklist | Presented in conversation | Phase 5 | AC, legal counsel |
| Gap analysis | Presented in conversation | Phase 6 | AC, engineering team, legal counsel |
| Approved criteria list | Conversation context | Phase 3 | Phase 4, Phase 5 |
| Evidence citations | Embedded in checklist | Phase 4 | Phase 5, Phase 6 |
| Regulatory applicability rationale | Phase 1 output | Phase 1 | Phase 2, AC |

## References

- **[GDPR](references/gdpr.md)** — Principles, lawful bases, data subject rights, DPA requirements, cookie consent, CCPA/CPRA coverage
- **[EU AI Act](references/eu-ai-act.md)** — Risk classification, high-risk requirements, transparency, timeline
- **[Data Security](references/data-security.md)** — SOC 2, ISO 27001, HIPAA basics, data retention, encryption
- **[Terms Templates](references/terms-templates.md)** — Structural templates for ToS, Privacy Policy, DPA, Cookie Policy
