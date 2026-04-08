# Architecture Frameworks

## C4 Model

Use the C4 model for architecture visualization at increasing levels of detail:

1. **Context** — system in its environment, external actors and systems
2. **Container** — high-level technology choices (web app, API, database, message queue)
3. **Component** — key components within each container
4. **Code** — class/function level (only for complex areas)

Produce at minimum Context and Container diagrams (as text/ASCII) in the architecture summary.

---

## Cloud Architecture Patterns

Consider these patterns during Phase 4 decisions:

| Pattern | When to use | Trade-off |
|---------|------------|-----------|
| **Strangler Fig** | Migrating from legacy system incrementally | Complexity of running old+new in parallel |
| **Sidecar** | Cross-cutting concerns (logging, auth, monitoring) | Resource overhead per service |
| **Bulkhead** | Isolating failure domains in distributed systems | Increased resource usage |
| **CQRS** | Read-heavy systems with complex queries | Eventual consistency complexity |
| **Event Sourcing** | Audit trails, temporal queries, complex domain | Storage growth, replay complexity |
| **Circuit Breaker** | Calls to unreliable external services | Added latency from health checks |
| **API Gateway** | Multiple backend services need unified frontend | Single point of failure |

---

## Performance Anti-Patterns to Flag

- N+1 queries in data access layer
- Synchronous calls to external services in request path
- Missing pagination on list endpoints
- No caching strategy for repeated reads
- Blocking I/O in async contexts
- Missing connection pooling for database/HTTP
