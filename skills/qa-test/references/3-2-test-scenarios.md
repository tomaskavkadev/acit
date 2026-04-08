# 3.2 Test Scenarios

### 3.2 Test Scenarios

For each functional requirement and acceptance criterion, generate test cases:

| ID | Category | Scenario | Steps | Expected Result | Priority | Risk |
|----|----------|----------|-------|-----------------|----------|------|
| TC-001 | Functional | User can log in with valid credentials | 1. Navigate to /login 2. Enter valid email/password 3. Submit | Redirect to dashboard, JWT issued | P0 | HIGH |
| TC-002 | Boundary | Empty email field submitted | 1. Navigate to /login 2. Leave email empty 3. Submit | Validation error displayed | P1 | MEDIUM |

Categories: Functional, Integration, E2E, Boundary, Negative, Regression, Performance, Accessibility, Security, Visual, Contract.

Priority levels: P0 (must pass for release), P1 (should pass), P2 (nice to have).

