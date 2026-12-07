# Test Generation Workflow

## Table of Contents

1. [Step 1: Discover Test Environment](#step-1-discover-test-environment)
2. [Step 2: Analyze Target Code](#step-2-analyze-target-code)
3. [Step 3: Present Test Plan](#step-3-present-test-plan)
4. [Step 4: Generate Tests](#step-4-generate-tests)
5. [Step 5: Verify Tests](#step-5-verify-tests)
6. [Step 6: Report](#step-6-report)
7. [Coverage Gap Analysis](#coverage-gap-analysis)
8. [Language-Specific Patterns](#language-specific-patterns)

---

## Step 1: Discover Test Environment

### Detection Strategy

Check these locations in order to identify the test setup:

#### TypeScript / JavaScript

| Check | What to look for |
|-------|-----------------|
| `package.json` | `vitest`, `jest`, `mocha`, `ava` in devDependencies |
| Config files | `vitest.config.ts`, `jest.config.ts`, `jest.config.js`, `.mocharc.yml` |
| Test scripts | `package.json` -> `scripts.test`, `scripts.test:unit`, `scripts.test:e2e` |
| Existing tests | `**/*.test.ts`, `**/*.spec.ts`, `**/__tests__/**` |

#### Python

| Check | What to look for |
|-------|-----------------|
| Config files | `pytest.ini`, `pyproject.toml` (`[tool.pytest]`), `setup.cfg` (`[tool:pytest]`) |
| Test directory | `tests/`, `test/` |
| Existing tests | `test_*.py`, `*_test.py` |
| Fixtures | `conftest.py` files |

#### Go

| Check | What to look for |
|-------|-----------------|
| Test files | `*_test.go` (co-located by convention) |
| Test framework | `testing` (stdlib), `testify`, `gomock` |
| Build tags | `//go:build integration` for integration tests |

### Read Existing Tests

Read 2-3 existing test files to extract:

1. **Import patterns** — what testing utilities are used
2. **Setup/teardown** — `beforeEach`, `afterAll`, fixtures, test factories
3. **Assertion style** — `expect().toBe()`, `assert.equal()`, `require.NoError()`
4. **Mocking approach** — `vi.mock()`, `jest.mock()`, `unittest.mock`, `gomock`
5. **Test data patterns** — factories, fixtures, inline data, builders
6. **Naming style** — `describe/it`, `test()`, function names

---

## Step 2: Analyze Target Code

### Symbol Analysis Order

1. **Overview** — `get_symbols_overview` on the target file to see all exports
2. **Public API** — identify exported functions, classes, methods (these are test targets)
3. **Dependencies** — `find_referencing_symbols` to see what the code depends on (what to mock)
4. **Callers** — `find_referencing_symbols` to understand how the code is used (informs test scenarios)
5. **Implementation** — `find_symbol` with `include_body=True` for functions that need testing

### Behavior Mapping

For each testable symbol, document:

```
Symbol: AuthService.login(email, password)
Returns: Promise<{ user: User, token: string }>
Throws: UnauthorizedError, AccountLockedError
Dependencies: UserRepository.findByEmail, bcrypt.compare, jwt.sign
Branches:
  - User not found -> UnauthorizedError
  - Password mismatch -> UnauthorizedError
  - Account locked -> AccountLockedError
  - Success -> returns user + token
Edge cases:
  - Empty email
  - Empty password
  - SQL-like characters in email
```

### Priority Matrix

When scope is broad (directory or full project), prioritize:

| Priority | What | Why |
|----------|------|-----|
| 1 | Business logic with branches | Highest bug risk |
| 2 | Error handling paths | Often untested, frequently buggy |
| 3 | Data transformation | Input/output contracts |
| 4 | Integration points | API boundaries, adapters |
| 5 | Utility functions | Low risk but high reuse |

---

## Step 3: Present Test Plan

### Plan Format

Present a structured plan before generating:

```
Test Plan for: <scope>

Framework: vitest
Test file: <path>
Run command: pnpm test <path>

Tests to generate:
  Symbol                   | Tests | Cases
  AuthService.login        | 4     | valid, invalid pw, no user, locked account
  AuthService.refreshToken | 2     | valid token, expired
  AuthService.logout       | 2     | active session, already out

Skipping (reason):
  constructor — DI wiring, no logic
  _hashPassword — private, covered via login tests

Edge cases:
  - Empty email/password
  - Concurrent login attempts

Total: 8 tests
Proceed? [yes / adjust]
```

Wait for user confirmation. Adjust if user requests changes.

---

## Step 4: Generate Tests

### Test File Structure

Follow this general structure (adapt to project conventions):

```typescript
// Imports — test framework, mocks, target code
import { describe, it, expect, beforeEach, vi } from 'vitest';
import { AuthService } from '../auth.service';

// Test data — realistic, descriptive
const validUser = {
  id: 'usr_a1b2c3',
  email: 'jane.doe@example.com',
  passwordHash: '$2b$10$...',
  status: 'active',
};

// Test suite — one describe per class/module
describe('AuthService', () => {
  let service: AuthService;
  let mockUserRepo: MockUserRepository;

  beforeEach(() => {
    mockUserRepo = createMockUserRepo();
    service = new AuthService(mockUserRepo);
  });

  // Group by method
  describe('login', () => {
    it('should return user and token for valid credentials', async () => {
      // Arrange
      mockUserRepo.findByEmail.mockResolvedValue(validUser);

      // Act
      const result = await service.login('jane.doe@example.com', 'correct-password');

      // Assert
      expect(result.user.id).toBe(validUser.id);
      expect(result.token).toBeDefined();
    });

    it('should throw UnauthorizedError for non-existent user', async () => {
      mockUserRepo.findByEmail.mockResolvedValue(null);

      await expect(service.login('nobody@example.com', 'any'))
        .rejects.toThrow(UnauthorizedError);
    });
    // ... more tests
  });
});
```

### Assertion Guidelines

| Assertion type | When to use |
|---------------|------------|
| Equality (`toBe`, `toEqual`) | Verifying return values |
| Truthiness (`toBeTruthy`, `toBeDefined`) | Checking something exists |
| Throwing (`toThrow`, `rejects.toThrow`) | Error path verification |
| Called with (`toHaveBeenCalledWith`) | Verifying side effects, mock interactions |
| Snapshot (`toMatchSnapshot`) | Complex output structures (use sparingly) |

### Test Data Principles

- Use **realistic values** — `jane.doe@example.com` not `test@test.com`
- Use **descriptive constants** — `const EXPIRED_TOKEN = '...'` not magic strings
- Use **factories** if the project has them — `createUser({ status: 'locked' })`
- Use **boundary values** — empty string, zero, max int, unicode, very long strings

---

## Step 5: Verify Tests

### Verification Sequence

1. **Run new tests only:**
   ```bash
   pnpm test src/services/__tests__/auth.test.ts
   ```

2. **Read full output** — check:
   - All tests pass (exit code 0)
   - No skipped tests (unless intentional)
   - No warnings that indicate flakiness

3. **Run full test suite:**
   ```bash
   pnpm test
   ```

4. **Check for regressions** — compare test count before/after

### Handling Failures

| Failure type | Action |
|-------------|--------|
| Wrong assertion (test bug) | Fix the test — the code is correct, the test expectation is wrong |
| Code bug discovered | Report to user. Optionally write the test as `it.fails()` or mark the bug, then fix with `de:debug` |
| Flaky test (intermittent) | Redesign — usually caused by timing, shared state, or external dependency |
| Missing mock | Add mock for the dependency causing the failure |
| Import/setup error | Fix test infrastructure (wrong import path, missing config) |

---

## Step 6: Report

### Report Format

```
Test Generation Report — <scope>

Created: <test-file-path>
Framework: <vitest/jest/pytest/etc.>

Results:
  Tests: <N> passing, <N> failing
  Symbols covered: <N>/<total> (was <previous>/<total>)

Tests by category:
  Happy path:     <N>
  Error handling: <N>
  Edge cases:     <N>

Discovered issues:
  - <any bugs found through testing>

Remaining gaps:
  - <what still needs testing and why it was skipped>
  - <integration tests that need infrastructure>

Recommended next:
  - /acit:de-test <next-gap> — test the next coverage gap
  - /acit:de-debug — investigate any bugs discovered through testing
  - /acit:de-review — review the code alongside its new tests
```

---

## Coverage Gap Analysis

When `/acit:de-test` is invoked without a scope, find the most impactful untested code:

### Process

1. **Check for codebase map** — look in `.acit/codebase-maps/` for existing analysis
2. **Identify source files** — find all production code files
3. **Find test files** — match source files to their test counterparts
4. **Find gaps** — source files with no corresponding test file
5. **Prioritize** — rank by:
   - Business logic (services, controllers) > utilities > config
   - Number of callers (high-use code first)
   - Complexity (branching logic first)
   - Recent changes (recently modified = higher risk)

### Heuristics for Untested Code

```bash
# Find source files without test counterparts
# TypeScript: src/foo.ts should have src/__tests__/foo.test.ts or src/foo.test.ts
# Python: src/foo.py should have tests/test_foo.py
```

### Output

```
Coverage Gap Analysis

Most impactful untested code:

1. src/services/payment.ts (0 tests, 12 callers, 8 branches)
   - processPayment, refund, validateCard
2. src/services/notification.ts (0 tests, 6 callers, 4 branches)
   - sendEmail, sendSMS, formatTemplate
3. src/utils/validation.ts (0 tests, 20 callers, 15 branches)
   - validateEmail, validatePhone, sanitizeInput

Which would you like to test first? [1/2/3/all]
```

---

## Language-Specific Patterns

### TypeScript (Vitest/Jest)

```typescript
// Mock a module
vi.mock('../repository', () => ({
  UserRepository: vi.fn().mockImplementation(() => ({
    findById: vi.fn(),
    save: vi.fn(),
  })),
}));

// Mock a date
vi.useFakeTimers();
vi.setSystemTime(new Date('2026-01-15'));

// Async error testing
await expect(async () => await service.process(null))
  .rejects.toThrow('Input required');

// Parameterized tests
it.each([
  ['valid@example.com', true],
  ['invalid', false],
  ['', false],
])('validateEmail(%s) should return %s', (email, expected) => {
  expect(validateEmail(email)).toBe(expected);
});
```

### Python (pytest)

```python
# Fixtures
@pytest.fixture
def auth_service(mock_user_repo):
    return AuthService(user_repo=mock_user_repo)

# Parametrize
@pytest.mark.parametrize("email,expected", [
    ("valid@example.com", True),
    ("invalid", False),
    ("", False),
])
def test_validate_email(email, expected):
    assert validate_email(email) == expected

# Exception testing
def test_login_invalid_user(auth_service):
    with pytest.raises(UnauthorizedError):
        auth_service.login("nobody@example.com", "any")

# Mock
def test_sends_notification(mocker):
    mock_send = mocker.patch("services.notification.send_email")
    service.notify_user(user)
    mock_send.assert_called_once_with(user.email, mocker.ANY)
```

### Go

```go
func TestAuthService_Login(t *testing.T) {
    t.Run("valid credentials", func(t *testing.T) {
        repo := &MockUserRepo{user: validUser}
        svc := NewAuthService(repo)

        result, err := svc.Login("jane@example.com", "correct")

        require.NoError(t, err)
        assert.Equal(t, validUser.ID, result.User.ID)
        assert.NotEmpty(t, result.Token)
    })

    t.Run("non-existent user", func(t *testing.T) {
        repo := &MockUserRepo{user: nil}
        svc := NewAuthService(repo)

        _, err := svc.Login("nobody@example.com", "any")

        require.ErrorIs(t, err, ErrUnauthorized)
    })
}

// Table-driven tests
func TestValidateEmail(t *testing.T) {
    tests := []struct {
        name  string
        email string
        want  bool
    }{
        {"valid", "user@example.com", true},
        {"no at sign", "invalid", false},
        {"empty", "", false},
    }
    for _, tt := range tests {
        t.Run(tt.name, func(t *testing.T) {
            got := ValidateEmail(tt.email)
            assert.Equal(t, tt.want, got)
        })
    }
}
```
