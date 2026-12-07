---
name: lc-privacy
description: >
  Use when the user needs a privacy impact assessment, wants to map data flows
  for GDPR/CCPA compliance, or needs to assess privacy risks. Also use when the
  user says "privacy assessment", "DPIA needed", or "do we handle data properly".
  Triggers on /acit:lc-privacy <project>.
allowed-tools: Read, Grep, Glob, Write
argument-hint: "<project>"
license: MIT
compatibility: Claude Code, Codex CLI, Antigravity CLI. Optional tools are used when installed.
metadata:
  acit-domain: lc
  acit-tier: balanced
  acit-side-effects: none
effort: medium
---

# lc-privacy — Privacy Impact Assessment

## Legal Disclaimer

**The output of this skill is informational only and does not constitute legal advice.** All generated assessments, risk ratings, and mitigation recommendations must be reviewed by a qualified privacy professional or legal counsel before being relied upon for compliance decisions. Privacy regulations vary by jurisdiction and change frequently. This tool cannot substitute for professional legal judgment.

---

## Overview

Performs a structured Privacy Impact Assessment for a project by analyzing data flows, cataloguing processing activities, scoring risks against a standardized matrix, and producing a comprehensive PIA report with prioritized mitigation strategies.

```
/acit:lc-privacy <project>
```

Where `<project>` is the name or path of the project to assess.


## When NOT to Use

- **General legal compliance** → use `/acit:lc-check`
- **Security audit** → use `/acit:qa-test`
- **Data analytics** → use `/acit:bi-analyze`

## Workflow

| Phase | Name | Mode | Description |
|-------|------|------|-------------|
| 1 | **Discover** | Autonomous | Scan project for data collection points, storage, APIs, third-party integrations |
| 2 | **Map Data Flows** | Autonomous | Trace how personal data enters, moves through, and exits the system |
| 3 | **Identify Processing** | Autonomous | Catalogue all processing activities against regulatory categories |
| 4 | **Assess Risks** | Autonomous | Score each processing activity using the risk assessment matrix |
| 5 | **Generate Report** | Autonomous | Produce the PIA report with findings, risk scores, and mitigations |

## Phase Details

### Phase 1: Discover

<privacy_assessment>

Scan the project codebase and configuration to identify:

- User input forms and data collection endpoints
- Database schemas and storage mechanisms
- Authentication and session handling
- Third-party service integrations (analytics, payment processors, CDNs)
- Logging and monitoring configurations
- Data export and sharing mechanisms

</privacy_assessment>

Use Glob to locate form components, API route handlers, database migrations, and configuration files. Use Grep to search for patterns indicating data collection (e.g., `email`, `password`, `address`, `phone`, PII field names). Use Read to examine identified files in detail.
### Phase 2: Map Data Flows

<privacy_assessment>

For each data element discovered in Phase 1, trace:

- **Collection** — How and where is data gathered? What is the lawful basis?
- **Storage** — Where is it stored? What protections exist (encryption, access controls)?
- **Processing** — What operations are performed on the data?
- **Sharing** — Is data shared with third parties? Under what terms?
- **Retention** — How long is data kept? What triggers deletion?
- **Disposal** — How is data securely deleted?

#### Data Mapping Methodology

1. **Data inventory** — Create a comprehensive list of every personal data element in the system
2. **Processing activities register** — Document each processing activity with purpose, lawful basis, and data categories
3. **Data flow diagrams** — Trace data from collection through processing to storage and disposal, including all third-party transfers

</privacy_assessment>

For the data flow mapping methodology and diagram format, read [references/pia-framework.md](references/pia-framework.md).

### Phase 3: Identify Processing Activities

<privacy_assessment>

Catalogue each processing activity with:

- Data categories involved (identifiers, financial, health, biometric, etc.)
- Data subjects affected (customers, employees, minors, etc.)
- Processing purpose and lawful basis
- Applicable regulatory frameworks (GDPR, CCPA, HIPAA, etc.)
- Cross-border transfer considerations

#### Cross-Border Transfer Mechanisms

When data crosses jurisdictional boundaries, identify the applicable transfer mechanism:

| Mechanism | Description | When to Use |
|-----------|-------------|-------------|
| **Adequacy decisions** | EU Commission confirms country provides adequate protection | Transfers to countries on the adequacy list (e.g., UK, Japan, South Korea) |
| **Standard Contractual Clauses (SCCs)** | Pre-approved contract terms for data transfers | Most common mechanism for US and non-adequate countries |
| **Binding Corporate Rules (BCRs)** | Internal corporate policies approved by DPA | Intra-group transfers within multinational companies |
| **Derogations** | Explicit consent, contract necessity, public interest | Limited, case-by-case transfers when no other mechanism applies |

</privacy_assessment>

#### DPIA Trigger Assessment

Determine whether a full DPIA (Data Protection Impact Assessment) is required. A DPIA is mandatory when processing is likely to result in high risk, including:

- **Automated decision-making** with legal or significant effects on individuals
- **Large-scale processing** of special category data or criminal offence data
- **Systematic monitoring** of publicly accessible areas
- Combining datasets from different sources in ways data subjects would not expect
- Processing data of **vulnerable subjects** (children, employees, patients)
- Use of **innovative technologies** (AI/ML, IoT, biometrics)

### Phase 4: Assess Risks

<privacy_assessment>

For each processing activity, evaluate risk using the standardized matrix covering:

