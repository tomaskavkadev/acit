# Performance Benchmarks

Targets, measurement methods, and profiling techniques for performance testing.

---

<test_category name="core_web_vitals">

## Core Web Vitals

### Targets

| Metric | Good | Needs Improvement | Poor | Measurement Tool |
|--------|------|-------------------|------|-----------------|
| **LCP** (Largest Contentful Paint) | < 2.5s | 2.5s - 4.0s | > 4.0s | Lighthouse, Web Vitals JS |
| **INP** (Interaction to Next Paint) | < 200ms | 200ms - 500ms | > 500ms | Lighthouse, Web Vitals JS |
| **CLS** (Cumulative Layout Shift) | < 0.1 | 0.1 - 0.25 | > 0.25 | Lighthouse, Web Vitals JS |

### What They Measure

- **LCP** — how long until the largest content element is visible. Affected by: server response time, resource load times, client-side rendering, resource prioritization.
- **INP** — how long between a user interaction and the next visual update. Affected by: JavaScript execution time, main thread blocking, event handler complexity.
- **CLS** — how much the page layout shifts during loading. Affected by: images without dimensions, dynamically injected content, web fonts causing text reflow.

### How to Measure

```bash
# Lighthouse CLI
npx lighthouse <url> --output=json --only-categories=performance

# Lighthouse CI (for CI pipelines)
npx lhci autorun --collect.url=<url>

# Web Vitals in application code (for real user monitoring)
# import { onLCP, onINP, onCLS } from 'web-vitals';
```

### Browser-Based Measurement with agent-browser

```bash
# Open the page under test
agent-browser open http://localhost:3000/dashboard

# Take a full-page screenshot for visual verification
agent-browser screenshot --full

# Check for console performance warnings
agent-browser console

# Monitor network requests to identify slow resources
agent-browser network requests --filter api
```

</test_category>

---

<test_category name="lighthouse">

## Lighthouse Scoring

### Target Scores

| Category | Minimum | Target | Notes |
|----------|---------|--------|-------|
| **Performance** | >= 80 | >= 90 | Below 80 blocks release |
| **Accessibility** | >= 90 | 100 | See accessibility-checklist.md for detailed checks |
| **Best Practices** | >= 90 | >= 95 | Covers security headers, HTTPS, console errors |
| **SEO** | >= 90 | >= 95 | Meta tags, crawlability, mobile-friendliness |

### Scoring Breakdown (Performance)

Lighthouse performance score is a weighted composite:

| Metric | Weight |
|--------|--------|
| Total Blocking Time (TBT) | 30% |
| Largest Contentful Paint (LCP) | 25% |
| Cumulative Layout Shift (CLS) | 25% |
| Speed Index | 10% |
| First Contentful Paint (FCP) | 10% |

### Running Lighthouse

```bash
# Single page
npx lighthouse https://example.com --output=html --output-path=./report.html

# Multiple pages
for url in "/" "/dashboard" "/settings"; do
  npx lighthouse "https://example.com${url}" --output=json --output-path="./report-${url//\//-}.json"
done

# With throttling (simulated 4G)
npx lighthouse <url> --throttling-method=simulate

# Without throttling (measure real performance)
npx lighthouse <url> --throttling-method=provided
```

</test_category>

---

<test_category name="api_response_times">

## API Response Times

### Targets

| Endpoint Type | Target (p50) | Acceptable (p95) | Unacceptable (p99) |
|---------------|-------------|-------------------|-------------------|
| **Health check** | < 50ms | < 100ms | > 200ms |
| **Read (simple)** | < 100ms | < 300ms | > 500ms |
| **Read (complex/aggregation)** | < 300ms | < 800ms | > 1500ms |
| **Write (simple)** | < 200ms | < 500ms | > 1000ms |
| **Write (complex/transaction)** | < 500ms | < 1000ms | > 2000ms |
| **Search/filter** | < 300ms | < 800ms | > 1500ms |
| **File upload** | < 1000ms | < 3000ms | > 5000ms |

### How to Measure

```bash
# Simple timing with curl
curl -o /dev/null -s -w "%{time_total}\n" <url>

# Multiple requests for percentile calculation
for i in $(seq 1 100); do
  curl -o /dev/null -s -w "%{time_total}\n" <url>
done | sort -n

# With headers and authentication
curl -o /dev/null -s -w "%{time_total}\n" \
  -H "Authorization: Bearer <token>" \
  -H "Content-Type: application/json" \
  <url>
```

