# Code Quality Assessment Framework

## Table of Contents

1. [Readability](#readability)
2. [Maintainability](#maintainability)
3. [Performance](#performance)
4. [Security](#security)
5. [Test Coverage](#test-coverage)
6. [SOLID Principles](#solid-principles)
7. [Severity Classification](#severity-classification)

---

## Readability

Code should communicate intent to the next developer, not just to the compiler.

### Checks

| Check | What to look for |
|-------|-----------------|
| **Naming** | Variables/functions describe purpose, not type. No `data`, `temp`, `x` in non-trivial scopes. |
| **Function length** | Functions > 40 lines are suspect. > 80 lines require justification. |
| **Nesting depth** | > 3 levels of nesting indicates need for early returns or extraction. |
| **Comments** | Comments explain *why*, not *what*. Commented-out code is a finding. |
| **Consistency** | Same patterns used for same problems throughout the codebase. |
| **Magic numbers** | Unexplained literals — should be named constants. |
| **Boolean parameters** | Functions with boolean flags often need splitting. `doThing(true, false, true)` is unreadable. |
| **Cognitive complexity** | Long boolean chains, implicit state machines, deeply nested ternaries. |

### Evidence Pattern

```
Finding: Function `processOrder` at orders.ts:45 is 112 lines with 5 nesting levels.
Remediation: Extract validation (lines 48-72) and notification (lines 89-108) into helpers.
```

---

## Maintainability

Code that is easy to change without breaking unrelated functionality.

### Checks

| Check | What to look for |
|-------|-----------------|
| **Coupling** | Direct dependencies between unrelated modules. Changing A forces changes in B. |
| **Cohesion** | Module does one thing well. Files with 5+ unrelated exports are suspect. |
| **DRY** | Duplicated logic (> 10 lines identical or near-identical across 2+ locations). |
| **Abstraction leaks** | Implementation details exposed in public interfaces. |
| **Configuration** | Hardcoded values that should be configurable (URLs, timeouts, limits). |
| **Error handling** | Swallowed errors (`catch {}` with no handling). Generic catches hiding specific failures. |
| **Type safety** | `any` types, unsafe casts, missing null checks. |

### Anti-patterns

- **God object/function** — does everything, knows everything
- **Shotgun surgery** — one change requires edits in 10+ files
- **Feature envy** — method uses another class's data more than its own
- **Primitive obsession** — passing raw strings/numbers where a domain type is warranted

### Good Patterns to Acknowledge

When code follows good practices, briefly note them in the report. This proves the reviewer examined the code thoroughly:

- Clean separation of concerns
- Effective use of dependency injection
- Comprehensive error handling with specific error types
- Well-structured test suites with clear arrange/act/assert

---

## Performance

Avoid unnecessary work, resource leaks, and algorithmic problems.

### Checks

| Check | What to look for |
|-------|-----------------|
| **N+1 queries** | Database calls inside loops. |
| **Unbounded collections** | Arrays/maps that grow without limit (memory leak risk). |
| **Blocking I/O** | Synchronous file/network operations on hot paths. |
| **Unnecessary allocations** | Object creation in tight loops, string concatenation in loops. |
| **Missing pagination** | Fetching all records when only a subset is needed. |
| **Resource leaks** | Open file handles, DB connections, event listeners not cleaned up. |
| **Algorithmic complexity** | O(n^2) or worse where O(n log n) or O(n) is possible. |
| **Missing caching** | Repeated expensive computations with same inputs. |
| **Premature optimization** | Complexity added for performance without evidence of a bottleneck. Flag as LOW, not HIGH. |

---

## Security

See [security-checklist.md](security-checklist.md) for the complete OWASP-based checklist. Summary of code-level patterns to catch:

| Pattern | Risk |
|---------|------|
| String concatenation in SQL/queries | SQL injection |
| `innerHTML` or `dangerouslySetInnerHTML` with user data | XSS |
| Secrets in source code | Credential exposure |
| Missing authentication/authorization checks | Unauthorized access |
| `eval()` or dynamic code execution | Code injection |
| Missing input validation on API endpoints | Various injection attacks |
| Verbose error messages with stack traces in production | Information disclosure |
| Missing rate limiting on auth endpoints | Brute force |
| No CSRF protection on state-changing operations | Cross-site request forgery |

---

## Test Coverage

Tests should verify behavior, not implementation details.

### Checks

| Check | What to look for |
|-------|-----------------|
| **Existence** | New functionality has corresponding tests. |
| **Happy path** | Core success scenarios are tested. |
| **Error paths** | Error handling and edge cases are tested. |
| **Boundary values** | Empty inputs, max values, zero, negative, null. |
| **Assertions** | Tests assert specific outcomes, not just "doesn't throw". |
| **Isolation** | Tests don't depend on execution order or shared mutable state. |
| **Mocking** | Mocks are minimal — prefer real implementations where practical. |
| **Naming** | Test names describe the scenario and expected outcome. |
| **Flaky indicators** | Time-dependent assertions, uncontrolled external dependencies, race conditions. |

---

## SOLID Principles

### Single Responsibility (S)

Each module/class has one reason to change. A file with 500+ lines handling multiple concerns is a violation.

### Open/Closed (O)

Extend behavior without modifying existing code. Look for: switch statements on types that grow, if-else chains for variants.

### Liskov Substitution (L)

Subtypes are substitutable for their base types. Look for: overrides that change contracts, type guards on interface implementors, `instanceof` checks in consumer code.

### Interface Segregation (I)

Clients don't depend on methods they don't use. Look for: interfaces with 10+ methods, classes implementing interfaces with many no-op methods.

### Dependency Inversion (D)

Depend on abstractions, not concretions. Look for: direct instantiation of dependencies (`new DatabasePool()` inside business logic), high-level modules importing low-level modules directly.

### Evidence Pattern

```
Finding: `OrderProcessor` at order.ts:15 handles validation, pricing, inventory, and email.
Principle: Single Responsibility Violation
Remediation: Extract into OrderValidator, PricingEngine, InventoryService, NotificationService.
```

---

## Severity Classification

| Severity | Criteria | Action |
|----------|----------|--------|
| **HIGH** | Security vulnerability, data loss risk, crash in production, spec violation that breaks functionality | Blocks merge — must fix |
| **MEDIUM** | Maintainability concern, performance issue under load, missing tests for critical paths, readability problems that slow future development | Should fix before merge |
| **LOW** | Style inconsistency, minor naming issue, optional optimization, documentation gap | Consider fixing — author's discretion |

### Escalation Rules

- 3+ HIGH findings in a single file: flag the file for rewrite consideration
- 10+ MEDIUM findings across the review: suggest a focused refactoring pass
- Security findings are always HIGH unless they require an unlikely attack vector

---

## Worked Example

A review findings table for a React component (`UserProfileCard.tsx`), showing 3 findings across different dimensions, with a final verdict of WARN.

### Review Report: UserProfileCard Feature (Task T7)

**Spec:** FR-6 (User profile display with avatar, bio, and social links)
**Files reviewed:** `src/components/UserProfileCard.tsx`, `src/components/__tests__/UserProfileCard.test.tsx`, `src/hooks/useUserProfile.ts`

#### Stage 1: Spec Compliance

| # | Requirement | Status | Evidence |
|---|-------------|--------|----------|
| 1 | Display user avatar with fallback to initials | PASS | `UserProfileCard.tsx:18-24` — renders `<Avatar>` with `fallback={getInitials(user.name)}` |
| 2 | Display bio with 280-char truncation and "Show more" toggle | PASS | `UserProfileCard.tsx:32-41` — `truncate(bio, 280)` with `useState` toggle |
| 3 | Display social links as icons with external link behavior | PASS | `UserProfileCard.tsx:48-62` — maps `user.socialLinks` to icon components with `target="_blank"` and `rel="noopener noreferrer"` |
| 4 | Loading skeleton while data fetches | PASS | `UserProfileCard.tsx:12-15` — renders `<ProfileSkeleton>` when `isLoading` is true |

**Stage 1 Verdict:** PASS — all FR-6 requirements implemented as specified.

#### Stage 2: Code Quality

| # | Dimension | Severity | Finding | File:Line | Recommended Action |
|---|-----------|----------|---------|-----------|-------------------|
| 1 | **Spec compliance** — overengineering | MEDIUM | `useUserProfile` hook at `useUserProfile.ts:15-38` implements a custom caching layer with TTL, stale-while-revalidate, and background refresh. The spec says "fetch user profile data." The app already uses TanStack Query (found at `src/lib/query-client.ts`), which provides all of this out of the box. This custom cache duplicates existing infrastructure and adds ~80 lines of code that will need separate maintenance. | `useUserProfile.ts:15-38` | Replace custom caching with `useQuery` from TanStack Query. The hook body should be ~10 lines: `useQuery({ queryKey: ['user', userId], queryFn: () => fetchUserProfile(userId), staleTime: 5 * 60 * 1000 })`. Delete the custom cache implementation. |
| 2 | **Quality** — security | HIGH | Social link URLs are rendered directly into `href` attributes without validation at `UserProfileCard.tsx:52`. User-supplied URLs could contain `javascript:` protocol URIs, enabling XSS. The `user.socialLinks` data comes from user input (profile settings form). | `UserProfileCard.tsx:52` | Add URL validation before rendering: `const isSafeUrl = (url) => /^https?:\/\//.test(url)`. Filter or sanitize social links: `user.socialLinks.filter(link => isSafeUrl(link.url))`. Alternatively, use the existing `sanitizeUrl` utility at `src/lib/sanitize.ts:12`. |
| 3 | **Quality** — test coverage | MEDIUM | Tests cover the happy path (4 tests for avatar, bio, social links, and loading state) but do not cover: (a) empty social links array, (b) missing bio (null/undefined), (c) extremely long user names that could overflow the avatar fallback, (d) malformed social link URLs. Edge cases for user-generated content are important — this component renders data that users control. | `UserProfileCard.test.tsx` | Add 4 test cases: empty social links renders no icons, null bio renders placeholder text, long name truncation in avatar fallback, and malformed URL filtering. |

**Good practices observed:**
- Clean separation of data fetching (`useUserProfile`) from presentation (`UserProfileCard`) — proper hook extraction pattern
- Skeleton loading state matches the component layout, preventing layout shift
- Consistent use of the project's design system components (`Avatar`, `Card`, `IconButton`)

#### Final Verdict: WARN

**Rationale:** 1 HIGH finding (XSS via unvalidated social link URLs) and 2 MEDIUM findings (overengineered caching, missing edge case tests). The HIGH finding blocks merge — the XSS vulnerability must be fixed before committing. The MEDIUM findings should be addressed in this task to avoid carrying technical debt forward.

**Required before commit:**
1. Fix: Add URL validation for social links (addresses Finding #2 — HIGH)
2. Fix: Replace custom cache with TanStack Query (addresses Finding #1 — MEDIUM)
3. Fix: Add edge case tests (addresses Finding #3 — MEDIUM)

**After fixes:** Re-run de-review to confirm all findings are resolved, then proceed to atomic commit.