- **Likelihood** of harm (data breach, misuse, unauthorized access)
- **Severity** of impact on data subjects
- **Risk score** combining likelihood and severity
- **Existing controls** that reduce the risk
- **Residual risk** after controls

</privacy_assessment>

For the risk assessment matrix and scoring criteria, read [references/pia-framework.md](references/pia-framework.md).

### Phase 5: Generate Report

Compile findings into a structured PIA report containing:

1. **Executive Summary** — High-level findings and overall risk posture
2. **Data Flow Inventory** — All identified data flows with diagrams
3. **Processing Activities Register** — Full catalogue from Phase 3
4. **Risk Assessment Results** — Scored risks with heat map
5. **Privacy Engineering Recommendations** — Technical controls to implement
6. **Mitigation Recommendations** — Prioritized actions to reduce risk
7. **Compliance Gap Analysis** — Identified gaps against applicable regulations
8. **Recommendations Timeline** — Suggested implementation order
The report is written to the current working directory as `pia-report-<project>-<date>.md`.

## Privacy by Design & Engineering Patterns

Apply the 7 Privacy by Design principles and privacy engineering patterns (data minimization, pseudonymization, encryption, purpose limitation, automated retention) throughout the assessment. For the full tables, read [references/pia-framework.md](references/pia-framework.md).

## Output

| File | Content |
|------|---------|
| `pia-report-<project>-<date>.md` | Complete PIA report with all sections |

## Constraints

- **Read-only for source code** — analyzes but never modifies project files
- **No legal advice** — all outputs carry the legal disclaimer and require professional review
- **Evidence-based** — every finding must cite the specific file, line, or configuration that supports it
- **Jurisdiction-aware** — identifies applicable frameworks but does not make definitive compliance rulings
- **Single report** — produces one consolidated report per invocation
## Rationalization Resistance

### Core rules

1. Include the legal disclaimer in every output, because the assessment needs professional legal review before anyone relies on it.
2. Map the full data flow before assessing data processing, because privacy risks hide in flows nobody has mapped.

### Rationalization Table

| Excuse the Model Generates | Reality |
|---|---|
| "We don't handle sensitive data" | Map data flows to verify. Assumptions about data sensitivity are dangerous. |
| "This is an internal tool" | Internal tools still process data. Assess properly. |

### Red Flags

- "If you find yourself skipping the data flow mapping, stop." → Map flows first.
- "If you find yourself omitting the legal disclaimer, stop." → Always include it.


## Integration

| Direction | Skills |
|-----------|--------|
| **Called By** | User directly, `lc-check` (when privacy issues flagged) |
| **Calls** | — |
| **Consumes** | Codebase, data flow documentation |
| **Produces** | PIA report, risk assessment, mitigation strategies |

## Error Recovery

| Situation | Detection | Response | Escalation |
|-----------|-----------|----------|------------|
| No personal data found | Discovery scan returns no PII indicators | Report absence; confirm with AC whether non-PII data still warrants assessment | If AC confirms no PII, close with minimal report noting no personal data processing |
| Ambiguous data classification | Uncertain whether a field is personal data | Classify conservatively as personal data | Note uncertainty in report; recommend AC verify with privacy counsel |
| Missing source code access | Files or repos are inaccessible | Document the gap; assess only accessible portions | Recommend AC provide access or document blind spots in report |
| Complex third-party integrations | Cannot determine what data third parties receive | Document the integration point and known data flows | Flag as HIGH risk; recommend AC obtain DPA and data flow documentation from vendor |
| Cross-border transfer detected | Data flows to servers in non-adequate jurisdictions | Check for SCCs, BCRs, or other transfer mechanisms | Flag as compliance gap if no valid mechanism is documented |
| Contradictory documentation | Privacy policy and code behavior disagree | Report the inconsistency with evidence from both sources | Recommend AC resolve discrepancy before relying on either |
## Edge Cases

| Scenario | Handling |
|----------|----------|
| Project processes only anonymized data | Verify anonymization is truly irreversible (not just pseudonymization); if confirmed, note reduced regulatory scope but still assess re-identification risk |
| Project is a library/SDK with no direct data processing | Assess what data processing the SDK enables in consuming applications; document data handling guidance for integrators |
| Legacy system with no documentation | Rely entirely on code analysis; flag documentation gaps as findings; recommend reverse-engineering documentation |
| Multi-tenant architecture | Assess tenant isolation, cross-tenant data leakage risks, and per-tenant data governance capabilities |
| Employee data processing (HR systems) | Apply employee-specific privacy rules (workplace monitoring limitations, employee consent constraints) |
| Children's data (under 16/13) | Flag COPPA/GDPR-K requirements; assess age verification mechanisms; apply strictest available protections |
## Session Artifacts

| Artifact | Location | Created By | Consumed By |
|----------|----------|------------|-------------|
| PIA report | `pia-report-<project>-<date>.md` in working directory | Phase 5 | AC, privacy officer, legal counsel |
| Data flow inventory | Embedded in PIA report | Phase 2 | Phase 3, Phase 4, Phase 5 |
| Processing activities register | Embedded in PIA report | Phase 3 | Phase 4, Phase 5 |
| Risk assessment scores | Embedded in PIA report | Phase 4 | Phase 5 |
| DPIA trigger assessment | Embedded in PIA report | Phase 3 | AC, privacy officer |

## References

- **[PIA Framework](references/pia-framework.md)** — Data flow mapping methodology, risk assessment matrix, scoring criteria, Privacy by Design implementation, cross-border transfer details, and mitigation strategy patterns
