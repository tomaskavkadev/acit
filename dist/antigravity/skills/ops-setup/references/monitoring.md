# Monitoring & Observability

<infrastructure_layer type="observability">

## Three Pillars

<observability_pillar type="overview">

| Pillar | What | Tools |
|--------|------|-------|
| **Metrics** | Numeric measurements over time | Prometheus, Datadog, CloudWatch |
| **Logs** | Discrete events with context | Loki, ELK, CloudWatch Logs |
| **Traces** | Request flow across services | Jaeger, Tempo, Datadog APM |

</observability_pillar>

<observability_pillar type="metrics">

## SLI / SLO / SLA

### Definitions

- **SLI (Service Level Indicator)** — A quantitative measure of service behavior. Example: "99.2% of requests completed in < 200ms."
- **SLO (Service Level Objective)** — A target value for an SLI. Example: "99.9% availability over a 30-day window."
- **SLA (Service Level Agreement)** — A contractual commitment with consequences for breaching an SLO.

### SLI/SLO Workflow

1. **Identify critical user journeys** — What must work for users to get value?
2. **Define SLIs** — Pick measurable indicators for each journey (availability, latency, error rate)
3. **Set SLO targets** — Based on business requirements and historical data (start conservative)
4. **Calculate error budget** — Error budget = 1 - SLO target
5. **Implement monitoring** — Track SLIs continuously with appropriate tooling
6. **Alert on burn rate** — Alert when error budget consumption rate indicates SLO breach within the window
7. **Review monthly** — Assess SLO compliance, adjust targets if needed

### Common SLIs

| SLI | Measurement | Typical SLO |
|-----|-------------|-------------|
| Availability | Successful requests / total requests | 99.9% (three nines) |
| Latency (p50) | Median response time | < 100ms |
| Latency (p99) | 99th percentile response time | < 500ms |
| Error rate | 5xx responses / total responses | < 0.1% |
| Throughput | Requests per second | Depends on capacity plan |

### Error Budget

Error budget = 1 - SLO. For a 99.9% SLO over 30 days:
- Allowed downtime: 43.2 minutes/month
- When budget is exhausted: freeze feature work, prioritize reliability

### Error Budget Calculation

| SLO Target | Monthly Error Budget | Daily Error Budget |
|------------|---------------------|-------------------|
| 99.99% | 4.3 minutes | 8.6 seconds |
| 99.9% | 43.2 minutes | 1.4 minutes |
| 99.5% | 3.6 hours | 7.2 minutes |
| 99% | 7.2 hours | 14.4 minutes |
| 95% | 36 hours | 1.2 hours |

### Burn Rate Alerting

Alert based on how fast the error budget is being consumed, not on absolute thresholds:

| Burn Rate | Meaning | Alert Severity | Window |
|-----------|---------|----------------|--------|
| 14.4x | Budget exhausted in 2 hours | P1 Critical | 5 min |
| 6x | Budget exhausted in 5 hours | P1 Critical | 30 min |
| 3x | Budget exhausted in 10 hours | P2 High | 1 hour |
| 1x | Budget exhausted at end of window | P3 Medium (ticket) | 6 hours |

</observability_pillar>

<observability_pillar type="metrics_tooling">

## Monitoring Tools Ecosystem

### Self-Hosted Stack
| Tool | Role | Best For |
|------|------|----------|
| **Prometheus** | Metrics collection and alerting | Pull-based metrics, Kubernetes-native |
| **Grafana** | Visualization and dashboards | Multi-datasource dashboards, alerting |
| **Alertmanager** | Alert routing and deduplication | Prometheus alert management |
| **Loki** | Log aggregation | Grafana-native log querying |
| **Tempo** | Distributed tracing | Grafana-native trace backend |
| **Mimir** | Long-term metrics storage | Prometheus-compatible, horizontally scalable |

### Managed / SaaS Stack
| Tool | Role | Best For |
|------|------|----------|
| **Datadog** | Full observability platform | Unified metrics/logs/traces, auto-instrumentation |
| **Sentry** | Error tracking and performance | Application-level error monitoring, session replay |
| **Grafana Cloud** | Managed Grafana + Prometheus + Loki + Tempo | Self-hosted stack without infrastructure burden |
| **New Relic** | Full observability | Free tier generous, good for startups |
| **BetterStack (formerly Logtail)** | Uptime + logs | Simple uptime monitoring with incident management |

