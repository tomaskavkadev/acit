# API Design Guide

## API Style Comparison

### REST

Resource-oriented architecture over HTTP. Each URL represents a resource; HTTP methods express operations.

| Aspect | Detail |
|--------|--------|
| **Best for** | Public APIs, CRUD-heavy applications, teams wanting simplicity and broad tooling |
| **Strengths** | Universal HTTP tooling, cacheable (GET), self-documenting URLs, mature ecosystem |
| **Weaknesses** | Over-fetching (get full object when you need 2 fields), under-fetching (N+1 requests for related data), no built-in schema |
| **Tooling** | OpenAPI/Swagger for docs, Postman for testing, any HTTP client |

**Design principles:**
- Resources are nouns (`/users`, `/orders`), not verbs (`/getUser`)
- HTTP methods for actions: GET (read), POST (create), PUT/PATCH (update), DELETE (remove)
- Consistent pluralization: `/users/:id`, not `/user/:id`
- Nested resources for relationships: `/users/:id/orders` (but limit to 2 levels deep)

### GraphQL

Query language that lets clients request exactly the data they need in a single request.

| Aspect | Detail |
|--------|--------|
| **Best for** | Mobile apps (bandwidth-sensitive), complex data graphs, multiple client types needing different views |
| **Strengths** | No over-fetching, single endpoint, strongly typed schema, introspection |
| **Weaknesses** | Caching is harder (POST-based), N+1 query problem on the server (needs DataLoader), complexity ceiling, authorization per-field |
| **Tooling** | Apollo, Relay, GraphiQL, codegen for type-safe clients |

**When to choose over REST:**
- Multiple clients (web, mobile, partner) need different data shapes from the same backend
- Deep relationships that cause N+1 REST requests
- Team has GraphQL experience or is willing to invest in learning

**When to avoid:**
- Simple CRUD with flat resources — GraphQL adds complexity without benefit
- File uploads (need multipart workaround or separate endpoint)
- Public API where consumers expect REST conventions

### gRPC

Binary protocol with strongly typed service definitions (Protocol Buffers). Bidirectional streaming.

| Aspect | Detail |
|--------|--------|
| **Best for** | Service-to-service communication, high-throughput internal APIs, streaming |
| **Strengths** | ~10x faster than JSON/REST, type-safe codegen in many languages, streaming, small payload size |
| **Weaknesses** | Not browser-native (needs gRPC-Web or Connect), binary format harder to debug, less tooling for humans |
| **Tooling** | protoc compiler, Buf for schema management, gRPC-Web/Connect for browser clients |

**Common pattern:** gRPC for internal microservice communication + REST or GraphQL for public-facing API.

---

## Authentication Patterns

### OAuth 2.0

Delegation protocol — users authorize applications to act on their behalf without sharing credentials.

| Flow | Use when |
|------|----------|
| **Authorization Code + PKCE** | Web apps, mobile apps, SPAs — the standard flow for user-facing applications |
| **Client Credentials** | Machine-to-machine (server-to-server) communication |
| **Device Code** | CLI tools, smart TVs — devices without a browser |

**Key components:**
- Authorization server (Auth0, Keycloak, Clerk, AWS Cognito)
- Access tokens (short-lived, ~15 min to 1 hour)
- Refresh tokens (longer-lived, stored securely, used to get new access tokens)
- Scopes define what the token can do

### JWT (JSON Web Tokens)

Self-contained tokens carrying claims. The server can verify them without a database lookup.

| Aspect | Detail |
|--------|--------|
| **Structure** | Header.Payload.Signature (base64-encoded) |
| **Verification** | Signature check using shared secret (HMAC) or public key (RSA/ECDSA) |
| **Strengths** | Stateless verification (no DB call), standard format, cross-service trust |
| **Risks** | Cannot be revoked without a blocklist, payload is readable (not encrypted), size grows with claims |

**Best practices:**
- Short expiry (15 min) + refresh token for session continuity
- Use `RS256` (asymmetric) for multi-service architectures — only the auth service has the private key
- Store in httpOnly secure cookies (web) or secure storage (mobile) — never localStorage
- Include only necessary claims (sub, role, org); avoid stuffing data into the token

