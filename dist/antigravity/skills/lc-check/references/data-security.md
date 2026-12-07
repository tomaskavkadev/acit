# Data Security Reference

> **Disclaimer:** This is an informational summary, not legal advice. Standards and certification requirements evolve. Consult qualified professionals for binding guidance.

## SOC 2

SOC 2 (System and Organization Controls 2) is an auditing framework by AICPA, based on five Trust Services Criteria.

### Trust Services Criteria

| Criterion | Focus | Key Software Requirements |
|-----------|-------|--------------------------|
| **Security** (required) | Protection against unauthorized access | Firewalls, IDS, MFA, encryption, access controls |
| **Availability** | System uptime and performance | SLAs, monitoring, DR/BCP, incident response |
| **Processing Integrity** | Accurate, complete, timely processing | Input validation, error handling, reconciliation |
| **Confidentiality** | Protection of confidential information | Encryption, access restrictions, data classification |
| **Privacy** | Personal information handling | Consent, collection limitation, use/retention/disposal policies |

### SOC 2 Type I vs Type II

- **Type I** — Point-in-time: controls are suitably designed at a specific date
- **Type II** — Over a period: controls are operating effectively over 6-12 months

### SOC 2 Readiness Assessment

#### Evidence Collection for Each Trust Service Criterion

| Criterion | Evidence Types | Where to Look |
|-----------|---------------|---------------|
| **Security** | Access control policies, MFA configuration, firewall rules, encryption settings, vulnerability scan reports | IAM configs, security group rules, TLS certificates, WAF rules |
| **Availability** | SLA documentation, uptime monitoring dashboards, DR/BCP plans, incident response procedures | Monitoring configs (Datadog, PagerDuty), runbooks, status pages |
| **Processing Integrity** | Input validation code, error handling patterns, data reconciliation reports, change management logs | Validation middleware, error boundaries, CI/CD pipeline configs |
| **Confidentiality** | Data classification scheme, encryption-at-rest configs, access restriction policies, NDA records | Database encryption settings, KMS configs, RBAC definitions |
| **Privacy** | Consent collection mechanisms, data retention schedules, privacy policy, data subject rights endpoints | Consent management code, cron jobs for data purging, API endpoints for data export/deletion |

### Software Compliance Checklist

- [ ] Access control: role-based (RBAC), principle of least privilege
- [ ] Authentication: MFA enforced for all privileged accounts
- [ ] Encryption: TLS 1.2+ in transit, AES-256 at rest
- [ ] Logging: centralized, tamper-evident audit logs retained 1+ year
- [ ] Change management: documented approval process, version control
- [ ] Vulnerability management: regular scanning, patching within defined SLAs
- [ ] Incident response: documented plan, tested annually
- [ ] Vendor management: third-party risk assessments
- [ ] Employee security: background checks, security awareness training
- [ ] Monitoring: real-time alerting for security events

## ISO 27001

ISO/IEC 27001 is the international standard for Information Security Management Systems (ISMS).

### Core Requirements (Clauses 4-10)

| Clause | Requirement | Implementation |
|--------|-------------|----------------|
| 4 | Context of the organization | Define scope, interested parties, ISMS boundaries |
| 5 | Leadership | Management commitment, security policy, roles/responsibilities |
| 6 | Planning | Risk assessment methodology, risk treatment plan, security objectives |
| 7 | Support | Resources, competence, awareness, communication, documented information |
| 8 | Operation | Risk assessment execution, risk treatment implementation |
| 9 | Performance evaluation | Monitoring, internal audit, management review |
| 10 | Improvement | Nonconformity handling, corrective action, continual improvement |

### Annex A Controls (Selected — Software Relevant)

