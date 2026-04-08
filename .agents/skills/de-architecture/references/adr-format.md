# Architecture Decision Record (ADR) Format

## Purpose

ADRs capture the context, decision, and consequences of significant architecture choices. They serve as a log of *why* decisions were made — not just *what* was decided — so future team members understand the reasoning and can evaluate whether circumstances have changed enough to revisit a decision.

## Template

```markdown
# ADR-NNN: <Title>

**Status:** Proposed | Accepted | Deprecated | Superseded by ADR-NNN
**Date:** YYYY-MM-DD
**Deciders:** <who was involved>

## Context

What is the issue that we're seeing that is motivating this decision or change?

Describe the forces at play:
- Technical constraints
- Business requirements
- Team capabilities
- Timeline pressures
- Existing system state

Be specific. Reference concrete numbers, requirements, and findings rather than vague statements.

## Options Considered

### Option 1: <Name>

<Description>

- **Pros:** ...
- **Cons:** ...
- **Estimated effort:** ...

### Option 2: <Name>

<Description>

- **Pros:** ...
- **Cons:** ...
- **Estimated effort:** ...

### Option 3: <Name>

<Description>

- **Pros:** ...
- **Cons:** ...
- **Estimated effort:** ...

## Decision

We will use **<chosen option>**.

<Explain why this option was chosen over the alternatives. Reference the specific forces from the Context section that this option addresses best.>

## Consequences

### Positive

- <What becomes easier or possible>
- <What risks are mitigated>

### Negative

- <What becomes harder>
- <What new risks are introduced>
- <What technical debt is accepted>

### Neutral

- <Side effects that are neither good nor bad>
- <Things the team needs to be aware of>

## Follow-up Actions

- [ ] <Concrete next steps to implement this decision>
- [ ] <Any spikes or POCs needed>
- [ ] <Documentation or training needed>
```

## Numbering

ADRs are numbered sequentially: `ADR-001`, `ADR-002`, etc. Numbers are never reused. When a decision is reversed, the old ADR is marked "Superseded by ADR-NNN" and a new ADR explains why.

## Status Lifecycle

```
Proposed → Accepted → (optionally) Deprecated or Superseded
```

- **Proposed**: Under discussion, not yet committed to
- **Accepted**: Decision is made and being implemented
- **Deprecated**: Decision is no longer relevant (system changed)
- **Superseded**: A newer ADR replaces this one (link to it)

## Example

```markdown
# ADR-001: Use PostgreSQL as Primary Database

**Status:** Accepted
**Date:** 2026-03-10
**Deciders:** Engineering team

## Context

We need a primary database for the SaaS platform. Requirements from intake:
- Complex relational data (users, organizations, permissions, audit logs)
- Strong consistency required for financial transactions
- Expected scale: 50K active users, ~500 req/sec at peak
- Team has experience with PostgreSQL and MySQL
- Budget: prefer open-source to avoid licensing costs

## Options Considered

### Option 1: PostgreSQL

Mature open-source relational database with rich feature set.

- **Pros:** ACID compliant, JSON support, full-text search, strong ecosystem, free
- **Cons:** Vertical scaling has limits; sharding is complex
- **Estimated effort:** Low — team has experience

### Option 2: MySQL

Widely deployed relational database.

- **Pros:** Fast reads, simple replication, large community
- **Cons:** Weaker JSON support, less advanced query planner, less extensible
- **Estimated effort:** Low — team has experience

### Option 3: MongoDB

Document database with flexible schema.

- **Pros:** Schema flexibility, horizontal scaling built-in, JSON-native
- **Cons:** Weaker consistency guarantees (default), no joins, relational data requires denormalization
- **Estimated effort:** Medium — team needs to learn document modeling patterns

## Decision

We will use **PostgreSQL**.

The data model is inherently relational (users belong to organizations, permissions reference roles and resources). PostgreSQL handles this naturally with foreign keys and joins. The JSON column support gives us flexibility for semi-structured data (user preferences, feature flags) without needing a separate document store. The team already has PostgreSQL experience, minimizing ramp-up time.

MongoDB was rejected because forcing relational data into documents creates denormalization complexity that outweighs the schema flexibility benefit at our current scale.

## Consequences

### Positive

- ACID transactions simplify financial operations (no eventual consistency edge cases)
- Rich query capabilities (CTEs, window functions, full-text search) reduce application-layer complexity
- Extensions (PostGIS, pg_cron, pgvector) available if needed later

### Negative

- Write scaling beyond a single primary requires read replicas or partitioning
- Connection management needs attention (pgBouncer recommended at > 200 connections)

### Neutral

- Need to choose an ORM or query builder (Prisma, Drizzle, or raw SQL)
- Migration strategy needed from day one

## Follow-up Actions

- [ ] Set up PostgreSQL with pgBouncer for connection pooling
- [ ] Choose ORM (separate ADR if complex)
- [ ] Define migration workflow (Prisma Migrate or standalone tool)
- [ ] Set up automated backups and point-in-time recovery
```

