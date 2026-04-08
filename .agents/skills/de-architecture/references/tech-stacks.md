# Technology Stacks by Project Type

## Stack Evaluation Criteria

When comparing stacks, score each on these dimensions (1-5):

| Criterion | What it measures |
|-----------|-----------------|
| **Team fit** | Does the team know this stack? Hiring pool availability? |
| **Ecosystem** | Library maturity, community size, tooling quality |
| **Performance** | Raw throughput, latency profile, resource efficiency |
| **Developer velocity** | Time from idea to deployed feature |
| **Operational cost** | Hosting, monitoring, maintenance burden |
| **Scalability ceiling** | How far can this stack go before requiring re-architecture |

---

## SaaS API / Web Backend

### Option 1: Node.js + Express/Fastify + PostgreSQL

| Criterion | Score | Notes |
|-----------|-------|-------|
| Team fit | 5 | Largest developer pool; JS/TS skills transfer from frontend |
| Ecosystem | 5 | npm has packages for everything; mature ORMs (Prisma, Drizzle, TypeORM) |
| Performance | 3 | Single-threaded event loop; good for I/O, poor for CPU; ~15K req/sec (Fastify) |
| Developer velocity | 5 | Fast iteration, hot reload, shared types with frontend |
| Operational cost | 4 | Low memory footprint; cheap to host |
| Scalability ceiling | 3 | Horizontal scaling straightforward; CPU-bound work needs worker threads or offloading |

**Best when**: Full-stack TypeScript team, rapid iteration matters more than raw performance.

### Option 2: Go + Chi/Fiber + PostgreSQL

| Criterion | Score | Notes |
|-----------|-------|-------|
| Team fit | 3 | Smaller pool but growing; simple language, fast to learn |
| Ecosystem | 3 | Standard library covers most needs; fewer ORM options (sqlc, GORM, Ent) |
| Performance | 5 | Compiled, goroutines for concurrency; ~100K+ req/sec typical |
| Developer velocity | 3 | Explicit error handling is verbose; compile step adds friction; strong typing catches bugs early |
| Operational cost | 5 | Tiny binary, minimal memory; cheapest to run |
| Scalability ceiling | 5 | Built for concurrent systems; scales vertically and horizontally |

**Best when**: Performance is critical, team values simplicity, microservices architecture planned.

### Option 3: Python + FastAPI + PostgreSQL

| Criterion | Score | Notes |
|-----------|-------|-------|
| Team fit | 4 | Large pool; especially strong in data/ML teams |
| Ecosystem | 5 | Rich ecosystem; excellent for data processing, ML integration |
| Performance | 2 | Async helps I/O but GIL limits CPU; ~5K req/sec typical |
| Developer velocity | 5 | Very fast prototyping; type hints + auto-generated docs |
| Operational cost | 3 | Higher memory; may need more instances for same load |
| Scalability ceiling | 2 | GIL is a hard ceiling for CPU work; needs offloading strategy early |

**Best when**: Data-heavy application, ML integration needed, rapid prototyping phase.

### Option 4: Rust + Axum + PostgreSQL

| Criterion | Score | Notes |
|-----------|-------|-------|
| Team fit | 2 | Small hiring pool; steep learning curve |
| Ecosystem | 3 | Growing fast; strong async runtime (Tokio); fewer batteries-included frameworks |
| Performance | 5 | Fastest option; zero-cost abstractions; ~200K+ req/sec |
| Developer velocity | 2 | Borrow checker slows iteration; compile times significant |
| Operational cost | 5 | Extremely efficient; lowest resource usage |
| Scalability ceiling | 5 | No GC pauses, predictable latency; scales to extreme loads |

**Best when**: Latency-critical systems, infrastructure tooling, team already knows Rust.

### Option 5: C# + ASP.NET Core + PostgreSQL/SQL Server

| Criterion | Score | Notes |
|-----------|-------|-------|
| Team fit | 3 | Strong in enterprise; .NET ecosystem is mature |
| Ecosystem | 4 | Entity Framework, SignalR, mature tooling; Azure-native |
| Performance | 4 | JIT compiled; ~50K req/sec; excellent async support |
| Developer velocity | 4 | Strong IDE support (Rider/VS); good scaffolding tools |
| Operational cost | 3 | Moderate memory; SQL Server licensing adds cost (PostgreSQL avoids this) |
| Scalability ceiling | 4 | Proven at enterprise scale; good horizontal scaling story |

**Best when**: Enterprise environment, .NET team, Azure cloud commitment.

---

## Real-Time Application (Chat, Dashboards, Collaboration)

### Option 1: Node.js + Socket.io/ws + Redis Pub/Sub + PostgreSQL

WebSocket-native runtime. Redis handles cross-instance message fanout.

**Tradeoff**: Easiest WebSocket story; Redis adds operational dependency but solves multi-instance pub/sub.

### Option 2: Elixir + Phoenix LiveView + PostgreSQL

BEAM VM provides lightweight processes (millions per node) with built-in distribution.

**Tradeoff**: Exceptional concurrency model; smaller hiring pool; Phoenix LiveView eliminates separate frontend for many UIs.

### Option 3: Go + Gorilla WebSocket + NATS + PostgreSQL

Goroutines map naturally to per-connection handlers. NATS for lightweight pub/sub.

**Tradeoff**: Excellent performance; more manual WebSocket management than Socket.io; NATS is simpler than Redis pub/sub.

---

## CLI Tool / Developer Tooling

### Option 1: TypeScript + Commander/oclif + Node.js

Familiar to web developers; oclif provides plugin architecture.

**Tradeoff**: Requires Node.js runtime on user's machine; npm distribution; slower startup than compiled.

### Option 2: Go + Cobra + single binary

Compiles to a single binary; no runtime dependency; cross-compilation built in.

**Tradeoff**: Best distribution story (single binary); faster startup; less flexibility for plugin systems.

### Option 3: Rust + Clap + single binary

Fastest execution; smallest binary; strong type system catches edge cases.

**Tradeoff**: Slowest development velocity; best runtime performance; ideal for performance-critical tools (ripgrep, fd, bat).

---

## Data Pipeline / ETL

### Option 1: Python + Apache Airflow + PostgreSQL

Industry standard for data orchestration; DAG-based scheduling.

**Tradeoff**: Rich operator ecosystem; Airflow itself is complex to operate; Python is natural for data transforms.

### Option 2: TypeScript + Temporal + PostgreSQL

Durable execution engine; code-first workflow definition; strong typing.

**Tradeoff**: Simpler operational model than Airflow; workflow-as-code; less data-specific tooling.

### Option 3: Python + Prefect/Dagster + DuckDB/PostgreSQL

Modern alternatives to Airflow with better developer experience and local development story.

**Tradeoff**: Easier to get started; Dagster's asset-centric model fits data mesh; newer ecosystem.

---

## Mobile Backend / BaaS

### Option 1: Node.js + Express + PostgreSQL + Firebase Auth

Traditional backend with Firebase handling auth and push notifications.

**Tradeoff**: Full control; more code to write; handles complex business logic well.

### Option 2: Supabase (PostgreSQL + Auth + Realtime + Storage)

Open-source Firebase alternative built on PostgreSQL.

**Tradeoff**: Rapid development; row-level security in PostgreSQL; less flexibility for complex backends; vendor coupling.

### Option 3: Go + Connect (gRPC-Web) + PostgreSQL

Type-safe API contracts shared with mobile clients via protobuf.

**Tradeoff**: Best API contract story; steeper setup; excellent for teams that value API correctness.