### Browser-Based API Verification

```bash
# Monitor API calls made by the UI during interaction
agent-browser open http://localhost:3000/dashboard
agent-browser network requests --filter api

# Verify specific API endpoints are called
agent-browser network requests --filter /api/users
```

### What to Report

For each measured endpoint:
- **p50** (median) — typical response time
- **p95** — response time under moderate load
- **p99** — worst-case response time
- **Max** — absolute worst observed
- **Request count** — number of measurements taken

</test_category>

---

<test_category name="load_testing">

## Load Testing

### Patterns

| Pattern | Description | When to Use |
|---------|-------------|-------------|
| **Baseline** | Measure performance under normal expected load | Every release |
| **Stress** | Gradually increase load until failure | Before major releases |
| **Spike** | Sudden burst of traffic | If traffic spikes are expected (launches, events) |
| **Soak** | Sustained moderate load over hours | Check for memory leaks, connection pool exhaustion |
| **Breakpoint** | Increase load until a specific metric degrades | Capacity planning |

### Targets

| Metric | Target | How to Measure |
|--------|--------|---------------|
| **Concurrent users** | Defined by product requirements | k6 |
| **Throughput** | >= N requests/second sustained | k6 |
| **Error rate under load** | < 1% | Count 5xx responses during load test |
| **Response time degradation** | < 2x baseline at peak load | Compare p95 at baseline vs. peak load |

### Load Testing with k6

k6 is the recommended load testing tool. Do not use JMeter or Gatling unless the project already uses them.

```javascript
// load-test.js — example k6 script
import http from 'k6/http';
import { check, sleep } from 'k6';

export const options = {
  stages: [
    { duration: '2m', target: 10 },   // ramp up to 10 users
    { duration: '5m', target: 10 },   // hold at 10 users
    { duration: '2m', target: 50 },   // ramp up to 50 users
    { duration: '5m', target: 50 },   // hold at 50 users
    { duration: '2m', target: 0 },    // ramp down
  ],
  thresholds: {
    http_req_duration: ['p(95)<500'],  // 95% of requests under 500ms
    http_req_failed: ['rate<0.01'],    // less than 1% errors
  },
};

export default function () {
  const res = http.get('http://localhost:3000/api/endpoint');
  check(res, {
    'status is 200': (r) => r.status === 200,
    'response time < 500ms': (r) => r.timings.duration < 500,
  });
  sleep(1);
}
```

```bash
# Run k6 load test
k6 run load-test.js

# Run with custom VUs and duration
k6 run --vus 50 --duration 5m load-test.js

# Run with output to JSON for analysis
k6 run --out json=results.json load-test.js
```

</test_category>

---

<test_category name="memory_cpu">

## Memory and CPU Profiling

### What to Look For

| Issue | Symptom | Detection Method |
|-------|---------|-----------------|
| **Memory leak** | Memory usage grows continuously over time | Heap snapshots at intervals, compare retained objects |
| **Excessive allocation** | High GC pause times, frequent GC cycles | Node `--trace-gc`, Chrome DevTools allocation timeline |
| **CPU bottleneck** | High CPU usage on single thread, slow responses | CPU profiling, flame graphs |
| **Event loop blocking** | High event loop lag, unresponsive server | `perf_hooks.monitorEventLoopDelay()`, clinic.js |
| **Connection pool exhaustion** | Timeouts under load, "too many connections" | Monitor active/idle connections, check pool settings |

### Node.js Profiling

```bash
# Heap snapshot
node --heapsnapshot-signal=SIGUSR2 app.js
kill -USR2 <pid>

# CPU profiling
node --prof app.js
node --prof-process isolate-*.log > profile.txt

# clinic.js (comprehensive profiling)
npx clinic doctor -- node app.js
npx clinic flame -- node app.js
npx clinic bubbleprof -- node app.js
```

### Memory Targets

| Metric | Target | Concern |
|--------|--------|---------|
| Heap usage at startup | < 100MB (typical web server) | High baseline indicates bloated dependencies |
| Heap growth per hour (soak test) | < 5% of baseline | Growth indicates a memory leak |
| Max heap usage under load | < 80% of available memory | Above 80% risks OOM kills |
| GC pause time | < 100ms | Long pauses cause request latency spikes |

