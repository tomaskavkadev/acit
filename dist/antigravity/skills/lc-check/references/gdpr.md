# GDPR Reference

> **Disclaimer:** This is an informational summary, not legal advice. Always consult qualified legal counsel for binding guidance on GDPR compliance.

## 7 Principles (Article 5)

| # | Principle | What It Means for Software |
|---|-----------|---------------------------|
| 1 | **Lawfulness, fairness, transparency** | Valid legal basis for processing; clear privacy notices |
| 2 | **Purpose limitation** | Collect data only for specified, explicit purposes; no repurposing without consent |
| 3 | **Data minimisation** | Only collect what is strictly necessary for the stated purpose |
| 4 | **Accuracy** | Keep data up to date; provide mechanisms for users to correct their data |
| 5 | **Storage limitation** | Define retention periods; delete or anonymise data when no longer needed |
| 6 | **Integrity and confidentiality** | Appropriate security measures (encryption, access controls, audit logs) |
| 7 | **Accountability** | Demonstrate compliance: maintain records, conduct DPIAs, appoint DPO if required |

## 6 Lawful Bases (Article 6)

1. **Consent** — Freely given, specific, informed, unambiguous. Must be as easy to withdraw as to give. Cannot be bundled with T&Cs. Pre-ticked boxes are invalid.
2. **Contract** — Processing necessary to fulfil a contract with the data subject (e.g., delivering a purchased service).
3. **Legal obligation** — Processing required by EU/member state law (e.g., tax records, employment law).
4. **Vital interests** — Protecting someone's life. Rarely applicable in software contexts.
5. **Public task** — Processing necessary for a task in the public interest. Mainly government/public bodies.
6. **Legitimate interests** — Balancing test required (LIA). Cannot override fundamental rights. Document the assessment.

### Choosing a Lawful Basis — Software Checklist

- User account creation: typically **contract**
- Marketing emails: **consent** (explicit opt-in)
- Analytics: **legitimate interests** (with LIA) or **consent** depending on jurisdiction
- Fraud prevention: **legitimate interests**
- Cookie tracking: **consent** (ePrivacy Directive)

## Data Subject Rights

| Right | Article | Implementation Requirement |
|-------|---------|---------------------------|
| Access | 15 | Export user data in machine-readable format within 30 days |
| Rectification | 16 | Allow users to correct inaccurate personal data |
| Erasure ("right to be forgotten") | 17 | Delete user data on request; cascade to backups and third parties |
| Restriction | 18 | Ability to restrict (not delete) processing on request |
| Portability | 20 | Provide data in structured, commonly used, machine-readable format |
| Object | 21 | Opt-out mechanism for profiling and direct marketing |
| Automated decision-making | 22 | Right to human review of solely automated decisions with legal effects |

### Technical Implementation Patterns

- **Data export endpoint** — JSON/CSV export of all user PII
- **Deletion pipeline** — Soft delete -> purge from backups within 30 days -> notify third-party processors
- **Consent management** — Granular consent per purpose; versioned consent records with timestamp
- **Audit trail** — Log who accessed/modified PII, when, and why

## Data Protection Authority (DPA) Requirements

- **Register processing activities** (Article 30) — Maintain a Record of Processing Activities (RoPA)
- **Data Protection Impact Assessment** (Article 35) — Required for high-risk processing (profiling, large-scale sensitive data, systematic monitoring)
- **Data Protection Officer** (Articles 37-39) — Required if: public authority, large-scale monitoring, large-scale special category data
- **Breach notification** (Articles 33-34) — Notify supervisory authority within 72 hours; notify affected individuals if high risk
- **Cross-border transfers** (Chapter V) — Adequacy decision, SCCs, BCRs, or derogations required for non-EEA transfers

## Cookie Consent (ePrivacy Directive + GDPR)

### Categories

| Category | Consent Required | Examples |
|----------|-----------------|----------|
| Strictly necessary | No | Session cookies, CSRF tokens, load balancers |
| Functional | Yes | Language preferences, UI settings |
| Analytics | Yes | Google Analytics, Mixpanel, Hotjar |
| Marketing/Tracking | Yes | Ad retargeting, cross-site tracking |

### Technical Requirements

- **Prior consent** — No non-essential cookies before explicit consent
- **Granular control** — Per-category opt-in (not just "accept all")
- **Easy withdrawal** — Persistent settings panel; withdrawal must be as easy as giving consent
- **No cookie walls** — Cannot deny service access for refusing non-essential cookies (varies by jurisdiction)
- **Consent record** — Store proof: timestamp, categories accepted, version of cookie policy
- **Cookie banner** — Must identify controller, list purposes, link to full cookie policy

---

## CCPA/CPRA (California Consumer Privacy Act / California Privacy Rights Act)

> **Note:** CPRA amended and expanded CCPA effective January 1, 2023.

### Applicability

