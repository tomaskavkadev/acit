# System Design Patterns

## Architecture Patterns

### Monolith

Single deployable unit containing all application logic.

| Aspect | Detail |
|--------|--------|
| **Best for** | Small teams (< 8), early-stage products, low operational complexity budget |
| **Strengths** | Simple deployment, easy debugging, no network latency between modules, straightforward transactions |
| **Weaknesses** | Scaling is all-or-nothing, long build times at scale, technology lock-in, blast radius is the whole system |
| **Scale ceiling** | Vertical scaling + read replicas; practical limit ~10K req/sec before pain starts |
| **When to evolve** | When deploy frequency drops because teams block each other, or when a single component needs independent scaling |

### Modular Monolith

Monolith with enforced module boundaries — internal APIs between domains, shared database with schema-per-module.

| Aspect | Detail |
|--------|--------|
| **Best for** | Teams planning future decomposition, domain-driven designs that aren't ready for network boundaries |
| **Strengths** | Module isolation without distributed system complexity, easier to extract services later |
| **Weaknesses** | Requires discipline to enforce boundaries (build tooling helps), shared database still a coupling point |
| **Key practice** | Each module owns its schema; cross-module queries go through the module's API, not direct table access |

### Microservices

Independent services communicating over the network, each owning its data.

| Aspect | Detail |
|--------|--------|
| **Best for** | Large teams (> 15), independently scalable components, polyglot requirements |
| **Strengths** | Independent deployment, technology flexibility, fault isolation, team autonomy |
| **Weaknesses** | Distributed system complexity (network failures, eventual consistency, observability), operational overhead |
| **Prerequisites** | CI/CD maturity, container orchestration, distributed tracing, team per service (or small group of services) |
| **Anti-pattern** | Distributed monolith — microservices that must deploy together defeat the purpose |

### Serverless / FaaS

Functions triggered by events, managed infrastructure.

| Aspect | Detail |
|--------|--------|
| **Best for** | Event-driven workloads, variable traffic with idle periods, rapid prototyping |
| **Strengths** | Zero idle cost, automatic scaling, no server management |
| **Weaknesses** | Cold starts (100ms-2s), vendor lock-in, 15-minute execution limits (AWS Lambda), harder to debug locally |
| **Cost model** | Pay per invocation + duration; cheap at low volume, can surprise at high volume with long execution times |

### Event-Driven Architecture

Components communicate through events rather than direct calls.

| Aspect | Detail |
|--------|--------|
| **Best for** | Systems with complex workflows, audit requirements, eventual consistency tolerance |
| **Patterns** | Event sourcing (store events as source of truth), pub/sub (broadcast events), event streaming (ordered log) |
| **Strengths** | Loose coupling, natural audit trail, temporal decoupling, replay capability |
| **Weaknesses** | Eventual consistency complexity, event schema evolution, debugging event chains |
| **Tooling** | Kafka, RabbitMQ, AWS EventBridge, NATS |

### CQRS (Command Query Responsibility Segregation)

Separate models for reading and writing data.

| Aspect | Detail |
|--------|--------|
| **Best for** | Read-heavy systems with complex queries, systems where read and write models diverge significantly |
| **Strengths** | Optimized read models, independent scaling of reads/writes, fits event sourcing naturally |
| **Weaknesses** | Increased complexity, eventual consistency between models, more code to maintain |
| **When NOT to use** | Simple CRUD applications where read and write models are nearly identical |

---

## CAP Theorem

In a distributed system, you can guarantee at most two of three properties during a network partition:

| Property | Meaning |
|----------|---------|
| **Consistency** | Every read returns the most recent write |
| **Availability** | Every request receives a response (not guaranteed to be the most recent) |
| **Partition tolerance** | System continues operating despite network partitions |

Since network partitions are unavoidable in distributed systems, the real choice is between **CP** (consistent but may reject requests during partition) and **AP** (available but may return stale data during partition).

| Choice | Systems | Use when |
|--------|---------|----------|
| **CP** | PostgreSQL, MongoDB (default), etcd, ZooKeeper | Financial transactions, inventory, anything where stale reads cause real harm |
| **AP** | Cassandra, DynamoDB (default), CouchDB | Social feeds, analytics, caching, anything where slightly stale data is acceptable |

---

## Scaling Strategies

### Vertical Scaling

Bigger machine. Simple, effective up to hardware limits.

- **When**: Single-digit thousands of req/sec, database-bound workloads
- **Limit**: Largest available instance (e.g., 24TB RAM on cloud); single point of failure remains

### Horizontal Scaling

More machines behind a load balancer.

- **Requires**: Stateless application tier (session in external store), load balancer, health checks
- **Database**: Read replicas for read scaling; sharding for write scaling (complex)
- **Caching**: Redis/Memcached layer reduces database load by 80-95% for read-heavy workloads

### Auto-Scaling Patterns

| Pattern | Trigger | Best for |
|---------|---------|----------|
| **Target tracking** | CPU/memory threshold | Steady growth workloads |
| **Step scaling** | Metric thresholds with steps | Spiky but predictable traffic |
| **Scheduled** | Time-based | Known traffic patterns (business hours, events) |
| **Predictive** | ML-based forecasting | Gradually changing patterns with lead time |

### Scaling Decision Framework

```
< 100 req/sec    → Single server, vertical scaling
100-1K req/sec   → Horizontal app tier + read replicas
1K-10K req/sec   → Caching layer + CDN + connection pooling
10K-100K req/sec → Microservices + sharding + async processing
> 100K req/sec   → Custom architecture, edge computing, eventual consistency
```

These are rough guidelines — the actual threshold depends on request complexity, data size, and latency requirements.
