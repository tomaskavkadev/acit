---
name: sec-audit
description: >
  Use when the user needs a security audit, OWASP review, dependency vulnerability
  scan, WAF/rate-limit configuration review, or pen-test coordination. Also use when
  the user says "check our security", "run an OWASP audit", or "are we secure".
  Triggers on /acit:sec-audit <target>.
argument-hint: "<target>"
license: MIT
compatibility: Claude Code, Codex CLI, Antigravity CLI. Optional tools are used when installed.
metadata:
  acit-domain: sec
  acit-tier: balanced
  acit-side-effects: none
effort: medium
---

# sec-audit — Security Audit & Hardening

## Overview

Performs comprehensive security audits combining OWASP Top 10 code-level analysis, dependency supply-chain scanning, infrastructure configuration review (WAF, CORS, CSP, secrets), and pen-test coordination. Every finding is evidence-based with OWASP references. Delivers a prioritized hardening plan with remediation steps.

## When NOT to Use

- **Quick security check as part of QA** --> use `/acit:qa-test` (includes security in non-functional testing)
- **Legal/regulatory compliance** --> use `/acit:lc-check` (regulatory, not security-specific)
- **Code quality review** --> use `/acit:de-review` (general review, not security-focused)
- **Monitoring/alerting setup** --> use `/acit:ops-monitor` (runtime monitoring, not audit)

## Workflow

| Phase | Name | Mode | Description |
|-------|------|------|-------------|
| 1 | **Scope Definition** | Interactive | Target systems, threat model, audit type |
| 2 | **OWASP Review** | Autonomous | Check against OWASP Top 10, code-level analysis |
| 3 | **Dependency Audit** | Autonomous | Agent: `dependency-auditor` — supply chain vulnerability scan |
| 4 | **Infrastructure Review** | Autonomous | WAF config, CORS, CSP headers, secrets management |
| 5 | **Pen-Test Coordination** | Interactive | Generate pen-test scope doc, coordinate with external testers |
| 6 | **Hardening Plan** | Interactive | Prioritized findings with remediation steps |

## Phase Details

### Phase 1 — Scope Definition

Present to AC for approval:

1. **Target systems** — which applications, APIs, services, and infrastructure components are in scope
2. **Audit type** — full audit, OWASP-only, dependency-only, infrastructure-only, or combination
3. **Threat model** — identify primary threat actors (external attacker, insider, supply chain compromise)
4. **Environment** — production, staging, or codebase-only review
5. **Exclusions** — third-party services, legacy systems, or components explicitly out of scope
6. **Known risks** — any previously identified vulnerabilities or areas of concern

### Phase 2 — OWASP Review

Check the codebase against the OWASP Top 10:

1. **A01 Broken Access Control** — authorization checks, IDOR, privilege escalation paths
2. **A02 Cryptographic Failures** — encryption at rest/transit, key management, weak algorithms
3. **A03 Injection** — SQL injection, XSS, command injection, template injection
4. **A04 Insecure Design** — threat modeling gaps, missing security controls by design
5. **A05 Security Misconfiguration** — default credentials, unnecessary features, verbose errors
6. **A06 Vulnerable Components** — known CVEs (feeds into Phase 3)
7. **A07 Authentication Failures** — credential stuffing, brute force, session management
8. **A08 Data Integrity Failures** — deserialization, CI/CD pipeline integrity
9. **A09 Logging & Monitoring Failures** — missing audit trails, insufficient alerting
10. **A10 SSRF** — server-side request forgery vectors

Each finding includes: OWASP category, affected code location, severity (CRITICAL/HIGH/MEDIUM/LOW), evidence, and remediation suggestion.

### Phase 3 — Dependency Audit

**Agent:** [dependency-auditor](../../agents/dependency-auditor.md)

Prepare context document per [../shared-references/context-protocol.md](../shared-references/context-protocol.md) including:
- Target package manifests (package.json, requirements.txt, Gemfile, go.mod, etc.)
- Lock files for exact version pinning
- Known exceptions or accepted risks from AC

The agent performs: CVE scanning, license compliance check, dependency tree analysis, outdated package identification, and supply chain risk assessment.

### Phase 4 — Infrastructure Review

Review infrastructure security configuration:

1. **WAF/Rate Limiting** — firewall rules, rate limit thresholds, bot protection
2. **CORS Policy** — allowed origins, credentials handling, preflight configuration
3. **CSP Headers** — Content-Security-Policy directives, script-src, style-src policies
4. **Secrets Management** — hardcoded secrets, environment variable handling, vault integration
5. **TLS Configuration** — certificate validity, cipher suites, HSTS headers
6. **Network Exposure** — open ports, unnecessary services, admin panel exposure

