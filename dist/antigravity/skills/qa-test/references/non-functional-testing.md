# Phase 6: Non-Functional Testing — qa-test

## Phase 6: Non-Functional Testing

**Agent:** [non-functional-tester](../../../agents/non-functional-tester.md)
Prepare context document per [shared-references/context-protocol.md](../../shared-references/context-protocol.md).

**Goal:** Execute performance, accessibility, and security test scenarios with measurable, threshold-based results.

The non-functional tester receives:
- The locked test plan from Phase 4
- The implemented code and deployment configuration
- The NFRs from the requirements spec

### Performance Testing

For targets and methods, read [references/performance-benchmarks.md](performance-benchmarks.md).

- Core Web Vitals measurement
- API response time profiling
- Bundle size analysis
- Memory and CPU profiling under load
- Load testing with k6

### Accessibility Testing

For the WCAG checklist and tools, read [references/accessibility-checklist.md](accessibility-checklist.md).

- Automated accessibility scan (axe, pa11y, or equivalent)
- Keyboard navigation verification via `agent-browser`
- Screen reader compatibility check
- Color contrast validation
- Visual regression via `agent-browser screenshot --full`

### Security Testing

For the OWASP test cases and patterns, read [references/security-testing.md](security-testing.md).

- Input validation testing
- Authentication and authorization checks
- Dependency vulnerability scan
- Security header verification
- API contract testing with Pact

### Output

A categorized findings report:

| Category | Check | Result | Value | Threshold | Severity | Details |
|----------|-------|--------|-------|-----------|----------|---------|
| Perf | LCP | PASS | 1.8s | < 2.5s | — | Measured on /dashboard |
| A11y | Color contrast | FAIL | 3.2:1 | >= 4.5:1 | HIGH | Button text on hero section |
| Security | XSS | PASS | No violations | 0 violations | — | All user inputs escaped |

---

For browser-based verification, read [references/browser-testing.md](browser-testing.md). Use `agent-browser` CLI for all web UI testing — never Playwright, Puppeteer, Cypress, or Selenium.

---

