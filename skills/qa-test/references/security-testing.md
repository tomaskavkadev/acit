# Security Testing

OWASP Top 10 test cases for QA validation. Each category includes what to test, how to detect vulnerabilities, and what constitutes a pass or fail. Includes browser-based verification with `agent-browser` and contract testing patterns.

---

<test_category name="broken_access_control">

## A01: Broken Access Control

### Test Cases

| ID | Test | Method | Pass | Fail |
|----|------|--------|------|------|
| S-01 | Auth required on protected routes | Attempt access without token/session | 401/403 returned | 200 with data |
| S-02 | IDOR prevention | Access resource with another user's ID | 403 or filtered result | Other user's data returned |
| S-03 | Privilege escalation | Regular user accesses admin endpoints | 403 returned | Admin functionality accessible |
| S-04 | Path traversal | Include `../` in file parameters | Sanitized or rejected | File outside webroot returned |
| S-05 | CORS configuration | Check Access-Control-Allow-Origin | Specific origins or omitted | Wildcard `*` on authenticated endpoints |
| S-06 | Method restriction | Send DELETE/PUT to read-only endpoints | 405 Method Not Allowed | Action performed |

### Code Inspection Patterns

Search for:
- Routes without authentication middleware
- Database queries using user-supplied IDs without ownership filters
- File path construction from user input without sanitization
- Missing CORS configuration or wildcard origins

### Browser-Based Verification

```bash
# Verify protected routes redirect unauthenticated users
agent-browser open http://localhost:3000/admin/dashboard
agent-browser snapshot -i
# Should show login page or 403, not admin content

# Check CORS headers via network inspection
agent-browser open http://localhost:3000/page
agent-browser network requests --filter api
# Verify Access-Control-Allow-Origin is not wildcard on auth endpoints
```

</test_category>

---

<test_category name="cryptographic_failures">

## A02: Cryptographic Failures

### Test Cases

| ID | Test | Method | Pass | Fail |
|----|------|--------|------|------|
| S-07 | No hardcoded secrets | Grep for API keys, passwords, tokens in source | None found | Secrets in source code |
| S-08 | Strong password hashing | Inspect auth code | bcrypt >= 12 rounds, scrypt, or argon2 | MD5, SHA1, plain text, or weak bcrypt rounds |
| S-09 | Secure random generation | Inspect token/session generation | `crypto.randomBytes` or equivalent | `Math.random()` or `random.random()` |
| S-10 | No sensitive data in logs | Grep log statements | No passwords, tokens, PII logged | Sensitive data in log output |
| S-11 | HTTPS enforced | Check configuration | TLS required, HSTS enabled | HTTP allowed for sensitive operations |

### Code Inspection Patterns

Search for:
- String literals matching patterns: `password`, `secret`, `api_key`, `token`
- `md5(`, `sha1(` in authentication contexts
- `Math.random()` or `random.random()` near token generation
- `console.log(password`, `logger.info(token`

</test_category>

---

<test_category name="injection">

## A03: Injection

### SQL Injection

| ID | Test | Method | Pass | Fail |
|----|------|--------|------|------|
| S-12 | Parameterized queries | Inspect all database calls | All queries use bound parameters | String concatenation in queries |
| S-13 | ORM safe usage | Inspect ORM calls | ORM methods with typed parameters | Raw SQL with user input interpolation |

### Command Injection

| ID | Test | Method | Pass | Fail |
|----|------|--------|------|------|
| S-14 | Subprocess safety | Inspect subprocess calls | `execFile` with argument arrays | `exec` with string interpolation |
| S-15 | No shell interpretation | Check spawn options | `shell: false` or no shell option | `shell: true` with user input |

### XSS