### Cloud-Native Options
| Tool | Provider | Role |
|------|----------|------|
| **CloudWatch** | AWS | Metrics, logs, alarms, dashboards |
| **Cloud Monitoring** | GCP | Metrics, uptime checks, alerting |
| **Azure Monitor** | Azure | Metrics, logs, Application Insights |

## Prometheus

### Setup Pattern
```yaml
# prometheus.yml
global:
  scrape_interval: 15s
  evaluation_interval: 15s

scrape_configs:
  - job_name: 'app'
    static_configs:
      - targets: ['app:3000']
    metrics_path: /metrics

rule_files:
  - 'alerts/*.yml'
```

### Key Metrics to Expose

**RED Method (for services):**
- **R**ate — requests per second
- **E**rrors — error count per second
- **D**uration — request latency histogram

**USE Method (for resources):**
- **U**tilization — CPU %, memory %, disk %
- **S**aturation — queue depth, thread pool usage
- **E**rrors — hardware/system errors

### Application Instrumentation

```javascript
// Node.js with prom-client
const { collectDefaultMetrics, Histogram, Counter, Registry } = require('prom-client');
const register = new Registry();
collectDefaultMetrics({ register });

const httpDuration = new Histogram({
  name: 'http_request_duration_seconds',
  help: 'HTTP request duration in seconds',
  labelNames: ['method', 'route', 'status'],
  buckets: [0.01, 0.05, 0.1, 0.25, 0.5, 1, 2.5, 5],
  registers: [register],
});
```

## Grafana

### Dashboard Organization
- **Overview** — High-level SLOs, error budget remaining, active alerts
- **Service** — Per-service RED metrics, dependency health
- **Infrastructure** — CPU, memory, disk, network per host/container
- **Business** — Signups, conversions, revenue (if applicable)

### Alert Rules
```yaml
groups:
  - name: app-alerts
    rules:
      - alert: HighErrorRate
        expr: rate(http_requests_total{status=~"5.."}[5m]) / rate(http_requests_total[5m]) > 0.01
        for: 5m
        labels:
          severity: critical
        annotations:
          summary: "Error rate above 1% for 5 minutes"

      - alert: HighLatency
        expr: histogram_quantile(0.99, rate(http_request_duration_seconds_bucket[5m])) > 1
        for: 5m
        labels:
          severity: warning
        annotations:
          summary: "p99 latency above 1s for 5 minutes"
```

## Datadog

### When to Use
- Unified platform (metrics + logs + traces + APM)
- Rich integrations (400+ out-of-the-box)
- Auto-instrumentation for many languages
- Cost: starts at $15/host/mo (infrastructure), $31/host/mo (APM)

### Key Features
- **APM** — Distributed tracing with flame graphs
- **Synthetics** — Uptime monitoring and browser tests
- **Real User Monitoring** — Frontend performance
- **Log Management** — Structured logging with correlation to traces

### Sentry (Error Tracking)
- Application-level exception tracking with stack traces
- Performance monitoring (transaction-level latency)
- Session replay for frontend debugging
- Release health tracking (crash-free sessions)
- Integration: `@sentry/node`, `sentry-sdk` (Python), etc.

</observability_pillar>

## Alerting Strategy

### Severity Levels

| Level | Response Time | Channel | Example |
|-------|--------------|---------|---------|
| **P1 Critical** | < 15 min | PagerDuty + Slack + Phone | Service down, data loss |
| **P2 High** | < 1 hour | Slack + Email | Degraded performance, partial outage |
| **P3 Medium** | Next business day | Slack | Elevated error rate, capacity warning |
| **P4 Low** | Next sprint | Ticket | Non-critical degradation, cost anomaly |

### Alert Design Principles
1. **Alert on symptoms, not causes** — "Error rate > 1%" not "Pod restarted"
2. **Include runbook links** — Every alert links to resolution steps
3. **Avoid alert fatigue** — If an alert fires weekly and is always ignored, delete it
4. **Use SLO-based alerts** — "Error budget burn rate > 10x" catches real issues
5. **Group related alerts** — Avoid 50 alerts for the same root cause

### Alerting Fatigue Prevention

