# Testing Strategy

Framework for building test strategies: the test pyramid, test types, prioritization methods, coverage targets, test data management, and environment planning.

---

## The Test Pyramid

Structure tests in layers. More tests at the base (fast, cheap, isolated), fewer at the top (slow, expensive, integrated).

```
        /  E2E  \          Few — validate critical user journeys
       / Integration \     Some — verify component interactions
      /     Unit       \   Many — cover logic, edge cases, boundaries
```

### Layer Characteristics

| Layer | Speed | Scope | Isolation | Quantity | Flakiness Risk |
|-------|-------|-------|-----------|----------|----------------|
| **Unit** | < 50ms each | Single function/module | Fully isolated, mocked deps | 70-80% of tests | Low |
| **Integration** | < 2s each | 2+ components | Real deps where practical | 15-25% of tests | Medium |
| **E2E** | < 30s each | Full user flow | Real environment | 5-10% of tests | High |

### When to Break the Pyramid

Sometimes the pyramid does not apply:

- **Pure API services** — integration tests matter more than unit tests; the value is in the contract between services
- **UI-heavy applications** — component tests and visual regression tests may replace some unit tests
- **Data pipelines** — integration tests against real data shapes catch more bugs than unit tests with mocked data

Adjust the ratio, but always explain why you deviated.

---

## Test Types

<test_category name="unit">

### Unit Tests

Test individual functions, methods, or classes in isolation.

**What to test:**
- Pure logic and transformations
- Edge cases: empty input, null, max values, negative numbers, type boundaries
- Error handling: does the function throw/return the right error for invalid input?
- State transitions: given state A and input B, result is state C

**What NOT to unit test:**
- Simple getters/setters with no logic
- Framework boilerplate (router config, dependency injection wiring)
- Third-party library behavior

</test_category>

<test_category name="integration">

### Integration Tests

Test the interaction between two or more components.

**What to test:**
- API endpoint -> handler -> database round-trip
- Service A calls Service B and handles the response
- Message queue producer -> consumer -> side effect
- Authentication middleware -> protected route -> authorized response

**Test boundaries:**
- Use real databases (containerized) when practical
- Mock external third-party services (payment gateways, email providers)
- Verify both success and failure paths across the boundary

</test_category>

<test_category name="e2e">

### E2E Tests

Test complete user journeys through the application using `agent-browser`.

**What to test:**
- Critical user flows: signup, login, core feature, payment, logout
- Multi-step workflows that span multiple pages/screens
- Flows involving external system integration

**How to execute with agent-browser:**

```bash
# Navigate to the starting point
agent-browser open http://localhost:3000/signup

# Take a snapshot to see interactive elements
agent-browser snapshot -i

# Fill out the signup form
agent-browser fill @e1 "newuser@example.com"
agent-browser fill @e2 "SecurePass123!"
agent-browser click @e3

# Verify redirect and success state
agent-browser snapshot -i
agent-browser errors
```

**Keep E2E tests focused:**
- One flow per test — do not chain unrelated assertions
- Use `agent-browser snapshot -i` to get element references — never hardcode CSS selectors
- Check `agent-browser errors` after each major interaction — do not ignore console errors

</test_category>

<test_category name="smoke">

### Smoke Tests

Quick sanity checks that the system is up and core functionality works.

**When to run:** After deployment, before promoting to the next environment.

**What to include:**
- Application starts without errors
- Health check endpoint returns 200
- Core page loads (verify with `agent-browser open` + `agent-browser snapshot -i`)
- Authentication flow completes
- Primary database connection works

</test_category>

<test_category name="browser_ui">

### Browser-Based UI Testing

Tests the application through a real browser using `agent-browser`, simulating user interactions. Catches issues that unit and integration tests miss: broken renders, incorrect form behavior, missing UI states, console errors.

**When to use:** Any feature with web UI output (pages, forms, components, modals).

**How:** Use `agent-browser` to navigate, interact, and verify:

```bash
# Open page and get element references
agent-browser open http://localhost:3000/dashboard
agent-browser snapshot -i

# Fill forms and submit
agent-browser fill @e1 "test input"
agent-browser click @e2

# Verify results
agent-browser snapshot -i
agent-browser errors

# Mobile testing
agent-browser set device "iPhone 14"
agent-browser open http://localhost:3000/dashboard
agent-browser snapshot -i

# Visual regression baseline
agent-browser screenshot --full

# Network verification
agent-browser network requests --filter api
```

**Coverage target:** All primary user flows from the UX spec should have at least one browser-based test scenario.

**Limitations:** Browser tests are slower than unit tests and more brittle. Use them for critical user flows, not exhaustive edge cases. Always clean up (`agent-browser close`, stop server) after testing.

</test_category>

<test_category name="visual_regression">

### Visual Regression Tests

Compare screenshots across builds to detect unintended visual changes.

**How to execute:**

```bash
# Capture baseline screenshots
agent-browser open http://localhost:3000/page
agent-browser screenshot --full
# Save as baseline-page.png

# After changes, capture again and compare
agent-browser open http://localhost:3000/page
agent-browser screenshot --full
# Compare pixel-by-pixel against baseline
```

**What to capture:**
- Key pages at desktop and mobile viewports
- Components in all states (default, hover, active, disabled, error)
- Dark mode and light mode variants (if applicable)

**When to use:**
- Before and after CSS/layout changes
- After dependency upgrades that may affect rendering
- As part of regression testing for UI-heavy features

</test_category>

<test_category name="contract">

### Contract Tests

Verify that API consumers and providers agree on the interface contract using Pact.

