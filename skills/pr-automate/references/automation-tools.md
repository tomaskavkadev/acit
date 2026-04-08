# Automation Tools — Decision Framework

## Quick Selection Matrix

| Approach | Best For | Complexity | Cost | Maintenance |
|----------|----------|------------|------|-------------|
| **GitHub Actions (non-CI)** | Repo-centric workflows, issue triage, release automation | Low-Medium | Free for public repos | Low |
| **Cron Jobs** | Scheduled scripts, data pipelines, cleanup tasks | Low | Free (server cost only) | Medium |
| **Zapier / Make** | Cross-SaaS integration, non-technical stakeholders | Low | Free tier limited; paid scales | Low |
| **Webhook Patterns** | Event-driven real-time reactions, service-to-service | Medium | Free (infrastructure cost) | Medium |
| **n8n** | Self-hosted orchestration, complex multi-step flows, data privacy | Medium-High | Free (self-hosted) | Medium-High |

### Detailed Tool Comparison

| Criterion | Zapier | Make | n8n | GitHub Actions | Custom Script | Cron Job |
|-----------|--------|------|-----|----------------|---------------|----------|
| **No-code friendly** | Yes | Yes | Partial | No | No | No |
| **Self-hosted option** | No | No | Yes | No | Yes | Yes |
| **Visual workflow** | Yes | Yes | Yes | No | No | No |
| **Complex logic** | Limited | Good | Good | Good | Best | Limited |
| **Cost at scale** | High | Medium | Low | Low | Low | Low |
| **Maintenance burden** | Low | Low | Medium | Low | High | Medium |
| **Data privacy** | Cloud | Cloud | On-prem | Cloud | Flexible | Flexible |

### Decision Path

1. Simple SaaS-to-SaaS, non-technical maintainers -> **Zapier/Make**
2. Data must stay on-prem, visual workflows needed -> **n8n**
3. GitHub-centric, developer-maintained -> **GitHub Actions**
4. Complex logic, full control needed -> **Custom Script**
5. Simple scheduled task, existing server -> **Cron Job**

---

## Automation ROI Calculation

### Full ROI Formula

Use this framework to evaluate every automation candidate before implementation:

```
┌─────────────────────────────────────────────────────┐
│ IMPLEMENTATION COST                                  │
│   Development hours x hourly rate          = $A      │
│   Testing and QA hours x hourly rate       = $B      │
│   Tool/platform costs (setup)              = $C      │
│   Training time x hourly rate              = $D      │
│   Total implementation cost                = $A+B+C+D│
├─────────────────────────────────────────────────────┤
│ MONTHLY BENEFITS                                     │
│   Time saved: min_per_run x runs/month / 60 x rate = $E │
│   Error reduction: error_rate x cost/error x runs  = $F │
│   Consistency value (qualitative)          = $G      │
│   Total monthly benefit                    = $E+F+G  │
├─────────────────────────────────────────────────────┤
│ PAYBACK PERIOD                                       │
│   Implementation cost / Monthly benefit    = N months│
├─────────────────────────────────────────────────────┤
│ ONGOING COSTS                                        │
│   Platform subscription                    = $/month │
│   Maintenance hours x hourly rate          = $/month │
│   Monitoring overhead                      = $/month │
└─────────────────────────────────────────────────────┘
```

### ROI Classification

| Payback Period | Classification | Action |
|----------------|---------------|--------|
| < 1 month | **Quick Win** | Implement immediately |
| 1-3 months | **Strong candidate** | Prioritize in next sprint |
| 3-6 months | **Strategic investment** | Plan and budget formally |
| 6-12 months | **Cautious proceed** | Validate assumptions rigorously |
| > 12 months | **Reconsider** | Look for simpler alternatives or skip |

### Hidden Costs to Account For

- **Context switching** — time lost when automation fails and humans must intervene
- **Maintenance drift** — automation that slowly becomes misconfigured over time
- **Dependency risk** — vendor API changes, price increases, service discontinuation
- **Knowledge concentration** — only one person understanding the automation
- **Alert fatigue** — too many monitoring alerts from automated systems

---

## Automation Patterns

### Pattern 1: Scheduled Jobs

**Use when:** Tasks need to run at regular intervals regardless of events.

```
┌──────────┐     ┌──────────┐     ┌──────────┐
│ Schedule │────>│ Execute  │────>│ Report   │
│ (cron)   │     │ (script) │     │ (notify) │
└──────────┘     └──────────┘     └──────────┘
```

**Examples:** Daily reports, weekly cleanups, monthly invoices, database backups.

**Key decisions:**
- Idempotency: can it safely re-run if triggered twice?
- Overlap protection: what if the previous run hasn't finished?
- Timezone handling: whose midnight is "midnight"?