**Alert hygiene practices:**
- **Quarterly alert review:** Delete or adjust every alert that fired >5 times without action
- **Signal-to-noise ratio:** Target <10% false positive rate; track and measure it
- **Escalation paths:** P1 alerts page on-call, P2 go to Slack, P3/P4 create tickets
- **Inhibition rules:** Suppress downstream alerts when upstream is already alerting
- **Maintenance windows:** Silence alerts during planned maintenance

**Noise reduction techniques:**
- Use `for: 5m` (Prometheus) or equivalent hold-off periods to avoid flapping alerts
- Aggregate related alerts (one alert for "3 services degraded" not 3 separate alerts)
- Route informational alerts to dashboards, not notification channels
- Set different thresholds for business hours vs. off-hours

<observability_pillar type="logs">

## Logging Best Practices

### Structured Logging
```json
{
  "timestamp": "2026-03-10T12:00:00Z",
  "level": "error",
  "message": "Payment processing failed",
  "service": "payment-api",
  "trace_id": "abc123",
  "user_id": "usr_456",
  "error_code": "STRIPE_TIMEOUT",
  "duration_ms": 5023
}
```

### Log Levels
- **ERROR** — Something failed, needs attention
- **WARN** — Unexpected but handled, may need attention
- **INFO** — Normal operations, business events
- **DEBUG** — Detailed diagnostic (disabled in production)

### Correlation
- Include `trace_id` in all log entries for cross-service correlation
- Use `request_id` for per-request grouping
- Propagate context via headers (W3C Trace Context, `X-Request-ID`)

### Log Aggregation Patterns

| Stack | Components | Best For |
|-------|-----------|----------|
| **ELK** | Elasticsearch + Logstash + Kibana | Full-text search, complex queries, enterprise |
| **Loki + Grafana** | Loki (storage) + Grafana (query) | Label-based queries, low cost, Grafana ecosystem |
| **CloudWatch Logs** | AWS native | AWS workloads, simple log groups, Insights queries |
| **Datadog Logs** | Datadog platform | Unified with metrics/traces, auto-parsing |

**Loki setup pattern (lightweight alternative to ELK):**
- Ship logs via Promtail (file-based) or Fluentd/Fluent Bit
- Query with LogQL (similar to PromQL but for logs)
- Label-based indexing (service, environment, level) not full-text
- Cost-effective: only indexes labels, stores log lines in object storage

</observability_pillar>

<observability_pillar type="traces">

## Distributed Tracing

### OpenTelemetry (OTel)

OpenTelemetry is the vendor-neutral standard for instrumentation. Use it as the primary tracing implementation.

**Architecture:**
```
Application (OTel SDK) -> OTel Collector -> Backend (Jaeger/Tempo/Datadog)
```

**Auto-instrumentation (zero-code):**
```bash
# Node.js
npm install @opentelemetry/auto-instrumentations-node
node --require @opentelemetry/auto-instrumentations-node/register app.js

# Python
pip install opentelemetry-distro opentelemetry-exporter-otlp
opentelemetry-instrument python app.py
```

**Manual instrumentation (custom spans):**
```javascript
const { trace } = require('@opentelemetry/api');
const tracer = trace.getTracer('my-service');

async function processOrder(order) {
  return tracer.startActiveSpan('process-order', async (span) => {
    span.setAttribute('order.id', order.id);
    try {
      const result = await executeOrder(order);
      span.setStatus({ code: SpanStatusCode.OK });
      return result;
    } catch (err) {
      span.setStatus({ code: SpanStatusCode.ERROR, message: err.message });
      throw err;
    } finally {
      span.end();
    }
  });
}
```

### Trace Backends

| Backend | Type | Best For |
|---------|------|----------|
| **Jaeger** | Self-hosted | Kubernetes-native, open source |
| **Tempo** | Self-hosted | Grafana ecosystem, object storage backend |
| **Datadog APM** | SaaS | Unified platform, flame graphs |
| **AWS X-Ray** | Cloud-native | AWS services auto-instrumented |

### Context Propagation
- Use W3C Trace Context headers (`traceparent`, `tracestate`) as the standard
- Propagate across HTTP, gRPC, and message queue boundaries
- Ensure all services in the call chain participate in tracing

</observability_pillar>

</infrastructure_layer>
