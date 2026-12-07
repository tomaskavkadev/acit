---
name: lc-contract
description: >
  Use when the user needs contract drafting, SoW creation, NDA review, DPA templates,
  SLA definitions, or IP/licensing analysis. Also use when the user says "draft a
  contract", "review this SoW", or "create an NDA".
  Triggers on /acit:lc-contract <contract-type>.
allowed-tools: Read, Grep, Glob
argument-hint: "<contract-type>"
license: MIT
compatibility: Claude Code, Codex CLI, Antigravity CLI. Optional tools are used when installed.
metadata:
  acit-domain: lc
  acit-tier: balanced
  acit-side-effects: none
effort: medium
---

# lc-contract — Contract & SoW Management


## Overview

> **LEGAL DISCLAIMER — READ BEFORE USE**
>
> This skill provides **informational guidance only** and does **not** constitute legal advice.
> All outputs — contract drafts, risk assessments, provision checklists — are preliminary and
> **must be reviewed by a qualified legal professional** before any reliance or action.
> Contract law varies by jurisdiction; this tool may not reflect the latest legal standards or
> jurisdiction-specific requirements. The authors and contributors accept **no liability**
> for decisions made based on this skill's output. Always consult a licensed attorney for
> binding legal guidance.

---

## Quick Start

```
/acit:lc-contract <contract-type>
```

Where `<contract-type>` describes the contract to draft or review: `sow`, `nda`, `dpa`, `sla`, `msa`, `ip-license`, or a free-text description (e.g., "freelancer services agreement with IP assignment").

## When NOT to Use

- **Compliance assessment** -> use `/acit:lc-check`
- **Privacy impact assessment** -> use `/acit:lc-privacy`
- **Feature specification** -> use `/acit:pm-spec`

## Workflow

| Phase | Name | Mode | Description |
|-------|------|------|-------------|
| 1 | **Context Gathering** | Interactive | Contract type, parties, key terms, jurisdiction |
| 2 | **Draft Generation** | Autonomous | Generate contract/SoW/NDA/DPA/SLA draft from best practices |
| 3 | **Risk Review** | Autonomous | Agent: [contract-reviewer](../../agents/contract-reviewer.md) checks risky clauses, missing provisions |
| 4 | **Risk Report** | Autonomous | Flag one-sided terms, missing protections, IP concerns |
| 5 | **AC Review** | Interactive | AC reviews draft with risk annotations |

## Phase Details

### Phase 1 — Context Gathering

Collect all necessary information to draft the contract:

1. **Contract type** — Identify from the `<contract-type>` argument (SoW, NDA, DPA, SLA, MSA, IP license, etc.)
2. **Parties** — Who are the contracting parties? Names, roles, jurisdictions
3. **Key terms** — Payment terms, deliverables, timeline, exclusivity, renewal
4. **Jurisdiction** — Governing law, dispute resolution venue
5. **Special requirements** — IP assignment, non-compete, data handling, liability caps

<contract_context>

Use the **Contract Type Decision Table** to determine required provisions:

| Contract Type | Required Provisions | Optional Provisions |
|---------------|--------------------|--------------------|
| SoW | Scope, deliverables, timeline, payment, acceptance criteria | Change order process, escalation |
| NDA | Definition of confidential info, term, obligations, exclusions | Non-solicitation, return of materials |
| DPA | Data categories, processing purposes, security measures, sub-processors | Cross-border transfer mechanisms |
| SLA | Service levels, measurement method, penalties, exclusions | Credit calculation, escalation tiers |
| MSA | General terms, liability, indemnification, termination | Auto-renewal, force majeure |
| IP License | Grant scope, restrictions, territory, royalties | Sublicensing, audit rights |

</contract_context>

**UX rules:**
- One question at a time with 2-5 numbered options plus "Other (please specify)"
- One option marked `[default — brief reason]`
- Accept numbered responses or free text
- Show progress summary every 2-3 questions
- Support "back", "change Q2", "restart"
- Adapt follow-ups based on previous answers

**Reference loading** — Load context based on contract type:
- Read `.acit/company-brain/*` for entity information, standard terms, and prior agreements
- Read `pm-scope` scope document if drafting a SoW for a defined project

### Phase 2 — Draft Generation

Generate the contract draft based on gathered context:

1. Select the appropriate structure from the Contract Type Decision Table
2. Populate all required provisions with the AC's inputs
3. Use industry-standard language and best practices for the jurisdiction
4. Include placeholder brackets `[TO BE CONFIRMED]` for any information not yet provided
5. Format with numbered sections and clear headings for legal review

**Draft structure:**
```markdown
## [Contract Type] — [Parties]

### 1. Definitions
### 2. Scope / Purpose
### 3. Obligations of Parties
### 4. Payment / Compensation
### 5. Term and Termination
### 6. Confidentiality
### 7. Intellectual Property
### 8. Liability and Indemnification
### 9. Dispute Resolution
### 10. General Provisions
```

Adapt sections based on contract type — not all contracts need all sections.

### Phase 3 — Risk Review

The [contract-reviewer](../../agents/contract-reviewer.md) agent performs adversarial analysis:

1. Check each clause for one-sided terms that favor one party disproportionately
2. Identify missing provisions that are standard for this contract type
3. Flag vague language that could lead to disputes
4. Check IP assignment and licensing terms for ambiguity
5. Verify liability caps and indemnification are balanced
6. Check termination clauses for fairness
7. Identify jurisdiction-specific risks