### Pattern 2: Event-Driven Triggers

**Use when:** A response should happen immediately when something occurs.

```
┌──────────┐     ┌──────────┐     ┌──────────┐     ┌──────────┐
│ Event    │────>│ Validate │────>│ Process  │────>│ Act      │
│ (webhook)│     │ (schema) │     │ (logic)  │     │ (output) │
└──────────┘     └──────────┘     └──────────┘     └──────────┘
```

**Examples:** PR opened -> run checks, payment received -> send receipt, form submitted -> create ticket.

**Key decisions:**
- Deduplication: how to handle duplicate events?
- Ordering: does event order matter?
- Backpressure: what if events arrive faster than processing?

### Pattern 3: Approval Workflows

**Use when:** Automated preparation but human judgment required before execution.

```
┌──────────┐     ┌──────────┐     ┌──────────┐     ┌──────────┐
│ Trigger  │────>│ Prepare  │────>│ Human    │────>│ Execute  │
│          │     │ (auto)   │     │ Approval │     │ (auto)   │
└──────────┘     └──────────┘     └──────────┘     └──────────┘
                                   │ reject
                                   └────> [Notify + Archive]
```

**Examples:** Deploy approval, expense approval, content publication, access provisioning.

**Key decisions:**
- Timeout: what happens if no one approves?
- Delegation: who approves if the primary approver is unavailable?
- Audit trail: how are decisions recorded?

### Pattern 4: Data Pipelines

**Use when:** Data needs to move between systems with transformation.

```
┌──────────┐     ┌──────────┐     ┌──────────┐     ┌──────────┐
│ Extract  │────>│Transform │────>│ Validate │────>│ Load     │
│ (source) │     │ (map)    │     │ (check)  │     │ (target) │
└──────────┘     └──────────┘     └──────────┘     └──────────┘
```

**Examples:** CRM sync, reporting aggregation, data warehouse loading, log processing.

**Key decisions:**
- Incremental vs. full: process only new data or everything?
- Error handling: skip bad records or halt the pipeline?
- Recovery: how to re-process if something fails partway?

### Pattern 5: Notification Chains

**Use when:** Different stakeholders need alerts based on conditions and escalation rules.

```
┌──────────┐     ┌──────────┐     ┌──────────┐
│ Detect   │────>│ Route    │────>│ Notify   │
│ (monitor)│     │ (rules)  │     │ (channel)│
└──────────┘     └──────────┘     └──────────┘
                                   │ no response
                                   └────> [Escalate]
```

**Examples:** SLA breach alerts, on-call escalation, status page updates, stakeholder notifications.

**Key decisions:**
- Channel selection: email, Slack, SMS, PagerDuty?
- Escalation timing: how long before escalating?
- De-duplication: avoid alert storms for the same issue

---

## Risk Assessment for Automation

### Failure Mode Analysis

For each automation, evaluate these failure modes before implementation:

| Failure Mode | Likelihood | Impact | Detection | Mitigation |
|-------------|------------|--------|-----------|------------|
| **Complete failure** — automation stops running | Medium | Varies | Health checks, heartbeat monitoring | Fallback to manual; alerting |
| **Partial failure** — some steps succeed, others fail | High | High | Step-level logging, data validation | Transaction-like design; rollback per step |
| **Silent failure** — automation runs but produces wrong output | High | Critical | Output validation, comparison checks | Expected-vs-actual validation; human spot-checks |
| **Cascading failure** — failure triggers failures in other systems | Medium | Critical | Circuit breakers, dependency monitoring | Isolation between automations; rate limiting |
| **Runaway execution** — automation loops or scales uncontrollably | Low | Critical | Execution count limits, duration timeouts | Maximum iteration counts; cost alerts |

### Monitoring Requirements

Every automation must have:

1. **Health check** — "is it running?" (heartbeat, last-success timestamp)
2. **Output validation** — "is it producing correct results?" (spot-check comparison)
3. **Performance tracking** — "is it running within expected time?" (duration monitoring)
4. **Error alerting** — "has something gone wrong?" (error count, failure notification)
5. **Audit logging** — "what happened?" (timestamped action log for debugging)

### Human-in-the-Loop Checkpoints

Identify where human oversight is required:

| Checkpoint Type | When to Use | Implementation |
|----------------|-------------|----------------|
| **Pre-execution approval** | High-impact actions (deployments, deletions) | Slack/email approval with timeout |
| **Threshold review** | Values exceed expected ranges | Alert + pause until human confirms |
| **Periodic audit** | Long-running automations | Weekly review of automation output |
| **Exception handling** | Unusual inputs or edge cases | Route to human queue; automation continues for normal cases |
| **Compliance gate** | Regulated processes | Mandatory sign-off with audit trail |

