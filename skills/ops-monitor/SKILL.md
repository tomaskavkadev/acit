---
name: ops-monitor
description: >
  Use when the user needs to check production health, verify uptime, or review
  SLI/SLO compliance. Also use when the user says "is production healthy",
  "check the status", or "what's the uptime".
  Triggers on /acit:ops-monitor <target>.
allowed-tools: Read, Grep, Glob, Bash, WebFetch
argument-hint: "<url-or-service>"
license: MIT
compatibility: Claude Code, Codex CLI, Antigravity CLI. Optional tools are used when installed.
metadata:
  acit-domain: ops
  acit-tier: balanced
  acit-side-effects: none
effort: medium
---

# ops-monitor — Production Health Monitoring

## Overview

Checks production health endpoints, analyzes service status, and reports on system health. Read-only — never modifies infrastructure.

## Operating Mode: Read-Only Observation

This skill observes and reports. It never modifies infrastructure, restarts services, changes configurations, or deploys fixes. If an issue is found, the skill produces a diagnosis and recommends next steps — the operator decides what action to take.

---

## Quick Start

```
/acit:ops-monitor https://api.example.com/health
/acit:ops-monitor status-page https://status.example.com
/acit:ops-monitor <service-name>
```


## When NOT to Use

- **Deploying code** → use `/acit:ops-deploy`
- **Setting up monitoring** → use `/acit:ops-setup`
- **Product analytics** → use `/acit:bi-analyze`

## Workflow

| Phase | Name | Mode | Description |
|-------|------|------|-------------|
| 1 | **Target Resolution** | Autonomous | Parse input — resolve URL, service name, or status page target |
| 2 | **Health Check** | Autonomous | Fetch endpoints, measure response times, validate response schemas |
| 3 | **Status Analysis** | Autonomous | Classify health state, compare against SLI/SLO thresholds |
| 4 | **Report** | Autonomous | Produce structured health report with findings and recommendations |

## Phase Details

### Phase 1 — Target Resolution

Determine what to check based on the input:

- **Direct URL**: Use as-is for health check fetch
- **Service name**: Look for a known configuration or convention (e.g., `<service>.internal/health`)
- **Status page URL**: Fetch and parse the status page for component-level status
- If the target cannot be resolved, report the ambiguity and ask the operator to clarify

### Phase 2 — Health Check Execution

Fetch the target endpoint(s) using `WebFetch` or `Bash` (curl). Capture:

- HTTP status code
- Response time (ms)
- Response body (JSON health payloads, HTML status pages)
- TLS certificate validity (if HTTPS)
- DNS resolution time (if measurable)

For status pages, extract per-component health indicators.

### Phase 3 — Status Analysis

<observability_pillar type="metrics">

Classify the overall and per-component health:

| Status | Meaning |
|--------|---------|
| **Healthy** | All checks pass, response within SLO thresholds |
| **Degraded** | Service responds but with elevated latency or partial failures |
| **Unhealthy** | Endpoint unreachable, error responses, or SLO breach |
| **Unknown** | Cannot determine status (DNS failure, timeout, ambiguous response) |

Compare observed metrics against SLI/SLO thresholds when available.

**SLI/SLO compliance assessment:**
- Calculate error budget remaining based on observed availability vs SLO target
- Error budget = 1 - SLO target (e.g., 99.9% SLO = 0.1% error budget = 43.2 min/month)
- Flag services where error budget is below 20% remaining

**RED method assessment (for HTTP services):**
- **Rate:** Requests per second (if measurable from metrics endpoint)
- **Errors:** Error rate as percentage of total responses
- **Duration:** Response time distribution (p50, p95, p99 if available)

**USE method assessment (for infrastructure resources):**
- **Utilization:** CPU, memory, disk usage percentages
- **Saturation:** Queue depths, thread pool utilization
- **Errors:** System-level error counts

</observability_pillar>

For detailed classification rules, read [references/health-checks.md](references/health-checks.md).

### Phase 4 — Report

Output a structured health report:

```
## Health Report: <target>
Timestamp: <ISO 8601>
Overall Status: <Healthy|Degraded|Unhealthy|Unknown>

### Checks
- Endpoint: <url>
  Status: <code> | Latency: <ms>ms | Result: <pass/fail>

### SLO Status
- <SLO name>: <current value> vs <target> | Error budget: <remaining>

### Findings
- <observation with evidence>

### Recommendations
- <actionable next step>
```

- **Read-only** — never modifies services, infrastructure, or configuration
- **No credentials** — does not handle secrets; endpoints must be publicly reachable or pre-authenticated
- **No continuous monitoring** — runs a point-in-time check, not a persistent monitor
- **Max 3 retries** per endpoint before marking as unreachable
- **Timeout**: 10 seconds per endpoint fetch; escalate if all endpoints timeout
| Situation | Detection | Response | Escalation |
|-----------|-----------|----------|------------|
| Target URL unreachable | DNS failure or connection refused on all 3 retries | Report as Unhealthy/Unknown with network diagnostic hints (DNS, firewall, service down) | Include in report — operator decides |
| Ambiguous target input | Input is neither a valid URL nor a known service name | Ask operator to clarify; suggest common formats | After 1 clarification attempt |
| Status page format unknown | HTML/JSON does not match known status page providers | Extract whatever structured data is available; report parsing limitations | Include in report with raw data excerpt |
| TLS certificate error | Certificate expired, self-signed, or hostname mismatch | Report the TLS issue as a finding; still attempt the health check with appropriate warnings | Include in report as a critical finding |
| All endpoints timeout | Every fetch exceeds 10-second timeout | Report all endpoints as Unknown; suggest network connectivity or service-level investigation | Include in report — operator decides |
| Partial endpoint failure | Some endpoints healthy, others failing | Report per-endpoint status; overall status reflects worst result | Include in report — no separate escalation |
- **Empty input (no target specified):** Report an error explaining valid input formats (URL, service name, status page URL). Do not attempt any checks.
- **Internal/private URL:** Attempt the fetch. If it fails with connection refused, note that the URL may be internal and not reachable from the current network. Do not retry excessively.
- **Redirect chain:** Follow up to 5 redirects. Report the final destination URL and total redirect count. If redirect count exceeds 5, report as a finding.
- **Non-HTTP service:** If the target appears to be a TCP service (database, Redis, message queue), report that this skill only checks HTTP endpoints and suggest appropriate diagnostic tools.
- **Rate-limited endpoint:** If a 429 response is received, report as Degraded (service alive but under pressure). Do not retry — respect the rate limit.
- **Large response body:** If the health endpoint returns >1MB, truncate the response in the report. Note the response size as a potential issue.
## Rationalization Resistance

### Core rules

1. **Observe only; leave infrastructure unchanged**, because this skill is read-only and changes belong to `ops-deploy` or `ops-incident` with AC approval.
2. **Report health only from endpoints checked in this run**, because health changes by the minute and remembered status is not evidence.

### Rationalization Table

| Excuse the Model Generates | Reality |
|---|---|
| "I checked earlier, it's fine" | Check live. Health changes by the minute. |
| "The service should be up" | 'Should' isn't evidence. Check the endpoint. |

### Red Flags

- "If you find yourself about to modify infrastructure, stop." → Read-only. Report only.
- "If you find yourself reporting health from memory, stop." → Check live endpoints.


## Integration

| Direction | Skills |
|-----------|--------|
| **Called By** | User directly |
| **Calls** | — |
| **Consumes** | Health endpoints, status pages |
| **Produces** | Health report (conversation output) |

## Session Artifacts

| Artifact | Created By | Location | Consumed By |
|----------|-----------|----------|-------------|
| Health report | Phase 4 | stdout | Operator, ops-deploy (pre-deploy verification) |
| Raw check results | Phase 2 | stdout (embedded in report) | Status Analysis (Phase 3) |
| SLO compliance assessment | Phase 3 | stdout (embedded in report) | Operator decision-making |

## References

- **[Health Checks](references/health-checks.md)** — Health check patterns, endpoint design, status page parsing, incident classification, SLI/SLO monitoring guidance