| ID | Test | Method | Pass | Fail |
|----|------|--------|------|------|
| S-16 | Output encoding | Inspect rendering code | Framework auto-escaping active | `innerHTML`, `dangerouslySetInnerHTML` with user data |
| S-17 | CSP headers | Check response headers | `script-src` restricts inline scripts | No CSP or `unsafe-inline` |
| S-18 | URL parameter reflection | Check URL params in rendered output | Encoded before rendering | Reflected directly in page |

### NoSQL Injection

| ID | Test | Method | Pass | Fail |
|----|------|--------|------|------|
| S-19 | Query parameter typing | Inspect MongoDB/NoSQL queries | Type-checked parameters | `$where` or `$`-operators from user input |

### Browser-Based XSS Verification

```bash
# Test for reflected XSS via URL parameters
agent-browser open "http://localhost:3000/search?q=<script>alert(1)</script>"
agent-browser snapshot -i
agent-browser errors
# Verify: script is not executed, input is escaped in output

# Test for stored XSS via form input
agent-browser open http://localhost:3000/profile/edit
agent-browser snapshot -i
agent-browser fill @e1 "<img src=x onerror=alert(1)>"
agent-browser click @e2
agent-browser errors
# Verify: no script execution, input is sanitized
```

</test_category>

---

<test_category name="insecure_design">

## A04: Insecure Design

### Test Cases

| ID | Test | Method | Pass | Fail |
|----|------|--------|------|------|
| S-20 | Rate limiting on auth | Attempt rapid login requests | Throttled after N attempts | Unlimited attempts allowed |
| S-21 | Account lockout | Exceed failed login limit | Account locked or delayed | No lockout mechanism |
| S-22 | Input validation on API | Send malformed request bodies | Rejected with 400 | Accepted or causes 500 |
| S-23 | Business logic integrity | Attempt to skip workflow steps | Steps enforced | Steps can be bypassed |

### Browser-Based Verification

```bash
# Test rate limiting on login form
agent-browser open http://localhost:3000/login
agent-browser snapshot -i
# Attempt multiple rapid logins
agent-browser fill @e1 "user@example.com"
agent-browser fill @e2 "wrongpassword"
agent-browser click @e3
# Repeat multiple times, verify lockout message appears
agent-browser snapshot -i
agent-browser errors
```

</test_category>

---

<test_category name="security_misconfiguration">

## A05: Security Misconfiguration

### Test Cases

| ID | Test | Method | Pass | Fail |
|----|------|--------|------|------|
| S-24 | No debug mode in prod config | Inspect production configuration | DEBUG=false, production mode | DEBUG=true or development mode |
| S-25 | Error messages sanitized | Trigger errors via invalid input | Generic error message | Stack traces, SQL errors, internal paths exposed |
| S-26 | Security headers present | Inspect response headers | CSP, HSTS, X-Frame-Options, X-Content-Type-Options set | Missing security headers |
| S-27 | Unnecessary features disabled | Check GraphQL introspection, directory listing | Disabled in production config | Enabled and accessible |
| S-28 | Default credentials removed | Check for default admin accounts | No default credentials | Template passwords still active |

### Required Security Headers

| Header | Expected Value | Purpose |
|--------|---------------|---------|
| `Content-Security-Policy` | Restrictive policy (no `unsafe-inline`) | Prevent XSS via inline scripts |
| `Strict-Transport-Security` | `max-age=31536000; includeSubDomains` | Force HTTPS |
| `X-Frame-Options` | `DENY` or `SAMEORIGIN` | Prevent clickjacking |
| `X-Content-Type-Options` | `nosniff` | Prevent MIME sniffing |
| `Referrer-Policy` | `strict-origin-when-cross-origin` | Limit referrer information |
| `Permissions-Policy` | Restrict unnecessary features | Limit browser feature access |

### Browser-Based Header Verification

```bash
# Check security headers via network inspection
agent-browser open http://localhost:3000/page
agent-browser network requests --filter localhost

# Verify error messages are sanitized
agent-browser open http://localhost:3000/nonexistent-page
agent-browser snapshot -i
# Verify: no stack traces, no internal paths, generic 404 message
```

