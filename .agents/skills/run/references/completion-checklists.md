# Completion Checklists by Project Type

After a project passes Gate 3 (Launch Ready), run the relevant checklist against the actual output. Every item must be verified — not assumed. Mark each item as PASS, FAIL, or N/A with evidence.

**When to use:** After Gate 3 approval, before entering Stage 4 (GTM). Present results to the AC. If any critical item fails, loop back to the relevant build step.

**How to select:** Match the project's output type to the closest checklist below. If the project spans multiple types (e.g., SaaS with a marketing site), run both checklists.

---

## Website / Landing Page / Docs Site

Projects that produce a publicly accessible website where the primary interaction is reading content.

### Content Quality
- [ ] Every page has a unique, descriptive `<title>` (not generic or placeholder)
- [ ] Every page has a meta description (120-160 characters, includes primary keyword)
- [ ] Headings follow a logical hierarchy (h1 → h2 → h3, no skipped levels)
- [ ] No placeholder text ("Lorem ipsum", "Coming soon", "TODO", "TBD")
- [ ] No developer-written content that bypassed copywriter review
- [ ] All links work (0 broken internal links, 0 broken external links)
- [ ] Images have descriptive alt text (not "image" or empty)
- [ ] Content matches the outcome's voice and audience (professional, not generic)

### Visual Quality
- [ ] Site does NOT look like an uncustomized default theme/template
- [ ] Consistent color palette, typography, and spacing across all pages
- [ ] Logo or brand mark present (if applicable)
- [ ] Visual hierarchy guides the eye — headings, whitespace, emphasis used intentionally
- [ ] No layout broken elements (overlapping text, cut-off images, misaligned sections)
- [ ] Favicon configured (not default framework favicon)

### Mobile Experience
- [ ] All pages tested at 375px viewport (iPhone SE size)
- [ ] Touch targets are at least 44x44px
- [ ] No horizontal scrolling on mobile
- [ ] Text is readable without zooming (minimum 16px body text)
- [ ] Navigation works on mobile (hamburger menu or equivalent)
- [ ] Images scale correctly on small screens

### Performance
- [ ] Lighthouse Performance score ≥ 90
- [ ] Lighthouse Accessibility score ≥ 95
- [ ] Lighthouse Best Practices score ≥ 90
- [ ] Lighthouse SEO score ≥ 95
- [ ] First Contentful Paint < 1.8s
- [ ] Largest Contentful Paint < 2.5s

### SEO Foundations
- [ ] `robots.txt` exists and allows crawling
- [ ] `sitemap.xml` exists and lists all pages
- [ ] Canonical URLs set on all pages
- [ ] Open Graph tags present (title, description, image)
- [ ] Structured data (JSON-LD) where applicable

### Analytics
- [ ] Analytics script installed and firing (GA4, Plausible, or equivalent)
- [ ] Verified on running site: events appear in analytics dashboard
- [ ] Primary metric can be tracked with current setup

### Navigation & UX
- [ ] Every page reachable within 2 clicks from homepage
- [ ] 404 page exists and is styled (not default server error)
- [ ] Search works (if applicable — e.g., docs sites)
- [ ] Primary user journey tested end-to-end on running site

---

## SaaS Application / Web App

Projects that produce an interactive application with user accounts, data persistence, and business logic.

### Authentication & Security
- [ ] Login flow works end-to-end (register, login, logout, password reset)
- [ ] Passwords are hashed (never stored in plaintext)
- [ ] Session management works correctly (expiry, refresh, revocation)
- [ ] HTTPS enforced on all routes
- [ ] CSRF protection enabled
- [ ] Rate limiting on auth endpoints
- [ ] No secrets in client-side code or public repos

### Core Functionality
- [ ] Every feature from the spec has been implemented (cross-check features list)
- [ ] CRUD operations work for all data entities
- [ ] Form validation works (client-side AND server-side)
- [ ] Error states are handled gracefully (not raw stack traces)
- [ ] Empty states exist (what does the user see with no data?)
- [ ] Loading states exist (not blank screens during data fetch)

### Data & API
- [ ] Database migrations run without errors
- [ ] API responses have correct status codes (200, 201, 400, 401, 404, 500)
- [ ] API endpoints are documented (OpenAPI/Swagger or equivalent)
- [ ] No N+1 query problems in critical paths
- [ ] Data validation at system boundaries (API input, user forms)

### UX & Design
- [ ] Consistent design language across all screens
- [ ] Navigation is clear — user always knows where they are
- [ ] Primary user journey takes ≤ 5 steps
- [ ] Mobile responsive (if applicable)
- [ ] Accessibility: all interactive elements are keyboard-navigable
- [ ] Accessibility: color contrast meets WCAG AA (4.5:1 for text)

### Monitoring & Observability
- [ ] Health check endpoint exists and returns 200
- [ ] Error tracking configured (Sentry, LogRocket, or equivalent)
- [ ] Key business metrics are tracked (signups, activations, conversions)
- [ ] Uptime monitoring configured

### Deployment
- [ ] CI/CD pipeline runs tests before deploy
- [ ] Staging environment matches production configuration
- [ ] Rollback procedure documented and tested
- [ ] Environment variables are in secrets manager (not hardcoded)

---

## API / Backend Service / Library

Projects that produce a non-visual output consumed by other systems or developers.

### API Quality
- [ ] All endpoints documented (OpenAPI spec, README, or docs site)
- [ ] Request/response examples for every endpoint
- [ ] Error responses are structured and consistent (error codes, messages)
- [ ] Versioning strategy defined (URL path, header, or query param)
- [ ] Rate limiting configured
- [ ] Authentication/authorization on all protected endpoints

