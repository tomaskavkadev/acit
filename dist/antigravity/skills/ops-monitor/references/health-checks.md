# Health Check Patterns & Monitoring Reference

<observability_pillar type="health_checks">

## Health Endpoint Design

### Standard Health Response Schema

Well-designed health endpoints return structured JSON:

```json
{
  "status": "healthy",
  "version": "2.4.1",
  "uptime": "14d 3h 22m",
  "checks": {
    "database": { "status": "healthy", "latency_ms": 12 },
    "cache": { "status": "healthy", "latency_ms": 2 },
    "queue": { "status": "degraded", "latency_ms": 450, "message": "high backlog" }
  }
}
```

Healthy indicators: `"ok"`, `"healthy"`, `"up"`, `"pass"`, `true`.
Unhealthy indicators: `"error"`, `"unhealthy"`, `"down"`, `"fail"`, `"critical"`, `false`.

When dependency sub-checks are present, the overall status should reflect the worst sub-check.

### Common Endpoint Paths

Check these paths in order of likelihood:

1. `/health` or `/healthz` — Kubernetes-style liveness
2. `/ready` or `/readyz` — Readiness probe
3. `/status` — General status
4. `/api/health` — API-namespaced health
5. `/_ping` — Minimal ping check

### Response Interpretation

| HTTP Code | Interpretation |
|-----------|----------------|
| 200 | Healthy — service is operating normally |
| 204 | Healthy — no body, but service is alive |
| 206 | Degraded — partial health (some components down) |
| 429 | Degraded — rate limited, service is alive but under pressure |
| 500 | Unhealthy — internal error |
| 502/503 | Unhealthy — upstream or service unavailable |
| 504 | Unhealthy — gateway timeout |
| Connection refused | Unhealthy — service not running |
| DNS failure | Unknown — cannot resolve hostname |
| Timeout (>10s) | Unknown — may be network issue or service hang |

### Response Time Thresholds

| Threshold | Classification |
|-----------|---------------|
| < 500ms | Fast |
| 500ms - 2000ms | Acceptable |
| 2000ms - 5000ms | Slow (degraded) |
| > 5000ms | Critical (likely degraded) |
| Timeout (> 10s) | Down |

## Status Page Parsing

### Common Status Page Formats

**Statuspage.io (Atlassian)**: Look for:
- `.component-status` elements or JSON API at `/api/v2/status.json`
- Component list at `/api/v2/components.json`
- Incidents at `/api/v2/incidents.json`

**Instatus / Cachet / Custom**: Look for:
- Structured JSON endpoints
- HTML elements with status indicators (green/yellow/red)
- RSS/Atom feeds for incident history

### Status Page API Pattern

```bash
# Statuspage.io style
curl -s https://status.example.com/api/v2/status.json | jq '.status'
curl -s https://status.example.com/api/v2/components.json | jq '.components[] | {name, status}'
curl -s https://status.example.com/api/v2/incidents.json | jq '.incidents[0]'
```

### Status Page Output Format

When producing a status page summary, use this structure:

```
## System Status — <ISO 8601 timestamp>

**Overall: OPERATIONAL | DEGRADED | PARTIAL OUTAGE | MAJOR OUTAGE**

### Services

| Service | Status | Latency | Since |
|---------|--------|---------|-------|
| ...     | ...    | ...     | ...   |

### Active Incidents

#### [SEV-N] <Title>
- **Affected:** <services>
- **Detected:** <timestamp>
- **Impact:** <user-facing impact>
- **Signals:** <what the health check revealed>

### Recent Changes
<any version changes or config drift detected>
```

## Incident Classification

### Severity Levels

| Severity | Criteria | Example |
|----------|----------|---------|
| **SEV-1 (Critical)** | Complete service outage, data loss risk | All endpoints returning 500, database unreachable |
| **SEV-2 (Major)** | Significant degradation, partial outage | Primary region down, 50%+ error rate |
| **SEV-3 (Minor)** | Noticeable degradation, workaround exists | Elevated latency, single non-critical component down |
| **SEV-4 (Low)** | Cosmetic or minor issue, no user impact | Status page stale, non-critical check flapping |

### Classification Decision Tree