### Phase 4 — Risk Report

Produce a structured risk assessment:

```markdown
## Contract Risk Assessment

### Risk Summary
- **Overall Risk Level:** HIGH / MEDIUM / LOW
- **One-Sided Terms Found:** X
- **Missing Provisions:** Y
- **Ambiguous Clauses:** Z

### Detailed Findings

#### RISK-1: <title>
- **Section:** <section reference>
- **Severity:** HIGH / MEDIUM / LOW
- **Issue:** <description of the risk>
- **Recommendation:** <suggested change>

...

> **Reminder:** This risk assessment is informational only.
> All contract terms must be reviewed by qualified legal counsel.
```

### Phase 5 — AC Review

Present the draft and risk report to the AC:

1. Display the complete contract draft with risk annotations inline
2. Mark each flagged risk with `[RISK-N]` inline references
3. Ask the AC to approve, request revisions, or reject specific sections
4. Accept responses like "approved", "revise section 7", "add non-compete clause"
5. If revisions requested, regenerate affected sections and re-run risk review
6. Maximum 3 revision rounds before presenting best-effort version

## Constraints

- **Read-only analysis** — agent never modifies project files; only reads context and produces drafts
- **Legal disclaimer required** — every output must include the legal disclaimer
- **AC-gated** — contract terms must be approved by AC; no autonomous finalization
- **Evidence-based** — all risk findings must cite specific clauses or missing provisions
- **No legal advice** — all outputs are informational and require professional legal review
- **Jurisdiction-aware** — note when provisions may vary by jurisdiction but do not guarantee local compliance

## Rationalization Resistance

### Core rules

1. Frame findings as input for professional legal review, not as binding legal opinions, because this skill is informational and can't give legal advice.
2. Run an adversarial clause analysis on every contract, because "standard" contracts still contain one-sided terms.

### Rationalization Table

| Excuse the Model Generates | Reality |
|---|---|
| "This is a standard NDA, no risks" | Every contract has risks. Run the full risk review. |
| "The terms look fair to both parties" | Fairness requires adversarial analysis, not a glance. |
| "This jurisdiction doesn't matter" | Governing law affects enforceability. Always note jurisdiction. |

### Red Flags

- "If you find yourself issuing definitive legal opinions, stop." -> Flag for professional review.
- "If you find yourself skipping risk review for 'simple' contracts, stop." -> Every contract gets adversarial analysis.
- "If you find yourself finalizing a contract without AC approval, stop." -> AC gates all final outputs.


## Integration

| Direction | Skills |
|-----------|--------|
| **Called By** | `run`, `pipeline` |
| **Calls** | `lc-check` (for regulatory compliance of contract terms) |
| **Consumes** | `pm-scope` scope document, `.acit/company-brain/*` (entity info) |
| **Produces** | Contract draft, risk assessment, provision checklist |

## Error Recovery

| Situation | Detection | Response | Escalation |
|-----------|-----------|----------|------------|
| Unknown contract type | `<contract-type>` not in decision table | Use general MSA template, ask AC to confirm structure | Ask AC to specify closest known type |
| Missing party information | AC skips party identification questions | Use placeholder brackets `[PARTY NAME]` | After 2 missing answers, list what cannot be drafted |
| Jurisdiction not specified | AC does not provide governing law | Note that jurisdiction affects enforceability, ask AC to specify | Default to noting "jurisdiction to be determined" |
| Conflicting terms requested | AC requests terms that contradict each other | Flag the conflict explicitly and ask for resolution | Present both options with risk implications |
| Risk review finds critical issues | Multiple HIGH severity risks identified | Strongly recommend legal review before proceeding | Present risk summary prominently before draft |
| Revision rounds exceed 3 | Revision counter hits 3 | Present best-effort version with outstanding issues noted | Ask AC for final direction |

## Edge Cases

| Scenario | Handling |
|----------|----------|
| Multi-party contract (>2 parties) | Adapt structure to include obligations per party; flag complexity increase to AC |
| Cross-border contract | Note applicable jurisdictions; flag where legal requirements may conflict; recommend local counsel per jurisdiction |
| Amendment to existing contract | Ask AC for the existing contract text; draft amendment referencing original sections by number |
| Template request (no specific deal) | Generate a reusable template with clear placeholder indicators; note that templates still require legal review per use |
| Highly regulated industry (healthcare, fintech) | Flag industry-specific requirements; recommend specialist legal counsel; load relevant lc-check references |
| Verbal agreement formalization | Gather what was agreed verbally; draft with "as discussed" framing; flag areas where verbal terms may be ambiguous |

## Session Artifacts

| Artifact | Location | Created By | Consumed By |
|----------|----------|------------|-------------|
| Contract draft | `.acit/outcomes/<slug>/contract-draft.md` | Phase 2 | AC, legal counsel |
| Risk assessment | `.acit/outcomes/<slug>/risk-assessment.md` | Phase 4 | AC, legal counsel |
| Provision checklist | `.acit/outcomes/<slug>/provision-checklist.md` | Phase 2 | Phase 3, AC |
| Context summary | Conversation context | Phase 1 | Phase 2, Phase 3 |
| Revision history | Conversation context | Phase 5 | AC |

## References

- **[lc-check](../lc-check/SKILL.md)** — Compliance checking for regulatory requirements in contract terms
- **[lc-privacy](../lc-privacy/SKILL.md)** — Privacy impact assessment for data processing agreements