---

## Incremental Automation Strategy

### Maturity Levels

Never jump straight to full automation. Follow this progression:

| Level | Name | Description | Exit Criteria |
|-------|------|-------------|---------------|
| 0 | **Manual** | Process documented step-by-step | Written SOP exists and is accurate |
| 1 | **Assisted** | Scripts/tools help but human executes | Helper scripts tested and reliable |
| 2 | **Semi-automated** | Automation runs on human trigger | Automation succeeds >95% of runs |
| 3 | **Supervised** | Automation runs automatically; human monitors | 30 days of successful unattended runs |
| 4 | **Fully automated** | End-to-end with monitoring and self-healing | Monitoring, alerting, and runbook in place |

### Transition Checklist

Before advancing to the next level:

- [ ] Current level has been stable for at least 2 weeks
- [ ] Error handling covers all known failure modes
- [ ] Monitoring and alerting are in place for the current level
- [ ] Rollback to previous level is documented and tested
- [ ] Team is trained on the new level's operation
- [ ] AC has approved the advancement

---

## 1. GitHub Actions (Non-CI Uses)

### When to Choose

- The workflow is triggered by GitHub events (issues, PRs, releases, schedules)
- The team already uses GitHub as the primary collaboration platform
- No external SaaS integration is needed, or only via API calls
- You want version-controlled automation living alongside the code

### Capabilities Beyond CI/CD

- **Scheduled workflows**: `cron` syntax for periodic tasks (reports, cleanup, syncs)
- **Issue/PR automation**: auto-label, auto-assign, stale issue management, PR size checks
- **Release automation**: changelog generation, asset publishing, notification dispatch
- **Repository maintenance**: dependency updates, license checks, documentation freshness
- **Webhook receiver**: `repository_dispatch` for external event triggers

### Decision Criteria

| Factor | Assessment |
|--------|-----------|
| Trigger is a GitHub event | Strong fit |
| Needs to run on a schedule | Good fit (cron syntax) |
| Requires external API calls | Acceptable (use `secrets` for credentials) |
| Needs persistent state | Weak fit (use artifacts or external storage) |
| Requires complex branching logic | Acceptable but verbose in YAML |

### Example Use Cases

- Auto-close stale issues after 30 days of inactivity
- Generate weekly contributor activity reports
- Validate PR descriptions against a template
- Sync labels across multiple repositories

---

## 2. Cron Jobs

### When to Choose

- You have a server or container environment available
- The task is a script that runs on a fixed schedule
- No event-driven trigger is needed — purely time-based
- The team is comfortable with shell scripts or a scripting language

### Implementation Options

| Method | Environment | Monitoring |
|--------|-------------|------------|
| System crontab | Linux/macOS server | Log files, mail |
| systemd timers | Linux server | `journalctl`, systemd status |
| Container cron | Docker/K8s | Container logs, health checks |
| Cloud scheduler | GCP Cloud Scheduler, AWS EventBridge | Cloud monitoring dashboards |

### Decision Criteria

| Factor | Assessment |
|--------|-----------|
| Fixed schedule (hourly, daily, weekly) | Strong fit |
| Needs event-driven trigger | Poor fit — use webhooks or Actions |
| Script already exists | Strong fit (wrap and schedule) |
| Needs retry on failure | Requires custom logic or systemd timers |
| Must run in specific environment | Strong fit (runs wherever you deploy) |

### Best Practices

- Always use absolute paths in cron scripts
- Redirect stdout/stderr to log files with rotation
- Use lock files (`flock`) to prevent overlapping runs
- Set up alerting for failures (email, Slack webhook, healthcheck.io)
- Store the crontab in version control (`crontab.txt` in the repo)

---

## 3. Zapier / Make (Integromat)

### When to Choose

- The workflow connects two or more SaaS products (Slack, Google Sheets, Jira, email)
- Non-technical team members need to maintain or modify the automation
- Speed of setup matters more than fine-grained control
- The data volume is low to moderate (free tiers have task limits)

### Platform Comparison

| Feature | Zapier | Make |
|---------|--------|------|
| Ease of use | Simpler, linear flows | Visual builder, branching |
| Pricing | Per-task, expensive at scale | Per-operation, cheaper at volume |
| Complexity | Best for simple A-to-B | Supports complex logic, loops, error handling |
| Integrations | 6000+ apps | 1500+ apps, deeper API access |
| Custom code | Limited (Code by Zapier) | Full HTTP module, JavaScript/Python |

### Decision Criteria

| Factor | Assessment |
|--------|-----------|
| Connects 2+ SaaS tools | Strong fit |
| Non-technical maintainers | Strong fit |
| High volume (>1000 runs/day) | Weak fit (cost scales quickly) |
| Custom business logic | Zapier weak, Make acceptable |
| Data stays on-prem | Poor fit (cloud-only) |