## Writing Tips

- **Be concrete**: "500 req/sec" is better than "high traffic"
- **Show your work**: The Options Considered section proves the decision wasn't arbitrary
- **Acknowledge tradeoffs**: Every decision has downsides; documenting them builds trust and helps future evaluation
- **Keep it scannable**: Use tables and bullet points; long prose buries key information
- **Date everything**: Context changes; knowing when a decision was made helps evaluate if it's still valid

---

## Worked Example

An ADR for choosing Next.js 14 with App Router for a dashboard project, with context, trade-off analysis, and consequences.

```markdown
# ADR-002: Use Next.js 14 with App Router for the Dashboard Project

**Status:** Accepted
**Date:** 2026-03-06
**Deciders:** AC + de-architecture agent

## Context

We need a frontend framework for the MetricFlow Analytics Dashboard. Requirements from the outcome definition and brainstorm session:

- **Real-time data display:** Dashboard must render live-updating charts and metric cards (WebSocket or SSE data feeds from the Data Connector Pipeline)
- **Server-side rendering:** Initial page load must be fast (<2s LCP) for SEO on marketing pages and perceived performance on dashboard pages
- **API routes:** Need backend endpoints for auth, data proxy, and webhook handling — prefer co-located with frontend to reduce infrastructure complexity
- **Team capability:** AC has 3 years of React experience, 1 year of Next.js experience (Pages Router), no experience with App Router
- **Scale:** Expected 500-2,000 concurrent dashboard users at launch; each user loads 5-15 real-time data widgets
- **Timeline:** 4-week build stage — framework learning curve matters
- **Deployment target:** Vercel (AC has existing Pro plan)
- **Design system:** Will use Radix UI + Tailwind CSS (decided in ADR-001)

Key tension: App Router is the recommended path forward for Next.js and has better streaming/RSC support, but AC has no experience with it. Pages Router is familiar but is in maintenance mode and lacks React Server Components.

## Options Considered

### Option 1: Next.js 14 with App Router

The current recommended architecture for Next.js. Uses React Server Components by default, with client components opted in via `"use client"`.

- **Pros:**
  - React Server Components reduce client-side JavaScript bundle (dashboard has many data display components that don't need interactivity)
  - Streaming SSR enables progressive page loading (dashboard widgets can render as data arrives)
  - Built-in API routes with Edge Runtime support
  - `loading.tsx` and `error.tsx` conventions simplify loading/error state handling across dashboard pages
  - Active development — community resources, bug fixes, and performance improvements are focused here
  - Vercel deployment is zero-config
- **Cons:**
  - AC has no App Router experience — estimated 3-5 day learning curve
  - RSC mental model is different from traditional React (server vs. client boundary decisions)
  - Some Radix UI components require `"use client"` — need to plan component boundaries carefully
  - Caching behavior in App Router can be surprising (aggressive caching by default, needs explicit revalidation for real-time data)
- **Estimated effort:** Medium — framework is familiar (Next.js), but router paradigm is new

### Option 2: Next.js 14 with Pages Router

The legacy architecture that AC is already proficient with. Uses `getServerSideProps` / `getStaticProps` for data fetching.

- **Pros:**
  - AC already knows it — zero learning curve
  - Well-documented with extensive community examples
  - Simpler mental model (everything is a client component by default)
- **Cons:**
  - In maintenance mode — new features go to App Router only
  - No React Server Components — all component JavaScript ships to client (larger bundle for data-heavy dashboard)
  - No streaming SSR — full page must render before any content shows (poor UX for dashboard with 15 widgets)
  - `getServerSideProps` runs sequentially per page — cannot stream individual widget data
  - Mixing Pages and App Router is possible but messy and not recommended
- **Estimated effort:** Low — AC is already proficient

### Option 3: Remix (React Router v7)

Full-stack React framework with nested routing, built-in data loading, and progressive enhancement.

- **Pros:**
  - Excellent data loading with loaders/actions — natural for dashboard data fetching
  - Progressive enhancement by default
  - Good streaming support
  - Simpler deployment model (can run anywhere with Node.js)
- **Cons:**
  - AC has zero Remix experience — estimated 5-7 day learning curve (new framework entirely)
  - Smaller ecosystem than Next.js (fewer component libraries, fewer examples)
  - Deployment to Vercel requires adapter configuration (not zero-config)
  - No React Server Components support yet
  - Would need to evaluate Radix UI compatibility (likely fine, but untested by AC)
- **Estimated effort:** High — entirely new framework

## Decision

We will use **Next.js 14 with App Router**.

The dashboard's primary requirement — rendering 5-15 real-time data widgets with fast initial load — is exactly the use case React Server Components and streaming SSR were designed for. With Pages Router, the entire page blocks on the slowest widget's data fetch. With App Router, each widget can stream independently via Suspense boundaries, showing data as it arrives. For a dashboard where users stare at loading spinners, this is a material UX improvement tied directly to the engagement metric (daily active usage).

The 3-5 day learning curve is a real cost against the 4-week build timeline. However, the AC already knows React and Next.js — the delta is the App Router conventions (file-based routing changes, server/client component boundaries, caching behavior), not a fundamentally new technology. Starting with the Data Connector Pipeline feature (backend-only, no UI) provides 3-4 days of work during which the AC can study App Router patterns before touching dashboard UI.

Pages Router was rejected because it lacks streaming SSR, which directly impacts the primary user experience of the dashboard. Remix was rejected due to the larger learning curve and smaller ecosystem, despite its strong data loading model.

## Consequences

### Positive

- Streaming SSR enables per-widget progressive loading — users see the first widget's data within 1-2 seconds even if other widgets take 5+ seconds
- React Server Components keep ~60% of dashboard components (data display, charts, metric cards) server-side, reducing client bundle by an estimated 40-60KB
- `loading.tsx` convention gives every dashboard page automatic skeleton loading states with minimal code
- Vercel deployment is zero-config, reducing ops overhead

### Negative

- 3-5 day learning curve for App Router conventions — mitigated by scheduling backend feature first
- Radix UI components require explicit `"use client"` boundaries — the team must plan component architecture to avoid accidentally making server components into client components. This is a one-time design decision, not an ongoing burden.
- App Router caching is aggressive by default — real-time dashboard data must use `revalidate: 0` or `dynamic = 'force-dynamic'` on data-fetching pages. Easy to miss and causes stale data bugs if forgotten.
- If AC gets stuck on App Router issues, the fallback is converting specific routes to Pages Router (hybrid is supported) — but this is a last resort, not a plan

### Neutral

- Need to decide on data fetching pattern: Server Components with `fetch()` for initial data + client-side WebSocket for real-time updates. This is a separate design decision that applies regardless of router choice.
- The team should establish a `"use client"` boundary convention early (e.g., page-level layout is server, interactive widgets are client) and document it

## Follow-up Actions

- [ ] Set up Next.js 14 project with App Router, TypeScript strict mode, Tailwind CSS, Radix UI
- [ ] Create `"use client"` boundary convention document (which components are server vs. client)
- [ ] Configure dashboard routes with `dynamic = 'force-dynamic'` to prevent caching of real-time data
- [ ] Test Radix UI component rendering in App Router (confirm no SSR hydration mismatches)
- [ ] Set up Vercel project with preview deployments on PR
```