CCPA/CPRA applies to for-profit businesses that do business in California AND meet any of:
- Annual gross revenue >$25 million
- Buy, sell, or share personal information of 100,000+ California consumers, households, or devices
- Derive 50%+ of annual revenue from selling or sharing consumers' personal information

### Consumer Rights

| Right | Description | Implementation |
|-------|-------------|----------------|
| **Right to Know** | What personal information is collected, used, shared, and sold | Provide disclosure in privacy policy and on request within 45 days |
| **Right to Delete** | Request deletion of personal information | Deletion endpoint; cascade to service providers; verify identity |
| **Right to Opt-Out of Sale/Sharing** | Refuse sale or sharing of personal information | "Do Not Sell or Share My Personal Information" link on homepage |
| **Right to Correct** | Request correction of inaccurate personal information | Correction mechanism with verification |
| **Right to Limit Use of Sensitive PI** | Restrict use of sensitive personal information to specified purposes | "Limit the Use of My Sensitive Personal Information" link |
| **Right to Non-Discrimination** | Cannot deny service or charge different prices for exercising rights | Ensure equal service regardless of privacy choices |

### Opt-Out Requirements

- **"Do Not Sell or Share" link** — Must be a clear, conspicuous link on the homepage
- **Global Privacy Control (GPC)** — Must honor GPC browser signals as valid opt-out requests
- **Opt-out preference signals** — Process automated opt-out signals without requiring additional steps
- **Service providers vs. third parties** — Sharing data with third parties for cross-context behavioral advertising = "sharing" under CPRA

### Data Broker Registration

Businesses that meet the definition of a data broker (buy/sell personal information of consumers with whom they have no direct relationship) must:
- Register annually with the California Privacy Protection Agency (CPPA)
- Pay registration fees
- Provide a mechanism for consumers to opt out of the sale of their data

### Key Differences from GDPR

| Aspect | GDPR | CCPA/CPRA |
|--------|------|-----------|
| **Scope** | Any org processing EU resident data | For-profit businesses meeting thresholds |
| **Lawful basis** | Must establish one of 6 bases | No lawful basis requirement; focus on transparency and opt-out |
| **Consent model** | Opt-in for most processing | Opt-out for sale/sharing; opt-in for minors under 16 |
| **Enforcement** | Data Protection Authorities | California Privacy Protection Agency (CPPA) + private right of action for breaches |
| **Fines** | Up to 4% global turnover or 20M EUR | $2,500 per violation; $7,500 per intentional violation |

---

## HIPAA Quick Reference (for lc-check scope)

> **Note:** Full HIPAA coverage is in [data-security.md](data-security.md). This section provides the essentials for compliance checking.

### PHI Definition

Protected Health Information (PHI) is individually identifiable health information that is:
- Created or received by a covered entity or business associate
- Relates to past, present, or future physical or mental health condition, provision of health care, or payment for health care
- Identifies the individual or could reasonably be used to identify the individual

**18 HIPAA Identifiers:** Names, geographic data, dates, phone numbers, fax numbers, email addresses, SSN, medical record numbers, health plan beneficiary numbers, account numbers, certificate/license numbers, vehicle identifiers, device identifiers, URLs, IP addresses, biometric identifiers, full-face photos, any other unique identifying number or code.

### Covered Entities and Business Associates

| Entity Type | Definition | HIPAA Obligation |
|-------------|------------|------------------|
| **Covered entity** | Health plans, health care clearinghouses, health care providers who transmit health information electronically | Full HIPAA compliance |
| **Business associate** | A person or entity that performs functions involving PHI on behalf of a covered entity | Must sign a Business Associate Agreement (BAA) |
| **Subcontractor** | A business associate's subcontractor with PHI access | Also requires a BAA and must comply with HIPAA |

### Minimum Necessary Rule

- Access to PHI must be limited to the minimum necessary to accomplish the intended purpose
- Implement role-based access controls aligned with job functions
- De-identify data when full PHI is not required (Safe Harbor or Expert Determination method)

---

## Regulatory Comparison — Applicability Triggers

| Factor | GDPR | CCPA/CPRA | HIPAA |
|--------|------|-----------|-------|
| **Who it protects** | EU/EEA residents (data subjects) | California consumers | Patients / individuals whose PHI is held by covered entities |
| **Geographic trigger** | Processing EU/EEA resident data or offering services to EU | Doing business in California + meeting thresholds | Operating as or with a US covered entity |
| **Data type focus** | Personal data (broadly defined) | Personal information (broadly defined) | Protected Health Information (PHI) |
| **Consent model** | Opt-in (consent is one of 6 lawful bases) | Opt-out (sale/sharing); disclosure-focused | Authorization for uses beyond treatment/payment/operations |
| **Breach notification** | 72 hours to authority | Most expedient time to individuals | 60 days to individuals; 60 days to HHS |
| **Key penalty** | Up to 4% global turnover or 20M EUR | $2,500-$7,500 per violation | $100-$50,000 per violation; up to $1.5M/year per category |