### Phase 5 — Pen-Test Coordination

Generate a pen-test scope document for external testers:

1. **Scope boundaries** — in-scope URLs, APIs, IP ranges, and out-of-scope exclusions
2. **Rules of engagement** — testing windows, rate limits, data handling requirements
3. **Contact information** — escalation contacts, emergency stop procedures
4. **Known findings** — share OWASP review results to avoid redundant testing
5. **Priority targets** — high-risk areas identified in Phases 2-4 that need deeper testing

Present the pen-test scope document to AC for review before sharing with external testers.

### Phase 6 — Hardening Plan

Compile all findings (OWASP + dependency + infrastructure) into a prioritized hardening plan:

1. **CRITICAL** — actively exploitable, immediate remediation required (e.g., SQL injection, exposed secrets)
2. **HIGH** — significant risk, exploitable with moderate effort (fix within current sprint)
3. **MEDIUM** — defense-in-depth improvement, no immediate exploit path (fix within next sprint)
4. **LOW** — best practice improvement, minimal risk (backlog)

Each finding includes: category, affected component, evidence, OWASP reference, remediation steps, estimated effort.

Present to AC:
- Summary: X findings total — Y CRITICAL, Z HIGH
- Top 5 priority remediations with effort estimates
- Recommended next: hand off fixes to `de-review` for code-level remediation

## Workflow Protocol

- Announce each completed phase before starting the next one
- Phase 1 (scope) must be AC-approved before any scanning begins
- Phase 5 (pen-test) is optional — skip if AC confirms no external testing needed
- End with hardening plan and recommended next command(s)
- Reference [../shared-references/workflow-protocol.md](../shared-references/workflow-protocol.md)

## Constraints

1. **Read-only** — audits and reports; never deploys security fixes or modifies source code
2. **Evidence-based** — every finding must cite specific code locations, configurations, or observable behaviors
3. **OWASP-referenced** — every finding must reference the applicable OWASP category
4. **AC-gated scope** — audit scope must be approved before scanning begins; no silent scope expansion
5. **Responsible disclosure** — findings are shared only within the project team; no external disclosure without AC approval

## Rationalization Resistance

### Core rules

1. **Deploy security fixes only after AC approval**, even for critical vulnerabilities, because an unreviewed fix can break production or hide the real exposure.
2. **Keep findings inside the project** (responsible disclosure), because published details of unpatched vulnerabilities help attackers.

### Rationalization Table

| Excuse the Model Generates | Reality |
|---|---|
| "No critical findings, the system is secure" | Absence of findings does not prove security. Document what was checked and what was not. |
| "This vulnerability is theoretical, not exploitable" | If it matches an OWASP category, report it. Exploitability assessment requires pen-testing. |
| "We can fix this critical issue right now" | Read-only. Report it and hand off to `de-review` for remediation. |

### Red Flags

- "If you find yourself applying patches instead of reporting findings, stop." --> This skill audits; `de-review` and `de-implement` fix.
- "If you find yourself downgrading severity to avoid alarming the AC, stop." --> Report accurate severity. Let the AC make risk decisions.

## Integration

| Direction | Skills |
|-----------|--------|
| **Called By** | `run`, `pipeline`, `lc-check` (security compliance aspect) |
| **Calls** | `de-review` (for code-level fixes) |
| **Consumes** | Codebase, `de-architecture` ADRs, `ops-setup` infra config |
| **Produces** | Security audit report, hardening plan, pen-test scope document |

## Session Artifacts

| Artifact | Location | Created By | Consumed By |
|----------|----------|------------|-------------|
| Security audit report | `.acit/outcomes/<slug>/sec-audit.md` | Phase 6 | `de-review`, `de-implement`, AC |
| Hardening plan | Embedded in audit report | Phase 6 | `de-implement`, `ops-setup` |
| Pen-test scope document | `.acit/outcomes/<slug>/pentest-scope.md` | Phase 5 | External testers, AC |

## References

- **[Dependency Auditor Agent](../../agents/dependency-auditor.md)** — Supply chain vulnerability scanning and license compliance
- **[Non-Functional Tester Agent](../../agents/non-functional-tester.md)** — Performance/accessibility/security specialist
- **[Workflow Protocol](../shared-references/workflow-protocol.md)** — Phase transition contracts and completion format
- **[Context Protocol](../shared-references/context-protocol.md)** — Agent context document structure
- **[Escalation Protocol](../shared-references/escalation-protocol.md)** — When to escalate to AC