**What to test:**
- Request format: HTTP method, path, headers, body schema
- Response format: status code, headers, body schema
- Error responses: 4xx and 5xx response shapes

**How to implement:**

```bash
# Consumer side: define expected interactions
# Write Pact consumer tests that define what the consumer expects

# Provider side: verify against published contracts
# Run Pact provider verification against the real API

# Publish contracts to a Pact broker (if available)
npx pact-broker publish ./pacts --consumer-app-version=$(git rev-parse HEAD)
```

**When to use:**
- Microservice architectures where services communicate via HTTP/REST
- Frontend-backend API boundaries
- Third-party API integrations with mock contracts

</test_category>

<test_category name="load">

### Load Tests

Verify system behavior under expected and peak traffic using k6.

**What to test:**
- Baseline performance under normal expected load
- Stress behavior at 2x-5x expected load
- Spike response to sudden traffic bursts
- Soak stability under sustained load over hours

**How to execute:**

```bash
# Write k6 test script (load-test.js)
# k6 is the recommended load testing tool

k6 run load-test.js
k6 run --vus 50 --duration 5m load-test.js
```

**Targets:**
- Error rate under load: < 1%
- Response time degradation: < 2x baseline at peak load
- Recovery time after spike: < 30s to return to baseline

</test_category>

<test_category name="regression">

### Regression Tests

Verify that previously working functionality still works after changes.

**Strategy:**
- Maintain a regression suite of all P0 test cases from past releases
- Run the full regression suite before every release
- When a bug is found in production, add a regression test before fixing it

</test_category>

---

## Test Prioritization

### Risk-Based Prioritization

Prioritize tests by risk: likelihood of failure multiplied by impact of failure.

| Priority | Criteria | When to Run |
|----------|----------|-------------|
| **P0** | Core user flows, security-critical paths, data integrity | Every build, blocks release |
| **P1** | Important features, error handling, edge cases | Every build, does not block release |
| **P2** | Convenience features, cosmetic behavior, rare paths | Before release, advisory only |

### Risk Assessment Matrix

| | Low Impact | Medium Impact | High Impact |
|---|-----------|---------------|-------------|
| **High Likelihood** | P1 | P0 | P0 |
| **Medium Likelihood** | P2 | P1 | P0 |
| **Low Likelihood** | P2 | P2 | P1 |

### Prioritization Factors

**Likelihood of failure:**
- New code (never tested in production) — HIGH
- Recently changed code — MEDIUM-HIGH
- Stable code with no recent changes — LOW
- Code with complex logic or many dependencies — MEDIUM-HIGH
- Code handling external input — HIGH

**Impact of failure:**
- Data loss or corruption — HIGH
- Security breach — HIGH
- Core feature unavailable — HIGH
- Degraded performance — MEDIUM
- Cosmetic issue — LOW
- Edge case affecting few users — LOW-MEDIUM

---

## Coverage Targets

### Recommended Minimums

| Metric | Target | Notes |
|--------|--------|-------|
| Line coverage | >= 80% | For application code, excluding generated/config files |
| Branch coverage | >= 70% | Focus on decision points in business logic |
| P0 scenario coverage | 100% | Every P0 test case must have an automated test |
| Critical path coverage | 100% | Every user-facing feature path tested at least once |
| New code coverage | >= 90% | New code should have higher coverage than legacy |

### Coverage Anti-Patterns

- **Chasing 100%** — diminishing returns past 90%; the last 10% often tests trivial code
- **Coverage without assertions** — tests that run code but do not assert outcomes inflate coverage without adding value
- **Excluding hard-to-test code** — the hardest code to test is often the most critical to test
- **Mocking everything** — 100% coverage with all dependencies mocked tests nothing real

---

## Test Data Management

### Principles

1. **Tests create their own data** — no reliance on pre-existing database state
2. **Tests clean up after themselves** — or run in isolated transactions that roll back
3. **Test data is realistic** — use factories/fixtures that produce production-like data shapes
4. **Sensitive data is never used** — no real emails, passwords, PII, or payment details in test data
5. **Deterministic** — same test data produces same results every run

### Strategies

| Strategy | When to Use |
|----------|-------------|
| **Factories** | Unit and integration tests; generate objects with sensible defaults |
| **Fixtures** | Tests needing specific complex state; version-controlled JSON/YAML files |
| **Database seeds** | Integration tests; script that populates a clean database |
| **Transaction rollback** | Integration tests; wrap each test in a transaction, rollback after |
| **Containerized databases** | Integration tests; spin up a fresh database per test run |
| **Snapshot data** | E2E tests; captured production-like data (sanitized) for realistic flows |

---

## Environment Strategy

### Environment Tiers

| Environment | Purpose | Test Types | Data |
|-------------|---------|-----------|------|
| **Local** | Developer machine | Unit, integration | Factories, local DB |
| **CI** | Automated pipeline | Unit, integration, E2E | Containerized services |
| **Staging** | Pre-production | E2E, smoke, performance, security | Production-like (sanitized) |
| **Production** | Live system | Smoke only | Real data (read-only tests) |

### CI Integration

- **On every commit:** unit tests + linting + type checking
- **On every PR:** unit + integration + E2E for changed areas
- **On merge to main:** full test suite including regression
- **Before release:** full suite + performance + security + accessibility
- **After deploy:** smoke tests against the deployed environment

### Environment Parity

Minimize differences between environments:
- Use the same database engine (not SQLite locally and PostgreSQL in production)
- Use containerized dependencies (Docker Compose for local, containers in CI)
- Match Node/Python/runtime versions across environments
- Use environment variables for configuration, not hardcoded values per environment
