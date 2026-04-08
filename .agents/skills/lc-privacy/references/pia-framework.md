# PIA Framework

## Data Flow Mapping

### Methodology

For each personal data element, document the full lifecycle:

```
Collection → Storage → Processing → Sharing → Retention → Disposal
```

### Data Mapping Methodology

#### Step 1: Data Inventory

Create a comprehensive inventory of all personal data in the system:

1. **Automated discovery** — Scan database schemas, API definitions, form components, and configuration files for PII patterns
2. **Manual review** — Interview stakeholders to identify data not captured in code (e.g., offline processes, verbal data collection)
3. **Classification** — Categorize each data element by sensitivity level (public, internal, confidential, restricted)
4. **Documentation** — Record each element in the Data Element Inventory format below

#### Step 2: Processing Activities Register

Document each processing activity:

| Field | Description |
|-------|-------------|
| **Activity ID** | Unique identifier (PA-001, PA-002, etc.) |
| **Activity name** | Descriptive name (e.g., "User registration", "Newsletter sending") |
| **Purpose** | Why the processing is performed |
| **Lawful basis** | Legal ground (consent, contract, legitimate interest, etc.) |
| **Data categories** | Types of personal data processed |
| **Data subjects** | Categories of individuals affected |
| **Recipients** | Who receives the data (internal teams, third parties) |
| **Transfers** | Cross-border transfers and mechanisms used |
| **Retention** | How long data is retained |
| **Technical measures** | Security controls in place |

#### Step 3: Data Flow Diagrams

Trace data from collection through processing to storage and disposal:

1. Map each entry point (forms, APIs, imports, third-party feeds)
2. Follow data through internal processing steps (transformation, enrichment, analytics)
3. Identify all storage locations (databases, caches, logs, backups)
4. Document outbound flows (API responses, exports, third-party sharing)
5. Mark deletion/anonymization points

### Data Flow Diagram Format

Use the following structure for each data flow:

```
[Source] ---(data element)---> [Processing Step] ---(output)---> [Destination]
                                      |
                                      v
                                  [Storage]
```

### Data Element Inventory

For each data element, record:

| Field | Description |
|-------|-------------|
| **Element** | Name of the data (e.g., email address, IP address) |
| **Category** | Classification (identifier, financial, health, biometric, behavioral) |
| **Subjects** | Who the data belongs to (customers, employees, minors) |
| **Source** | How it is collected (form input, API, automated collection, third party) |
| **Lawful Basis** | Legal ground for processing (consent, contract, legitimate interest, legal obligation) |
| **Storage Location** | Where it resides (database table, file system, third-party service) |
| **Encryption** | At rest and in transit protections |
| **Access Controls** | Who can access and under what conditions |
| **Retention Period** | How long it is kept |
| **Disposal Method** | How it is deleted (soft delete, hard delete, anonymization) |

### Data Categories

Standard categories to check for in any project:

- **Direct identifiers** — name, email, phone, address, government ID
- **Indirect identifiers** — IP address, device fingerprint, cookie ID, user agent
- **Financial** — payment card, bank account, transaction history
- **Health** — medical records, fitness data, disability status
- **Biometric** — fingerprint, facial recognition, voice print
- **Behavioral** — browsing history, purchase patterns, location tracking
- **Communications** — messages, call logs, email content
- **Employment** — salary, performance reviews, background checks
- **Sensitive** — racial/ethnic origin, political opinions, religious beliefs, sexual orientation

---

## Cross-Border Transfer Mechanisms

### Standard Contractual Clauses (SCCs)

Pre-approved contractual terms adopted by the European Commission for transferring personal data outside the EU/EEA:

- **Module 1** — Controller to Controller
- **Module 2** — Controller to Processor (most common for SaaS)
- **Module 3** — Processor to Processor
- **Module 4** — Processor to Controller

**Implementation requirements:**
- Execute the appropriate SCC module between parties
- Conduct a Transfer Impact Assessment (TIA) for the destination country
- Implement supplementary measures if the TIA reveals inadequate protection
- Document the assessment and keep it available for supervisory authorities

### Adequacy Decisions

Countries that the European Commission has determined provide adequate data protection:

- Transfers to adequate countries do not require additional safeguards
- Current adequacy decisions cover: Andorra, Argentina, Canada (commercial), Faroe Islands, Guernsey, Israel, Isle of Man, Japan, Jersey, New Zealand, Republic of Korea, Switzerland, UK, Uruguay
- The EU-US Data Privacy Framework covers US organizations that self-certify

### Binding Corporate Rules (BCRs)

Internal policies for multinational companies approved by a lead supervisory authority:

- Cover intra-group transfers across all group entities
- Require approval by a lead Data Protection Authority
- Must include enforceable data subject rights
- Typically 12-18 months to obtain approval

### Derogations (Article 49 GDPR)

Transfers based on specific situations when no other mechanism is available:

| Derogation | Condition |
|------------|-----------|
| Explicit consent | Data subject explicitly consented after being informed of risks |
| Contract performance | Transfer necessary for contract between data subject and controller |
| Public interest | Transfer necessary for important reasons of public interest |
| Legal claims | Transfer necessary for establishment or defense of legal claims |
| Vital interests | Transfer necessary to protect vital interests when consent is impossible |

---

## DPIA Triggers and Process

### When a DPIA Is Required

A Data Protection Impact Assessment is mandatory when processing is likely to result in high risk. Triggers include:

| Trigger | Examples |
|---------|----------|
| **Automated decision-making** with legal/significant effects | Credit scoring, automated hiring decisions, algorithmic profiling |
| **Large-scale processing** of special category data | Health data platforms, biometric databases, criminal records processing |
| **Systematic monitoring** of publicly accessible areas | CCTV with facial recognition, public WiFi tracking |
| **Combining datasets** from different sources | Merging CRM with analytics data in unexpected ways |
| **Vulnerable data subjects** | Children's apps, employee monitoring, patient data |
| **Innovative technologies** | AI/ML for decision-making, IoT data collection, blockchain identity |
| **Cross-border processing** at scale | Pan-EU data processing operations |

### DPIA Process

1. **Describe the processing** — Purpose, scope, context, data flows
2. **Assess necessity and proportionality** — Is the processing necessary? Could less data achieve the same purpose?
3. **Identify and assess risks** — Use the Risk Assessment Matrix below
4. **Identify mitigation measures** — Technical and organizational controls
5. **Document and review** — Record the assessment; review when processing changes
6. **Consult supervisory authority** — If residual risk remains high after mitigation (Article 36)

---

## Risk Assessment Matrix

### Likelihood Scale

| Score | Level | Criteria |
|-------|-------|----------|
| 1 | **Rare** | Requires multiple unlikely failures; no historical precedent |
| 2 | **Unlikely** | Possible but controls are strong; limited attack surface |
| 3 | **Possible** | Known attack vectors exist; controls are moderate |
| 4 | **Likely** | Weak controls or broad exposure; similar breaches have occurred elsewhere |
| 5 | **Almost Certain** | Minimal controls; data is broadly accessible or frequently targeted |

### Severity Scale

| Score | Level | Criteria |
|-------|-------|----------|
| 1 | **Negligible** | Minimal impact; data is non-sensitive or already public |
| 2 | **Minor** | Temporary inconvenience to data subjects; easily remediated |
| 3 | **Moderate** | Significant distress or financial impact; recovery requires effort |
| 4 | **Major** | Serious harm — identity theft, discrimination, financial loss |
| 5 | **Severe** | Irreversible harm — physical safety, life-altering consequences |

### Risk Score Calculation

```
Risk Score = Likelihood x Severity
```

| Score Range | Risk Level | Action Required |
|-------------|------------|-----------------|
| 1-4 | **Low** | Accept or monitor; document rationale |
| 5-9 | **Medium** | Implement additional controls; review within 6 months |
| 10-15 | **High** | Prioritize mitigation; escalate to privacy officer |
| 16-25 | **Critical** | Immediate action required; consider halting processing |

### Risk Heat Map

```
Severity →    1          2          3          4          5
Likelihood
    5      Medium(5)  High(10)   High(15)   Crit(20)   Crit(25)
    4      Low(4)     Medium(8)  High(12)   High(16)   Crit(20)
    3      Low(3)     Medium(6)  Medium(9)  High(12)   High(15)
    2      Low(2)     Low(4)     Medium(6)  Medium(8)  High(10)
    1      Low(1)     Low(2)     Low(3)     Low(4)     Medium(5)
```

---

## Privacy Engineering Patterns

### Data Minimization

- Collect only what is necessary for the stated purpose
- Remove unused data fields from forms and APIs
- Implement automatic data expiry and cleanup
- Audit data collection points quarterly

### Pseudonymization

- Replace direct identifiers with artificial keys (UUIDs, hashed tokens)
- Store the mapping table separately with restricted access controls
- Use different pseudonyms for different processing purposes
- Ensure pseudonymization is reversible only with the mapping table

### Encryption

#### At Rest
- Encrypt personal data at rest (AES-256 or equivalent)
- Use field-level encryption for highly sensitive data (health, financial, biometric)
- Manage encryption keys separately from encrypted data
- Rotate encryption keys at least annually