1. Is the service completely unreachable? -> SEV-1
2. Any 5xx response from a primary service? -> SEV-1
3. Is error rate above 50%? -> SEV-2
4. Database dependency down in health response? -> SEV-2
5. Is latency above 3x the SLO target (or > 5s)? -> SEV-2
6. Is latency above 1.5x the SLO target (or 2-5s)? -> SEV-3
7. Is a non-critical component degraded? -> SEV-3
8. Version drift or informational warnings? -> SEV-4
9. Otherwise -> Healthy

### Escalation Signals

Report these prominently when detected:
- Multiple services down simultaneously (possible infrastructure issue)
- Health endpoint itself returning errors (monitoring blind spot)
- Cascading failures (Service A depends on Service B which is down)

</observability_pillar>

<observability_pillar type="metrics">

## RED Method (Rate, Errors, Duration)

Use the RED method for monitoring **request-driven services** (APIs, web servers):

| Metric | What to Measure | PromQL Example |
|--------|----------------|----------------|
| **Rate** | Requests per second | `rate(http_requests_total[5m])` |
| **Errors** | Error requests per second | `rate(http_requests_total{status=~"5.."}[5m])` |
| **Duration** | Request latency distribution | `histogram_quantile(0.99, rate(http_request_duration_seconds_bucket[5m]))` |

### RED Dashboard Panels
- Request rate over time (line chart)
- Error rate as percentage (line chart with threshold line)
- Latency percentiles p50/p95/p99 (multi-line chart)
- Error rate by endpoint (heatmap or table)

## USE Method (Utilization, Saturation, Errors)

Use the USE method for monitoring **resources** (CPU, memory, disk, network):

| Metric | What to Measure | Example |
|--------|----------------|---------|
| **Utilization** | % of resource capacity used | CPU at 75%, memory at 60% |
| **Saturation** | Work queued beyond capacity | Queue depth > 0, swap usage > 0 |
| **Errors** | Resource error count | Disk I/O errors, network packet drops |

### USE for Common Resources
| Resource | Utilization | Saturation | Errors |
|----------|-------------|------------|--------|
| CPU | `node_cpu_seconds_total` | Load average vs CPU count | Machine check exceptions |
| Memory | `node_memory_MemAvailable` | Swap usage, OOM kills | ECC errors |
| Disk | `node_filesystem_avail_bytes` | I/O wait, queue depth | Read/write errors |
| Network | `node_network_transmit_bytes` | Dropped packets, retransmits | Interface errors |

## SLI/SLO Monitoring

### Key Service Level Indicators

| SLI | What It Measures | How to Check |
|-----|------------------|--------------|
| **Availability** | % of successful responses | HTTP status code != 5xx |
| **Latency** | Response time distribution | Measure time-to-first-byte |
| **Error Rate** | % of error responses | Count 4xx + 5xx vs total |
| **Throughput** | Requests per second | Not measurable from single check |
| **Saturation** | Resource utilization | Requires metrics endpoint |

### Common SLO Thresholds

| Tier | Availability | P50 Latency | P99 Latency |
|------|-------------|-------------|-------------|
| **Tier 1 (Critical)** | 99.99% | < 100ms | < 500ms |
| **Tier 2 (Important)** | 99.9% | < 200ms | < 1000ms |
| **Tier 3 (Standard)** | 99.5% | < 500ms | < 3000ms |
| **Tier 4 (Best-effort)** | 95% | < 1000ms | < 5000ms |

### Error Budget

Error budget = 1 - SLO target. For a 99.9% SLO over 30 days:

- Total minutes: 43,200
- Allowed downtime: 43.2 minutes
- If current downtime exceeds budget, flag as SLO breach

### Point-in-Time SLO Assessment

Since this skill runs a single check (not continuous monitoring), assess SLO compliance as:

- **Within SLO**: Response time and status within expected thresholds
- **At risk**: Response time approaching threshold (> 80% of limit)
- **Breaching**: Response time or error status exceeds threshold
- **Cannot assess**: Insufficient data for SLO evaluation (single check only)

### SLI/SLO Workflow for New Services

1. **Start with availability and latency SLIs** — these apply to every HTTP service
2. **Set conservative SLOs** — begin at 99.5% availability, tighten after 30 days of data
3. **Calculate error budget** — Error budget = 1 - SLO (e.g., 99.9% = 43.2 min/month allowed downtime)
4. **Alert on budget burn rate** — not on raw threshold breaches
5. **Review monthly** — adjust SLOs based on actual performance and business needs

</observability_pillar>

## Health Check Execution Patterns

### Retry Strategy

```
Attempt 1: Immediate
Attempt 2: Wait 2 seconds
Attempt 3: Wait 5 seconds
After 3 failures: Mark as unreachable
```