### Common Patterns

- **New form submission -> Slack notification + spreadsheet row + CRM update**
- **Calendar event created -> task in project management tool**
- **Email attachment received -> save to cloud storage + notify team**
- **Stripe payment -> invoice generation + accounting entry**

---

## 4. Webhook Patterns

### When to Choose

- You need real-time reaction to events from external services
- The source system supports webhook delivery (most modern APIs do)
- You want a lightweight, event-driven architecture without polling
- You control the receiving infrastructure

### Architecture

```
[Source Service] --HTTP POST--> [Webhook Receiver] --Process--> [Action]
                                      |
                                [Verify Signature]
                                [Parse Payload]
                                [Route by Event Type]
```

### Implementation Approaches

| Approach | Complexity | Scaling |
|----------|-----------|---------|
| Express/Flask endpoint | Low | Manual (server) |
| Serverless function (Lambda/Cloud Function) | Low-Medium | Automatic |
| API Gateway + queue + worker | Medium | High |
| Webhook relay service (Svix, Hookdeck) | Low | Managed |

### Decision Criteria

| Factor | Assessment |
|--------|-----------|
| Source emits webhooks | Required (check API docs) |
| Real-time response needed | Strong fit |
| Need to process async/batch | Use queue-backed pattern |
| Reliability critical | Add queue + retry + dead letter |
| Multiple event types | Use event router pattern |

### Security Essentials

- **Verify signatures**: HMAC-SHA256 signature validation on every request
- **Idempotency**: Handle duplicate deliveries (use event IDs)
- **Timeout handling**: Respond 200 immediately, process async
- **IP allowlisting**: Restrict to known source IPs when possible
- **Secret rotation**: Plan for webhook secret rotation without downtime

---

## 5. n8n (Self-Hosted Orchestration)

### When to Choose

- You need Zapier/Make-like visual workflows but with full data control
- Data privacy or compliance requirements prevent using cloud automation platforms
- The workflow has complex branching, loops, or error handling
- You want a self-hosted solution with no per-execution costs

### Capabilities

- Visual workflow editor with 400+ integrations
- Self-hosted (Docker, K8s) — data never leaves your infrastructure
- JavaScript/Python code nodes for custom logic
- Built-in error handling with retry and fallback branches
- Webhook triggers and cron schedules
- Queue mode for high-throughput workflows
- Community and enterprise editions

### Decision Criteria

| Factor | Assessment |
|--------|-----------|
| Data must stay on-prem | Strong fit (self-hosted) |
| Complex multi-step orchestration | Strong fit (visual + code) |
| Team wants visual editor | Strong fit |
| No ops capacity for hosting | Weak fit (use Zapier/Make or n8n Cloud) |
| High volume processing | Good fit (queue mode) |
| Need enterprise audit/SSO | Enterprise edition required |

### Deployment Options

| Method | Effort | Best For |
|--------|--------|----------|
| Docker Compose | Low | Small teams, evaluation |
| Kubernetes | Medium | Production, scaling |
| n8n Cloud | None | Teams without ops capacity |

---

## Decision Flowchart

Use this to narrow down the right approach:

1. **Is the trigger a GitHub event?** -> GitHub Actions
2. **Is it purely time-scheduled with an existing script?** -> Cron Jobs
3. **Does it connect multiple SaaS tools with low volume?** -> Zapier/Make
4. **Is it event-driven from an external service?** -> Webhook Patterns
5. **Is it a complex multi-step flow requiring data privacy?** -> n8n
6. **Does it combine multiple patterns?** -> Evaluate hybrid: e.g., GitHub Actions triggering webhooks, cron invoking n8n workflows

## Hybrid Patterns

Many real automations combine approaches:

- **GitHub Actions + Webhook**: Action runs on schedule, calls external webhook for processing
- **Cron + n8n**: Cron triggers n8n workflow via API for complex orchestration
- **Zapier + Webhook**: Zapier catches SaaS events, forwards to custom webhook for processing
- **GitHub Actions + Slack Bot**: Action posts to Slack via webhook, bot handles interactive responses

## Cost Estimation Guide

| Approach | Free Tier | Typical Monthly Cost |
|----------|-----------|---------------------|
| GitHub Actions | 2000 min/month (free repos unlimited) | $0-48 for private repos |
| Cron Jobs | N/A (server cost) | $5-20 (small VPS) |
| Zapier | 100 tasks/month | $20-70 for moderate use |
| Make | 1000 ops/month | $9-29 for moderate use |
| Webhooks | N/A (infrastructure cost) | $0-10 (serverless) |
| n8n | Unlimited (self-hosted) | $0 + hosting ($5-30) |