#### In Transit
- Enforce TLS 1.2+ for all data in transit
- Use certificate pinning for mobile applications
- Encrypt data before transmission to third parties
- Use end-to-end encryption for communications data

### Purpose Limitation (Technical Enforcement)

- Separate data stores per processing purpose when feasible
- Implement access controls aligned with processing purposes
- Log and audit access by purpose to detect misuse
- Use database views or API scopes to enforce purpose boundaries

---

## Mitigation Strategies

### By Risk Category

#### Access Control
- Apply principle of least privilege
- Implement role-based access control (RBAC)
- Log and audit all access to personal data
- Require multi-factor authentication for sensitive data access

#### Anonymization and Pseudonymization
- Pseudonymize data where full identification is not required
- Use k-anonymity, l-diversity, or differential privacy for analytics
- Ensure anonymization is irreversible and resistant to re-identification

#### Consent Management
- Implement granular consent collection (per purpose)
- Provide clear, accessible consent withdrawal mechanisms
- Record and audit consent timestamps and scope
- Separate consent from service provision where legally required

#### Incident Response
- Define breach notification procedures and timelines
- Identify reporting obligations by jurisdiction (e.g., 72 hours for GDPR)
- Maintain an incident response plan with assigned roles
- Conduct regular breach simulation exercises

#### Third-Party Management
- Audit third-party data processing agreements (DPAs)
- Verify sub-processor compliance
- Implement data sharing controls and monitoring
- Review third-party access periodically

### Prioritization Framework

Rank mitigations by:

1. **Risk reduction** — How much does the residual risk decrease?
2. **Implementation effort** — Low/Medium/High effort and cost
3. **Regulatory alignment** — Does it address a specific compliance gap?
4. **Timeline** — Immediate (days), short-term (weeks), medium-term (months)

### Mitigation Record Format

| Field | Description |
|-------|-------------|
| **ID** | Mitigation identifier (M-001, M-002, etc.) |
| **Risk Addressed** | Which risk(s) this mitigates |
| **Description** | What the mitigation involves |
| **Priority** | Critical / High / Medium / Low |
| **Effort** | Low / Medium / High |
| **Timeline** | Immediate / Short-term / Medium-term |
| **Owner** | Responsible party or team |
| **Status** | Proposed / In Progress / Implemented / Verified |

---

## Privacy by Design Implementation

### Applying the 7 Principles

| Principle | Design Questions | Implementation Check |
|-----------|-----------------|---------------------|
| **Proactive not reactive** | Have we identified privacy risks before building? | Privacy review in design phase; threat modeling includes privacy |
| **Privacy as default** | Does the system protect privacy without user action? | Strictest privacy settings by default; data collection off until opted in |
| **Embedded in design** | Is privacy part of the architecture? | Privacy requirements in technical specs; not a post-launch add-on |
| **Full functionality** | Are we avoiding false privacy-vs-functionality trade-offs? | Both privacy and utility goals met; no degraded experience for privacy-conscious users |
| **End-to-end security** | Is data protected throughout its lifecycle? | Encryption, access controls, and retention enforcement at every stage |
| **Visibility and transparency** | Can users and auditors verify our claims? | Audit logs, transparency reports, open documentation |
| **User-centric** | Are individual privacy interests centered in decisions? | User controls, clear consent, easy rights exercise |

---

## Regulatory Reference

### Key Frameworks

| Framework | Jurisdiction | Key Requirements |
|-----------|-------------|-----------------|
| **GDPR** | EU/EEA | Lawful basis, data minimization, right to erasure, DPIAs for high-risk processing, 72-hour breach notification |
| **CCPA/CPRA** | California, USA | Right to know, right to delete, right to opt-out of sale, reasonable security |
| **HIPAA** | USA (health) | PHI safeguards, minimum necessary standard, business associate agreements |
| **PIPEDA** | Canada | Consent, limiting collection, accountability, openness |
| **LGPD** | Brazil | Lawful basis, DPO appointment, international transfer restrictions |
| **POPIA** | South Africa | Conditions for lawful processing, prior authorization for special data |

### When a Full DPIA Is Required (GDPR Article 35)

A Data Protection Impact Assessment is mandatory when processing is likely to result in high risk, including:

- Systematic and extensive profiling with significant effects
- Large-scale processing of special category data
- Systematic monitoring of publicly accessible areas
- Automated decision-making with legal or significant effects
- Combining datasets from different sources
- Processing data of vulnerable subjects (children, employees)
- Innovative use of new technologies