</test_category>

---

<test_category name="bundle_size">

## Bundle Size Monitoring

### Targets

| Metric | Target | Tool |
|--------|--------|------|
| **Total JS bundle** (gzipped) | < 200KB | webpack-bundle-analyzer, source-map-explorer |
| **Initial JS** (gzipped) | < 100KB | Lighthouse, bundlesize |
| **CSS bundle** (gzipped) | < 50KB | bundlesize |
| **Largest single chunk** (gzipped) | < 100KB | webpack-bundle-analyzer |
| **Total page weight** (including images) | < 1.5MB | Lighthouse |

### How to Measure

```bash
# webpack-bundle-analyzer
npx webpack-bundle-analyzer dist/stats.json

# source-map-explorer
npx source-map-explorer dist/main.js

# bundlesize (CI integration)
npx bundlesize

# Manual gzip size check
gzip -c dist/main.js | wc -c

# Next.js build analysis
ANALYZE=true npm run build
```

### What to Report

- Total bundle size (raw and gzipped)
- Per-chunk breakdown for the top 5 largest chunks
- Comparison against the previous build (delta)
- Dependencies contributing > 10% of bundle size
- Code splitting effectiveness: how much is loaded on initial page vs. on-demand

</test_category>

---

<test_category name="database_query">

## Database Query Performance

### Targets

| Query Type | Target | Concern |
|------------|--------|---------|
| Simple SELECT by primary key | < 5ms | Above 10ms indicates missing index or connection issue |
| Filtered SELECT with index | < 20ms | Above 50ms: check index usage |
| JOIN across 2-3 tables | < 50ms | Above 100ms: check query plan |
| Aggregation (COUNT, SUM) | < 100ms | Above 500ms: consider materialized views |
| Full-text search | < 200ms | Above 500ms: consider dedicated search engine |
| Batch write (100 rows) | < 500ms | Above 1000ms: check transaction strategy |

### How to Test

```sql
-- Check query execution plan
EXPLAIN ANALYZE SELECT * FROM users WHERE email = 'test@example.com';

-- Identify slow queries (PostgreSQL)
SELECT query, calls, mean_exec_time, total_exec_time
FROM pg_stat_statements
ORDER BY mean_exec_time DESC
LIMIT 20;
```

### N+1 Query Detection

Search for patterns in code:
- Database calls inside `for`/`forEach`/`map` loops
- ORM lazy loading triggered in iteration (`.load()` inside a loop)
- Multiple queries that could be replaced by a single JOIN or IN clause

</test_category>

---

<test_category name="mobile_performance">

## Mobile Performance Testing

### Device Emulation with agent-browser

```bash
# Test on mobile viewport
agent-browser set device "iPhone 14"
agent-browser open http://localhost:3000/page
agent-browser snapshot -i

# Take full-page screenshot for visual review
agent-browser screenshot --full

# Check network requests on mobile
agent-browser network requests --filter api

# Check for mobile-specific errors
agent-browser errors
agent-browser console

# Test tablet viewport
agent-browser set device "iPad Pro"
agent-browser open http://localhost:3000/page
agent-browser snapshot -i

# Reset to desktop
agent-browser set device "Desktop"
```

### Mobile-Specific Targets

| Metric | Target | Notes |
|--------|--------|-------|
| LCP on 4G | < 4.0s | Use Lighthouse with 4G throttling |
| Total page weight | < 1MB | Mobile data plans are limited |
| Touch target size | >= 44x44px | WCAG 2.5.5 |
| Viewport meta tag | `width=device-width` | Must not disable zoom (`maximum-scale=1`) |

</test_category>

---

## How to Use These Benchmarks

1. **Select applicable benchmarks** — not every metric applies to every feature. A backend API does not need CLS testing.
2. **Measure against the defined thresholds** — report the measured value, the threshold, and PASS/FAIL.
3. **Document measurement conditions** — tool used, environment, network throttling, sample size.
4. **Compare against baseline** — if previous measurements exist, report the delta.
5. **Prioritize by impact** — a 5s LCP on the landing page is more critical than a 5s LCP on the admin settings page.