### Curl Commands for Health Checks

```bash
# Basic health check with timing
curl -s -o /dev/null -w "%{http_code} %{time_total}s" https://api.example.com/health

# Full timing breakdown
curl -s -o /dev/null -w "DNS: %{time_namelookup}s\nConnect: %{time_connect}s\nTLS: %{time_appconnect}s\nTTFB: %{time_starttransfer}s\nTotal: %{time_total}s\nHTTP: %{http_code}" https://api.example.com/health

# Health check with timeout
curl -s --max-time 10 --connect-timeout 5 https://api.example.com/health

# Check TLS certificate expiry
curl -s -vI https://api.example.com 2>&1 | grep "expire date"
```

### Multi-Endpoint Check Pattern

When a service exposes multiple endpoints, check in this order:

1. Liveness (`/healthz`) — is the process running?
2. Readiness (`/readyz`) — can it serve traffic?
3. Deep health (`/health`) — are all dependencies OK?
4. Application-specific (`/api/v1/status`) — business logic health

## Configuration Discovery

Look for health check configuration in these locations (in order):

1. Environment variables: `HEALTH_URL`, `STATUS_URL`, `HEALTHCHECK_*`
2. Project files: `health.json`, `health.yml`, `status-checks.json`
3. Docker/K8s configs: `docker-compose.yml` (healthcheck sections), `k8s/*.yml` (livenessProbe, readinessProbe)
4. CI/CD configs: `.github/workflows/*.yml` (health check steps)

<observability_pillar type="alerting">

## Alerting Fatigue Prevention

### Alert Hygiene Rules
- **Delete unused alerts:** If an alert fires >5 times/quarter and is always dismissed, remove it
- **Signal-to-noise target:** <10% false positive rate
- **Severity discipline:** Only P1 alerts page on-call; P2 go to Slack; P3/P4 create tickets
- **Inhibition:** Suppress downstream alerts when the root cause alert is already firing
- **Hold-off periods:** Use `for: 5m` to avoid flapping alerts

### Escalation Paths
| Severity | Initial Channel | Escalation After | Final Escalation |
|----------|----------------|-------------------|-----------------|
| P1 | PagerDuty on-call | 15 min | Engineering manager |
| P2 | Slack #incidents | 1 hour | Team lead |
| P3 | Slack #ops | Next business day | Sprint planning |
| P4 | Ticket system | Next sprint | Backlog review |

</observability_pillar>

<observability_pillar type="logs">

## Log Aggregation Patterns

### Stack Comparison
| Stack | Best For | Complexity | Cost Model |
|-------|----------|------------|------------|
| **ELK (Elasticsearch + Logstash + Kibana)** | Full-text search, complex queries | High | Self-hosted or Elastic Cloud |
| **Loki + Grafana** | Label-based queries, Grafana ecosystem | Medium | Self-hosted or Grafana Cloud |
| **CloudWatch Logs** | AWS-native workloads | Low | Per GB ingested + stored |
| **Datadog Logs** | Unified observability platform | Low | Per GB ingested |

### Structured Logging Requirements
- All log entries must be JSON-formatted in production
- Required fields: `timestamp`, `level`, `message`, `service`
- Recommended fields: `trace_id`, `request_id`, `user_id`, `duration_ms`
- Never log: passwords, tokens, PII, credit card numbers

</observability_pillar>

<observability_pillar type="traces">

## Distributed Tracing with OpenTelemetry

### When Tracing Matters
- Microservice architectures (>2 services in a request path)
- Debugging latency spikes across service boundaries
- Understanding request flow and dependency chains
- Identifying bottleneck services

### Context Propagation
- Use W3C Trace Context headers (`traceparent`, `tracestate`)
- Propagate across HTTP, gRPC, and message queue boundaries
- Ensure all services in the call chain participate in tracing

### Trace-Log Correlation
Include `trace_id` in all log entries so that logs and traces can be cross-referenced:
```json
{
  "timestamp": "2026-03-11T12:00:00Z",
  "level": "error",
  "message": "Payment timeout",
  "trace_id": "abc123def456",
  "span_id": "789ghi",
  "service": "payment-api"
}
```

</observability_pillar>

## Redaction Rules

Never include in output:
- Bearer tokens or API keys found in response headers
- Database connection strings
- Internal IP addresses (replace with `[internal]`)
- Credentials in URL parameters