| Control | Area | Requirement |
|---------|------|-------------|
| A.5.1 | Policies | Information security policy documented and communicated |
| A.6.1 | Organization | Roles and responsibilities defined |
| A.8.1 | Asset management | Information asset inventory maintained |
| A.8.2 | Classification | Data classification scheme (public, internal, confidential, restricted) |
| A.8.10 | Information deletion | Secure deletion when no longer required |
| A.8.24 | Cryptography | Encryption policy for data at rest and in transit |
| A.8.25 | Secure development | Secure SDLC, code review, security testing |
| A.8.28 | Secure coding | Coding standards, static analysis, dependency scanning |
| A.8.9 | Configuration management | Hardened configurations, infrastructure as code |
| A.5.23 | Cloud services | Cloud security controls, shared responsibility model |

---

## HIPAA (Health Insurance Portability and Accountability Act)

> **Disclaimer:** This is an informational summary for compliance checking purposes. HIPAA is complex and jurisdiction-specific. Always consult qualified legal and compliance professionals.

### PHI Definition

Protected Health Information (PHI) includes any individually identifiable health information that is transmitted or maintained in any form by a covered entity or business associate. ePHI refers to PHI in electronic form.

### 18 HIPAA Identifiers

| # | Identifier | # | Identifier |
|---|-----------|---|-----------|
| 1 | Names | 10 | Account numbers |
| 2 | Geographic data (smaller than state) | 11 | Certificate/license numbers |
| 3 | Dates (except year) related to individual | 12 | Vehicle identifiers and serial numbers |
| 4 | Phone numbers | 13 | Device identifiers and serial numbers |
| 5 | Fax numbers | 14 | Web URLs |
| 6 | Email addresses | 15 | IP addresses |
| 7 | Social Security numbers | 16 | Biometric identifiers |
| 8 | Medical record numbers | 17 | Full-face photographs |
| 9 | Health plan beneficiary numbers | 18 | Any other unique identifying number/code |

### Covered Entities

| Entity Type | Examples |
|-------------|----------|
| **Health plans** | Health insurance companies, HMOs, Medicare, Medicaid |
| **Health care clearinghouses** | Entities that process health information from nonstandard to standard format |
| **Health care providers** | Doctors, clinics, hospitals, pharmacies (who transmit health info electronically) |

### Business Associate Agreements (BAAs)

A BAA is required whenever a business associate creates, receives, maintains, or transmits PHI on behalf of a covered entity. The BAA must include:

- Description of permitted and required uses of PHI
- Agreement not to use or disclose PHI beyond contract terms
- Requirement to implement appropriate safeguards
- Requirement to report breaches and security incidents
- Obligation to return or destroy PHI at contract termination
- Subcontractor requirements (flow-down of BAA terms)

### Minimum Necessary Rule

Access to PHI must be limited to the minimum necessary to accomplish the intended purpose:

| Scenario | Minimum Necessary Application |
|----------|------------------------------|
| Internal access | Role-based access; staff see only PHI needed for their job function |
| Disclosure to business associates | Share only the PHI required for the contracted service |
| Research | Use de-identified data when possible; limited data sets with DUA |
| Treatment exception | Minimum necessary does NOT apply to treatment purposes |

### HIPAA Security Rule — Technical Safeguards

| Safeguard | Requirement | Implementation |
|-----------|-------------|----------------|
| **Access control** | Unique user identification, emergency access, automatic logoff, encryption | User-level authentication, session timeouts, ePHI encryption |
| **Audit controls** | Record and examine access to ePHI | Audit logs for all PHI access, tamper-evident logging |
| **Integrity** | Protect ePHI from improper alteration or destruction | Checksums, version control, backup verification |
| **Authentication** | Verify identity of persons seeking ePHI access | MFA, certificate-based authentication |
| **Transmission security** | Guard against unauthorized access during transmission | TLS 1.2+, VPN for remote access, encrypted email |

### De-Identification Methods

| Method | Description | When to Use |
|--------|-------------|-------------|
| **Safe Harbor** | Remove all 18 identifiers; no actual knowledge of re-identification | When all identifiers can be removed and dataset is large enough |
| **Expert Determination** | Statistical/scientific expert certifies re-identification risk is very small | When some identifiers must be retained for data utility |

