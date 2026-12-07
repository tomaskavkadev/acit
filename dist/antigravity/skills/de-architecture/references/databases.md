# Database Selection Guide

## Database Categories

### Relational (SQL)

Store data in tables with rows and columns. Enforce schema, support joins, provide ACID transactions.

| Engine | Best for | Strengths | Weaknesses |
|--------|----------|-----------|------------|
| **PostgreSQL** | General purpose, complex queries, JSON hybrid | Rich feature set, extensible (PostGIS, pgvector), strong standards compliance | Write scaling requires effort (partitioning, Citus); connection overhead |
| **MySQL/MariaDB** | Read-heavy web apps, simple schemas | Fast reads, mature replication, huge community | Weaker JSON support, less advanced query planner |
| **SQLite** | Embedded, CLI tools, local-first apps, testing | Zero setup, single file, surprisingly fast for reads | Single writer, no network access, file-level locking |

### Document (NoSQL)

Store data as JSON/BSON documents. Flexible schema, natural fit for hierarchical data.

| Engine | Best for | Strengths | Weaknesses |
|--------|----------|-----------|------------|
| **MongoDB** | Content management, catalogs, rapid prototyping | Schema flexibility, horizontal scaling, rich query language | Weaker consistency by default, joins via `$lookup` are slow, denormalization complexity |
| **CouchDB** | Offline-first, sync scenarios | Built-in replication, conflict resolution, HTTP API | Smaller ecosystem, fewer query capabilities |
| **DynamoDB** | Serverless backends, known access patterns | Fully managed, predictable performance, auto-scaling | Requires upfront access pattern design; complex queries are expensive or impossible |

### Key-Value

Simple get/set by key. Extremely fast for known-key lookups.

| Engine | Best for | Strengths | Weaknesses |
|--------|----------|-----------|------------|
| **Redis** | Caching, sessions, rate limiting, pub/sub, queues | Sub-millisecond reads, rich data structures, Lua scripting | Memory-bound, persistence has tradeoffs |
| **Memcached** | Pure caching | Simple, multi-threaded, predictable | No persistence, limited data structures |
| **Valkey** | Redis alternative (post-license change) | Redis-compatible, open-source (BSD) | Younger community, less tooling |

### Graph

Store data as nodes and edges. Natural for relationship-heavy queries.

| Engine | Best for | Strengths | Weaknesses |
|--------|----------|-----------|------------|
| **Neo4j** | Social networks, recommendation engines, knowledge graphs | Native graph storage, Cypher query language, pattern matching | Scaling is complex, licensing costs (enterprise), less suited for non-graph queries |
| **Amazon Neptune** | Managed graph needs on AWS | Fully managed, supports Gremlin + SPARQL | AWS lock-in, less flexible than Neo4j |

### Time-Series

Optimized for time-stamped data with high write throughput.

| Engine | Best for | Strengths | Weaknesses |
|--------|----------|-----------|------------|
| **ClickHouse** | Analytics, event logging, metrics | Columnar storage, extreme query speed on aggregations | Not for transactional workloads, complex to operate |
| **TimescaleDB** | Time-series on PostgreSQL | Full SQL, PostgreSQL ecosystem, automatic partitioning | Less performant than dedicated TSDB at extreme scale |
| **InfluxDB** | Metrics, monitoring | Purpose-built for metrics, built-in retention policies | Limited query capabilities outside time-series |

---

## ACID Properties

Transactions that are safe and predictable follow ACID:

| Property | Meaning | Why it matters |
|----------|---------|----------------|
| **Atomicity** | Transaction fully completes or fully rolls back | No partial updates — money doesn't disappear mid-transfer |
| **Consistency** | Transaction moves database from one valid state to another | Constraints (foreign keys, checks) are always enforced |
| **Isolation** | Concurrent transactions don't interfere with each other | Read-your-writes, no phantom reads (at serializable level) |
| **Durability** | Committed data survives crashes | Once the database says "committed," the data is safe on disk |

### Isolation Levels (SQL databases)

| Level | Dirty reads | Non-repeatable reads | Phantom reads | Performance |
|-------|-------------|---------------------|---------------|-------------|
| **Read Uncommitted** | Possible | Possible | Possible | Fastest |
| **Read Committed** | No | Possible | Possible | Good (PostgreSQL default) |
| **Repeatable Read** | No | No | Possible | Moderate (MySQL InnoDB default) |
| **Serializable** | No | No | No | Slowest |

Most applications work fine with Read Committed. Bump to Serializable for financial transactions or inventory management where phantom reads cause real problems.

---

## Decision Criteria

Use this framework to narrow down the database choice:

### Step 1: Data Model Fit

| Your data looks like... | Consider |
|------------------------|----------|
| Tables with relationships (users, orders, products) | Relational (PostgreSQL, MySQL) |
| Nested documents with varying structure | Document (MongoDB, DynamoDB) |
| Simple key-value lookups at high speed | Key-value (Redis, DynamoDB) |
| Heavily interconnected entities (social graph, permissions) | Graph (Neo4j) |
| Time-stamped events or metrics | Time-series (TimescaleDB, ClickHouse) |
| Mix of structured + semi-structured | PostgreSQL (tables + JSONB columns) |

### Step 2: Consistency Requirements

| Requirement | Choose |
|------------|--------|
| Strong consistency (financial, inventory) | PostgreSQL, MySQL with SERIALIZABLE |
| Eventual consistency acceptable (social feed, analytics) | MongoDB, DynamoDB, Cassandra |
| Mixed (some operations need strong, others don't) | PostgreSQL for transactions + Redis for caching |

### Step 3: Scale Requirements

| Scale | Approach |
|-------|----------|
| < 10K req/sec reads | Any relational database with connection pooling |
| 10K-100K req/sec reads | Read replicas + caching layer (Redis) |
| > 100K req/sec reads | Sharded database or purpose-built distributed DB |
| High write throughput | DynamoDB, Cassandra, or PostgreSQL with partitioning |
| Variable/spiky traffic | DynamoDB (auto-scaling) or serverless PostgreSQL (Neon, Supabase) |

### Step 4: Operational Complexity Budget

| Budget | Options |
|--------|---------|
| Minimal ops (startup, small team) | Managed services: Supabase, PlanetScale, MongoDB Atlas, DynamoDB |
| Moderate ops (dedicated DBA or SRE) | Self-managed PostgreSQL/MySQL with RDS or equivalent |
| Full ops capability | Any engine; optimize for specific requirements |

---

## Common Patterns

### Polyglot Persistence

Use different databases for different concerns:

```
PostgreSQL  → primary data store (users, orders, business data)
Redis       → caching, sessions, rate limiting
ClickHouse  → analytics and event logging
S3          → file/blob storage
```

This is common and sensible — but each database is an operational dependency. Start with one and add others as proven needs emerge.

### Read Replicas + Caching

For read-heavy workloads (> 80% reads):

```
Writes → Primary database
Reads  → Redis cache (hot data) → Read replica (cache miss) → Primary (fallback)
```

Cache invalidation strategy matters: TTL-based (simple, stale data risk) vs event-driven (complex, fresh data).
