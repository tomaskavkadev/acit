# Security Checklist

OWASP Top 10 mapped to code-level review checks. For each category: what to look for, how to detect it, and what a fix looks like.

---

## A01: Broken Access Control

| Check | How to detect |
|-------|--------------|
| Missing auth middleware | Routes/endpoints without authentication decorators or middleware |
| Missing authorization | Authenticated user can access resources belonging to other users (IDOR) |
| Privilege escalation | Role checks missing or bypassable; admin endpoints accessible to regular users |
| Direct object references | User-controlled IDs used to fetch records without ownership verification |
| CORS misconfiguration | `Access-Control-Allow-Origin: *` on authenticated endpoints |
| Path traversal | File paths constructed from user input without sanitizing `../` sequences |
| Default deny missing | New endpoints accessible without explicit permission grants |

**Code patterns to grep for:**
- Routes without auth middleware in the chain
- Database queries using user-supplied IDs without ownership filters
- `req.params.id` or `request.args['id']` used directly in queries
- File path construction with user input: `path.join(base, userInput)`

---

## A02: Cryptographic Failures

| Check | How to detect |
|-------|--------------|
| Hardcoded secrets | API keys, passwords, tokens as string literals in source code |
| Weak algorithms | MD5, SHA1 for password hashing; DES, RC4 for encryption |
| Missing encryption | Sensitive data stored or transmitted in plaintext |
| Insecure random | `Math.random()`, `random.random()` used for security-sensitive values |
| Sensitive data in logs | Passwords, tokens, credit cards, SSNs logged even at debug level |
| Missing HTTPS | External communication over HTTP without TLS |

**Code patterns to grep for:**
- `password`, `secret`, `api_key`, `token` as string literals
- `md5(`, `sha1(` in authentication contexts
- `Math.random()` or `random.random()` near token/session generation
- `console.log(password`, `logger.info(token`, `log.debug(req.body`

---

## A03: Injection

### SQL Injection

| Check | Pass | Fail |
|-------|------|------|
| Parameterized queries | `db.query("SELECT * FROM users WHERE id = $1", [id])` | `db.query("SELECT * FROM users WHERE id = " + id)` |
| ORM methods with bound parameters | `User.findBy({ email })` | `User.where("email = '" + email + "'")` |

### Command Injection

| Check | Pass | Fail |
|-------|------|------|
| Argument arrays for subprocesses | `execFile("git", ["log", ref])` | `exec("git log " + ref)` |
| No shell interpretation | `spawn` with `shell: false` | `exec` with user input |

### NoSQL Injection

| Check | Pass | Fail |
|-------|------|------|
| Type-checked query parameters | `{ userId: String(id) }` | `{ $where: userInput }` |
| No `$`-operators from user input | Sanitized query objects | Direct user object in query |

**Code patterns to grep for:**
- `` `SELECT ... ${userInput}` `` or `"SELECT ... " + userInput`
- `eval(`, `exec(`, `os.system(`, `subprocess.call(` with user-derived arguments
- `$where` in MongoDB queries with user input

---

## A04: Insecure Design

| Check | How to detect |
|-------|--------------|
| Missing rate limiting | Login, registration, password reset endpoints without throttling |
| No account lockout | Failed login attempts have no limit or delay |
| Missing input validation | No schema validation on API request bodies |
| Business logic bypass | Multi-step workflows where steps can be skipped |

---

## A05: Security Misconfiguration

| Check | How to detect |
|-------|--------------|
| Debug mode in production | `DEBUG=true`, `NODE_ENV=development` in production configs |
| Default credentials | Default admin passwords, unchanged API keys from templates |
| Verbose error messages | Stack traces, SQL errors, internal paths exposed to users |
| Missing security headers | No CSP, HSTS, X-Frame-Options, X-Content-Type-Options |
| Unnecessary features enabled | GraphQL introspection in production, directory listing enabled |

---

## A06: Vulnerable Components

| Check | How to detect |
|-------|--------------|
| Outdated dependencies | Known CVEs in `package.json`, `requirements.txt`, `go.mod` |
| Unpinned versions | `"lodash": "^4"` allows minor updates that may introduce vulnerabilities |
| Abandoned packages | Dependencies with no updates in 2+ years |

**Note:** This check is informational during code review. Flag it but do not block the review for dependency issues alone.

---

## A07: Authentication Failures

| Check | How to detect |
|-------|--------------|
| Weak password policy | No minimum length, complexity, or breach-list checks |
| Password comparison | Using `==` instead of constant-time comparison (`crypto.timingSafeEqual`) |
| Password hashing | Using bcrypt/scrypt/argon2 with adequate cost factor (bcrypt >= 12 rounds) |
| Session fixation | Session ID not rotated after login |
| Token exposure | JWTs in URLs, tokens in logs, refresh tokens in localStorage |
| Missing session expiry | Tokens with no expiration or excessively long TTL |
| Account enumeration | Login failure messages distinguishing "user not found" from "wrong password" |