---

## Data Retention

### Principles

1. **Define retention periods** — Every data category must have a documented retention schedule
2. **Legal minimums** — Some data must be kept for minimum periods (tax: 7 years, employment: varies)
3. **Purpose expiry** — Delete data when the purpose for collection has been fulfilled
4. **Automated enforcement** — Implement technical controls, not just policy

### Common Retention Periods

| Data Type | Typical Retention | Regulatory Driver |
|-----------|-------------------|-------------------|
| Financial/tax records | 7 years | Tax law (varies by jurisdiction) |
| Employment records | 3-7 years post-termination | Employment law |
| User account data | Duration of account + 30 days | Contract/GDPR |
| Server logs | 90 days - 1 year | Security best practice |
| Audit logs | 1-7 years | SOC 2 / ISO 27001 |
| Backup data | 30-90 days | Business continuity |
| Marketing consent records | Duration of consent + 3 years | GDPR accountability |
| Medical records (HIPAA) | 6 years from creation or last effective date | HIPAA |

### Technical Implementation

- Automated retention jobs (cron/scheduler-based purge)
- Soft delete with hard purge after retention period
- Backup rotation aligned with retention schedule
- Retention metadata on database records (created_at, expires_at, retention_policy)
- Annual retention review process

## Encryption Requirements

### In Transit

| Standard | Minimum | Recommended |
|----------|---------|-------------|
| TLS | 1.2 | 1.3 |
| Cipher suites | AES-128-GCM | AES-256-GCM, ChaCha20-Poly1305 |
| Key exchange | ECDHE (P-256) | ECDHE (P-384), X25519 |
| Certificate | RSA 2048-bit | RSA 4096-bit or ECDSA P-256 |
| HSTS | Required | max-age >= 1 year, includeSubDomains |

### At Rest

| Data Type | Minimum Encryption | Notes |
|-----------|--------------------|-------|
| PII / sensitive data | AES-256 | Column-level or application-layer encryption recommended |
| Database | AES-256-XTS (TDE) | Transparent data encryption as baseline |
| File storage | AES-256 | Server-side encryption (SSE) at minimum |
| Backups | AES-256 | Encrypted before transfer; encryption keys stored separately |
| Secrets/keys | Hardware Security Module (HSM) or KMS | Never store in code, env vars, or config files |
| ePHI (HIPAA) | AES-256 | Encryption is addressable but strongly recommended; document rationale if not implemented |

### Key Management

- Key rotation: at least annually, or on compromise
- Key separation: different keys for different purposes/environments
- Access control: least privilege for key access
- Key escrow: documented recovery procedures
- KMS integration: AWS KMS, GCP Cloud KMS, Azure Key Vault, HashiCorp Vault

### Hashing

| Use Case | Algorithm | Notes |
|----------|-----------|-------|
| Passwords | bcrypt / scrypt / Argon2id | Cost factor >= 12 for bcrypt; never use MD5/SHA for passwords |
| Integrity verification | SHA-256 / SHA-3 | For checksums, signatures |
| Token generation | CSPRNG | Use crypto-grade random; never Math.random() |

## Quick Assessment Questions

When checking a project for data security compliance:

1. Is access control role-based with least privilege?
2. Is MFA enforced for privileged and administrative accounts?
3. Is all data encrypted in transit (TLS 1.2+) and at rest (AES-256)?
4. Are secrets managed via a dedicated secrets manager (not in code)?
5. Are audit logs centralized, tamper-evident, and retained appropriately?
6. Is there a documented incident response plan?
7. Are dependencies scanned for vulnerabilities?
8. Is there a data retention schedule enforced by technical controls?
9. Are backups encrypted and tested for recovery?
10. Is there a change management process with approvals?
11. If PHI is involved, are BAAs in place with all business associates?
12. If PHI is involved, is the minimum necessary rule enforced via RBAC?