### API Keys

Simple bearer tokens for identifying the calling application. Not tied to a user.

| Use | Detail |
|-----|--------|
| **Server-to-server** | Service authenticates with a static key |
| **Rate limiting** | Identify the caller for quota enforcement |
| **NOT for user auth** | API keys don't represent a user's identity or permissions |

**Best practices:**
- Prefix keys for identification (`sk_live_`, `pk_test_`)
- Hash keys in the database (never store plaintext)
- Support key rotation (allow multiple active keys per account)

---

## API Versioning

| Strategy | URL | Header | Tradeoff |
|----------|-----|--------|----------|
| **URL path** | `/v1/users` | — | Most visible, easiest to understand; "ugly" URLs, harder to share types between versions |
| **Query param** | `/users?v=1` | — | Less visible; optional versioning, default is latest |
| **Header** | `/users` | `Accept: application/vnd.api+json;version=1` | Clean URLs; harder to test in browser, easy to forget |
| **No versioning** | `/users` | — | Simplest; requires backward-compatible changes only (additive) |

**Recommendation:** Start with no versioning and make additive, backward-compatible changes. When a breaking change is truly needed, use URL path versioning (`/v2/`) because it's the most explicit and debuggable.

---

## Error Handling

### Standard Error Response

Use a consistent error shape across all endpoints:

```json
{
  "error": {
    "code": "VALIDATION_ERROR",
    "message": "Email address is invalid",
    "details": [
      {
        "field": "email",
        "issue": "Must be a valid email address",
        "value": "not-an-email"
      }
    ],
    "request_id": "req_abc123"
  }
}
```

### HTTP Status Code Usage

| Code | Meaning | When to use |
|------|---------|-------------|
| **200** | OK | Successful GET, PUT, PATCH |
| **201** | Created | Successful POST that created a resource |
| **204** | No Content | Successful DELETE |
| **400** | Bad Request | Validation error, malformed input |
| **401** | Unauthorized | Missing or invalid authentication |
| **403** | Forbidden | Authenticated but not authorized for this action |
| **404** | Not Found | Resource doesn't exist |
| **409** | Conflict | Duplicate resource, version conflict |
| **422** | Unprocessable Entity | Semantically invalid (valid JSON, but business rules violated) |
| **429** | Too Many Requests | Rate limit exceeded (include `Retry-After` header) |
| **500** | Internal Server Error | Unexpected server failure (log details, return generic message) |

### Error Codes

Use machine-readable error codes alongside human-readable messages. Clients can switch on the code; users read the message.

```
VALIDATION_ERROR    → Client sent invalid data
AUTH_REQUIRED       → No authentication provided
PERMISSION_DENIED   → Authenticated but not allowed
NOT_FOUND           → Resource doesn't exist
RATE_LIMITED        → Too many requests
INTERNAL_ERROR      → Server failure (generic)
```

---

## Pagination

| Strategy | Pros | Cons | Best for |
|----------|------|------|----------|
| **Offset/Limit** | Simple, supports jumping to page N | Slow on large datasets, inconsistent with concurrent writes | Admin panels, small datasets |
| **Cursor-based** | Consistent, performant at any page depth | Cannot jump to arbitrary page, cursor is opaque | Feeds, timelines, large datasets |
| **Keyset** | Performant, uses indexed columns | Tied to sort order, complex for multi-column sorts | Sorted lists with known sort key |

**Recommendation:** Cursor-based pagination for most APIs. Include `next_cursor` and `has_more` in the response. Use offset/limit only for admin interfaces where page-jumping matters.

---

## Rate Limiting

Protect your API from abuse and ensure fair usage:

- **Token bucket** — steady rate with burst capacity (most common)
- **Sliding window** — count requests in a moving time window
- **Fixed window** — count per calendar interval (simpler, spike at window boundary)

Return `429 Too Many Requests` with `Retry-After` and `X-RateLimit-Limit`/`Remaining`/`Reset` headers. Rate limit by API key, user ID, or IP address depending on auth model.