</test_category>

---

<test_category name="vulnerable_components">

## A06: Vulnerable Components

### Test Cases

| ID | Test | Method | Pass | Fail |
|----|------|--------|------|------|
| S-29 | No known vulnerabilities | Run `npm audit` / `pip audit` | No critical or high vulnerabilities | Critical/high CVEs in dependencies |
| S-30 | Dependencies pinned | Inspect lock files | Lock file present and up to date | No lock file or unpinned versions |
| S-31 | No abandoned packages | Check dependency age | No dependencies unmaintained > 2 years | Critical dependencies abandoned |

### Scanning Commands

```bash
# Node.js
npm audit --production
npx audit-ci --critical

# Python
pip audit
safety check

# General
npx snyk test
```

</test_category>

---

<test_category name="authentication_failures">

## A07: Authentication Failures

### Test Cases

| ID | Test | Method | Pass | Fail |
|----|------|--------|------|------|
| S-32 | Password policy enforced | Attempt weak passwords | Rejected with clear message | Accepted |
| S-33 | Constant-time comparison | Inspect password check code | `crypto.timingSafeEqual` or equivalent | Direct `==` or `===` comparison |
| S-34 | Session rotation on login | Inspect session handling | New session ID after authentication | Same session ID before and after login |
| S-35 | Token expiration | Inspect JWT/session config | Reasonable TTL (< 24h access, < 7d refresh) | No expiration or excessively long TTL |
| S-36 | Token storage | Inspect client-side code | httpOnly secure cookies | localStorage or sessionStorage for tokens |
| S-37 | Account enumeration prevention | Test login with invalid user | Same error for invalid user and wrong password | Different messages revealing user existence |
| S-38 | Logout invalidation | Log out, reuse token | Token rejected | Token still valid |

### Browser-Based Verification

```bash
# Test password policy enforcement
agent-browser open http://localhost:3000/signup
agent-browser snapshot -i
agent-browser fill @e1 "user@example.com"
agent-browser fill @e2 "123"  # Weak password
agent-browser click @e3
agent-browser snapshot -i
# Verify: rejection message about password requirements

# Test account enumeration prevention
agent-browser open http://localhost:3000/login
agent-browser fill @e1 "nonexistent@example.com"
agent-browser fill @e2 "anypassword"
agent-browser click @e3
agent-browser snapshot -i
# Note the error message, then try with a valid email and wrong password
# Verify: same error message in both cases
```

</test_category>

---

<test_category name="data_integrity_failures">

## A08: Data Integrity Failures

### Test Cases

| ID | Test | Method | Pass | Fail |
|----|------|--------|------|------|
| S-39 | Safe deserialization | Inspect deserialization code | `yaml.safe_load`, `JSON.parse` with validation | `pickle.loads`, `yaml.load` on untrusted input |
| S-40 | No eval on user data | Grep for eval patterns | No `eval()` or `new Function()` with user input | Dynamic code execution with user data |
| S-41 | Prototype pollution prevention | Inspect object merging | Allowlisted properties or `Object.create(null)` | Direct spread/assign from user input |

</test_category>

---

<test_category name="logging_monitoring">

## A09: Logging and Monitoring

### Test Cases

| ID | Test | Method | Pass | Fail |
|----|------|--------|------|------|
| S-42 | Security events logged | Inspect auth, access control code | Login, access denied, data changes logged | No audit trail for security events |
| S-43 | No sensitive data in logs | Grep log statements | Sensitive fields redacted or excluded | Passwords, tokens, PII in log output |
| S-44 | Log injection prevention | Inspect log calls | User input sanitized before logging | Raw user input in log strings |

</test_category>

---

<test_category name="ssrf">

## A10: Server-Side Request Forgery (SSRF)

### Test Cases