### Code Quality
- [ ] Tests exist for all critical paths (unit + integration)
- [ ] Test coverage ≥ 80% on business logic
- [ ] No hardcoded secrets or credentials
- [ ] Dependencies are pinned (lockfile committed)
- [ ] Linter configured and passing (zero warnings)
- [ ] README explains: what it does, how to install, how to use, how to contribute

### Reliability
- [ ] Health check endpoint returns 200
- [ ] Graceful shutdown (handles SIGTERM, drains connections)
- [ ] Retry logic on external service calls
- [ ] Circuit breaker pattern on critical dependencies (if applicable)
- [ ] Database connection pooling configured

### Developer Experience (for libraries/SDKs)
- [ ] Package published to registry (npm, PyPI, crates.io, etc.)
- [ ] Semantic versioning applied
- [ ] Changelog maintained
- [ ] TypeScript types / type hints included
- [ ] Getting-started example that works in under 5 minutes

---

## CLI Tool

Projects that produce a command-line application.

### Functionality
- [ ] `--help` flag works and shows usage, options, and examples
- [ ] `--version` flag shows current version
- [ ] Exit codes: 0 for success, non-zero for errors
- [ ] Error messages are human-readable (not raw stack traces)
- [ ] Stdin/stdout/stderr used correctly (data to stdout, errors to stderr)

### Installation & Distribution
- [ ] Install command documented and works (brew, npm, cargo, pip, etc.)
- [ ] Binary size is reasonable for the platform
- [ ] Works on macOS, Linux (at minimum)
- [ ] No hardcoded paths (uses $HOME, XDG dirs, etc.)

### UX
- [ ] Progress indicators for long-running operations
- [ ] Color output (with `--no-color` flag for CI)
- [ ] Confirmation prompts for destructive actions
- [ ] Tab completion available (if applicable)

---

## E-Commerce / Marketplace

Projects that involve transactions, product listings, or two-sided platforms.

### Product & Catalog
- [ ] Product pages load correctly with all fields (title, description, price, images)
- [ ] Search works and returns relevant results
- [ ] Filtering and sorting work on catalog pages
- [ ] Out-of-stock handling (clear messaging, can't add to cart)

### Checkout & Payments
- [ ] Cart works (add, remove, update quantity, persistence)
- [ ] Checkout flow works end-to-end (cart → shipping → payment → confirmation)
- [ ] Payment integration tested with test cards (Stripe test mode, etc.)
- [ ] Order confirmation email sent
- [ ] Tax calculation correct for target markets

### Trust & Compliance
- [ ] Privacy policy page exists
- [ ] Terms of service page exists
- [ ] Cookie consent banner (if required by market)
- [ ] PCI compliance (payments handled by certified processor, not custom)
- [ ] Refund/return policy visible

---

## Mobile App

Projects that produce a native or hybrid mobile application.

### Platform Basics
- [ ] App installs and launches without crash
- [ ] Works on target OS versions (document minimum versions)
- [ ] Handles orientation changes gracefully (or locks orientation intentionally)
- [ ] Handles interruptions (phone calls, notifications, background/foreground)

### Performance
- [ ] Cold start time < 3 seconds
- [ ] Smooth scrolling (60fps on target devices)
- [ ] Memory usage reasonable (no leaks on repeated navigation)
- [ ] Battery drain acceptable during normal use

### UX
- [ ] Follows platform conventions (iOS Human Interface Guidelines / Material Design)
- [ ] Push notifications work (if applicable)
- [ ] Offline behavior defined (graceful degradation or offline-first)
- [ ] Deep links work (if applicable)

### Distribution
- [ ] App store listing prepared (screenshots, description, keywords)
- [ ] App icon and splash screen configured
- [ ] Privacy policy URL configured (required by app stores)
- [ ] Test builds distributed to reviewers before submission

---

## Data Pipeline / ETL

Projects that process, transform, or move data between systems.

### Data Quality
- [ ] Input validation on all data sources (schema checks, null handling)
- [ ] Output matches expected schema
- [ ] Data deduplication handled
- [ ] Timestamps are timezone-aware (UTC or explicitly tagged)

### Reliability
- [ ] Idempotent processing (safe to re-run without duplicating data)
- [ ] Error handling: failed records are logged, not silently dropped
- [ ] Dead letter queue or error table for failed records
- [ ] Backfill capability (can reprocess historical data)

### Observability
- [ ] Pipeline status dashboard (running, completed, failed)
- [ ] Alert on pipeline failure
- [ ] Row counts logged at each stage (source → transform → destination)
- [ ] Latency tracked (time from source event to destination availability)

### Operations
- [ ] Scheduled runs configured (cron, Airflow DAG, etc.)
- [ ] Credentials stored securely (not in code)
- [ ] Documentation: data flow diagram, schema descriptions, SLA

---

## How to Use This Checklist

### During Gate 3

1. **Identify project type** — match the outcome's output to one or more checklists above
2. **Run the checklist** — verify each item against the actual running output (not the code, not the spec — the real thing)
3. **Mark each item** — PASS (verified with evidence), FAIL (needs fixing), or N/A (doesn't apply with justification)
4. **Present to AC** — show the checklist with results. Any FAIL item needs a decision: fix now, or accept the risk with justification.
5. **Record in state** — add checklist results to the orchestrator state under Gate 3

### After Gate 3

If all critical items pass → proceed to Stage 4 (GTM).
If any critical item fails → loop back to the relevant build step. Do not proceed.

### What is "Critical"?

Any item that directly affects:
- **The primary metric** — if it can't be measured, tracked, or achieved
- **User trust** — broken auth, missing privacy policy, exposed secrets
- **Basic functionality** — feature doesn't work as specified
- **Professional quality** — placeholder content, default theme, broken layout

Non-critical items (nice-to-have polish) can be deferred to Stage 5 (Iterate) with AC approval.