**Code patterns to grep for:**
- `localStorage.setItem("token"` (tokens should be in httpOnly cookies)
- JWT `expiresIn` values > 24h without refresh rotation
- Session creation without `session.regenerate()`
- Password compared with `==` or `===` instead of `timingSafeEqual`

---

## A08: Data Integrity Failures

| Check | How to detect |
|-------|--------------|
| Unsigned updates | Auto-update mechanisms without signature verification |
| Unsafe deserialization | `pickle.loads()`, `yaml.load()` on untrusted input |
| Prototype pollution | `Object.assign({}, userInput)` or spread `{...userInput}` without allowlist |
| No `eval` on user data | `eval()`, `Function()`, `vm.runInNewContext()` with user input |
| JSON.parse safety | `JSON.parse(userInput)` without schema validation after parsing |

**Code patterns to grep for:**
- `pickle.loads(`, `yaml.load(` (use `yaml.safe_load`)
- `eval(`, `new Function(` with dynamic input
- `JSON.parse(userInput)` without try/catch or schema validation

---

## A09: Logging and Monitoring Failures

| Check | How to detect |
|-------|--------------|
| Missing audit logs | Security events (login, access denied, data changes) not logged |
| Sensitive data in logs | Passwords, tokens, PII logged in plaintext |
| No log injection protection | User input written to logs without sanitization |
| Missing alerting | No mechanism to detect anomalous patterns |

---

## A10: Server-Side Request Forgery (SSRF)

| Check | How to detect |
|-------|--------------|
| Unvalidated URLs | User-supplied URLs passed to `fetch()`, `requests.get()`, `http.get()` |
| Internal network access | No allowlist for outbound request destinations |
| Redirect following | HTTP client follows redirects to internal addresses |
| DNS rebinding | Resolved IP not checked after DNS lookup |

**Code patterns to grep for:**
- `fetch(userUrl)`, `requests.get(userUrl)`, `http.get(userUrl)`
- URL parameters used to construct outbound requests

---

## Cross-Cutting: Input Validation

Apply to every endpoint/handler that accepts external input.

| Principle | Implementation |
|-----------|---------------|
| **Validate early** | At the boundary, before any processing |
| **Allowlist over denylist** | Define what IS valid, not what is not |
| **Type + shape + range** | Check type, structure, and business rules |
| **Schema validation** | Use Zod, Joi, Pydantic, JSON Schema, or equivalent |
| **Length limits** | String inputs have maximum length constraints |
| **Fail closed** | Invalid input is rejected, not coerced |
| **Separate validation from sanitization** | Validate first, sanitize only if needed for storage/display |
| **File uploads** | Type validation, size limits, stored outside webroot, renamed |

---

## Cross-Cutting: XSS Prevention

| Check | Pass | Fail |
|-------|------|------|
| Output encoding | Framework auto-escapes (React JSX, template engines) | `innerHTML = userInput` |
| `dangerouslySetInnerHTML` | Sanitized with DOMPurify or equivalent | Raw user content |
| URL parameters | Validated and encoded before rendering | Reflected directly in page |
| CSP headers | `script-src` restricts inline scripts | No CSP or `unsafe-inline` |

---

## Cross-Cutting: CSRF Protection

| Check | What to verify |
|-------|---------------|
| **CSRF tokens** | State-changing operations require a token (or use SameSite=Strict cookies) |
| **SameSite cookies** | Session cookies set `SameSite=Lax` or `Strict` |
| **Origin/Referer check** | State-changing endpoints verify Origin or Referer header |
| **Double-submit cookie** | If using cookie auth, CSRF token is tied to the session |

---

## Cross-Cutting: Auth Patterns

| Check | Pass criteria |
|-------|--------------|
| Auth on every route | No endpoint accessible without explicit authentication (except designated public routes) |
| Authorization granularity | Resource-level checks, not just role-level |
| Token rotation | Refresh tokens rotated on use; access tokens short-lived |
| Secure token storage | httpOnly, secure, sameSite cookies for web; secure storage for mobile |
| Logout invalidation | Server-side session/token invalidation on logout |

---

## How to Use This Checklist

1. **Identify the review scope's security surface** — which categories apply?
2. **Check only relevant categories** — a pure utility function does not need CSRF checks.
3. **Every finding needs evidence** — cite the file, line, and the specific vulnerability pattern.
4. **Severity: always HIGH** unless the attack requires physical access or an unlikely chain of conditions.
5. **Zero false negatives** — when uncertain whether something is a vulnerability, report it as a finding.