| ID | Test | Method | Pass | Fail |
|----|------|--------|------|------|
| S-45 | URL validation | Inspect outbound request code | Allowlist for destinations, URL validation | User-supplied URLs passed directly to fetch/requests |
| S-46 | Internal network protection | Check for private IP filtering | Internal IPs blocked (127.0.0.1, 10.x, 192.168.x) | No filtering on destination addresses |

</test_category>

---

<test_category name="input_validation">

## Cross-Cutting: Input Validation

Apply to every endpoint/handler that accepts external input.

### Test Cases

| ID | Test | Method | Pass | Fail |
|----|------|--------|------|------|
| S-47 | Schema validation present | Inspect API handlers | Zod, Joi, Pydantic, or JSON Schema validation | No validation on request bodies |
| S-48 | Type checking | Send wrong types in requests | Rejected with 400 | Accepted or causes type error |
| S-49 | Length limits | Send oversized strings | Rejected or truncated safely | Accepted without limit |
| S-50 | File upload validation | Upload non-allowed file types | Rejected based on content type | File accepted regardless of type |

</test_category>

---

<test_category name="csrf">

## Cross-Cutting: CSRF Protection

| ID | Test | Method | Pass | Fail |
|----|------|--------|------|------|
| S-51 | CSRF tokens on state changes | Inspect forms and API calls | Token required for POST/PUT/DELETE | No CSRF protection |
| S-52 | SameSite cookies | Inspect cookie attributes | `SameSite=Lax` or `Strict` | `SameSite=None` without justification |

</test_category>

---

<test_category name="contract_testing">

## API Contract Testing

Verify that API consumers and providers agree on the interface contract. Use Pact for contract testing between services.

### When to Apply

- Microservice architectures with HTTP/REST communication between services
- Frontend-backend API boundaries where the API shape matters
- Third-party API integrations where you control the consumer

### Test Cases

| ID | Test | Method | Pass | Fail |
|----|------|--------|------|------|
| S-53 | Consumer contract defined | Check for Pact consumer tests | Consumer defines expected request/response pairs | No contract tests exist |
| S-54 | Provider verifies contract | Run Pact provider verification | Provider satisfies all consumer expectations | Provider breaks consumer expectations |
| S-55 | Contract version tracked | Check Pact broker or contract files | Contracts versioned and published | No versioning, contracts out of date |
| S-56 | Breaking changes detected | Compare current vs. previous contract | No breaking changes or explicit migration plan | Breaking changes shipped without consumer notification |

### Implementation Pattern

```bash
# Run consumer-side contract tests
npm test -- --grep "pact"

# Verify provider against published contracts
npx pact-provider-verifier --provider-base-url=http://localhost:3000 \
  --pact-urls=./pacts/consumer-provider.json

# Publish contracts (if using a Pact broker)
npx pact-broker publish ./pacts \
  --consumer-app-version=$(git rev-parse HEAD) \
  --broker-base-url=https://pact-broker.example.com
```

</test_category>

---

## Severity Classification

| Severity | Criteria | Action |
|----------|----------|--------|
| **CRITICAL** | Actively exploitable with high impact (data breach, auth bypass, RCE) | Blocks release immediately |
| **HIGH** | Exploitable vulnerability requiring specific conditions | Blocks release |
| **MEDIUM** | Vulnerability with limited exploitability or low impact | Should fix before release |
| **LOW** | Best practice violation, theoretical risk, defense-in-depth | Track for future fix |

---

## How to Use This Reference

1. **Identify the application's security surface** — which OWASP categories are relevant?
2. **Run the applicable test cases** — not every test applies to every feature
3. **Use code inspection AND runtime testing** — some issues are only visible in code, others only at runtime
4. **Use `agent-browser` for browser-based security checks** — verify redirect behavior, error message exposure, XSS reflection
5. **Every finding must cite the specific test case ID, file/endpoint, and evidence**
6. **Severity must be justified** — explain why a finding is HIGH vs. MEDIUM
