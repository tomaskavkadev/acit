# Cloud Platforms Comparison

<infrastructure_layer type="infrastructure">

## Platform Overview

### AWS (Amazon Web Services)

**Best for:** Production workloads, enterprise, full control, complex architectures.

| Service | Purpose | Pricing Model |
|---------|---------|---------------|
| ECS/Fargate | Container orchestration | Per vCPU + memory per second |
| Lambda | Serverless functions | Per request + duration |
| RDS | Managed databases | Per instance-hour |
| S3 | Object storage | Per GB stored + requests |
| CloudFront | CDN | Per GB transferred |
| ECR | Container registry | Per GB stored |

**IaC Options:** Terraform, CDK, CloudFormation, Pulumi
**Startup Credits:** AWS Activate — up to $100k for startups

### GCP (Google Cloud Platform)

**Best for:** Data/ML workloads, Kubernetes-native, competitive pricing.

| Service | Purpose | Pricing Model |
|---------|---------|---------------|
| Cloud Run | Serverless containers | Per vCPU-second + memory |
| GKE | Kubernetes | Cluster fee + node costs |
| Cloud SQL | Managed databases | Per instance-hour |
| Cloud Storage | Object storage | Per GB + operations |
| Cloud CDN | CDN | Per GB transferred |

**IaC Options:** Terraform, Pulumi, Deployment Manager
**Startup Credits:** Google for Startups Cloud — up to $200k

### Azure

**Best for:** Enterprise, .NET workloads, hybrid cloud, AD integration.

| Service | Purpose | Pricing Model |
|---------|---------|---------------|
| Container Apps | Serverless containers | Per vCPU-second + memory |
| AKS | Kubernetes | Free control plane + node costs |
| Azure SQL | Managed databases | Per DTU or vCore |
| Blob Storage | Object storage | Per GB + operations |
| Azure CDN | CDN | Per GB transferred |

**IaC Options:** Terraform, Bicep, ARM templates, Pulumi
**Startup Credits:** Microsoft for Startups — up to $150k

### Vercel

**Best for:** Frontend/fullstack Next.js, static sites, edge functions, rapid iteration.

| Feature | Details |
|---------|---------|
| Deploy model | Git push to deploy |
| Edge Functions | V8 isolates, sub-second cold start |
| Serverless Functions | Node.js, Go, Python, Ruby |
| Preview Deploys | Automatic per PR |
| CDN | Global edge network included |

**Pricing:** Free tier generous for hobby. Pro $20/member/mo. Enterprise custom.
**IaC:** Vercel CLI, `vercel.json` config. Terraform provider available.
**Limitations:** Not suited for long-running processes, WebSockets limited, vendor lock-in for edge middleware.

### Railway

**Best for:** Startups wanting Heroku-like simplicity with modern pricing.

| Feature | Details |
|---------|---------|
| Deploy model | Git push, Dockerfile, or Nixpacks auto-detect |
| Databases | One-click Postgres, Redis, MySQL, MongoDB |
| Networking | Private networking between services |
| Scaling | Horizontal and vertical, auto-sleep on hobby |
| Logs | Built-in log aggregation |

**Pricing:** Usage-based. $5/mo base + per vCPU/GB. Free $5 trial credit.
**IaC:** Railway CLI, `railway.toml`. No Terraform provider.
**Limitations:** Fewer regions than hyperscalers, limited compliance certifications.

### Fly.io

**Best for:** Global edge deployment, low-latency applications, microservices.

| Feature | Details |
|---------|---------|
| Deploy model | Docker-based, `fly deploy` |
| Databases | Fly Postgres (managed), LiteFS for SQLite |
| Networking | WireGuard-based private networking |
| Regions | 30+ regions, multi-region by default |
| Scaling | Auto-scale per region |

**Pricing:** Free tier (3 shared VMs). Pay as you go after.
**IaC:** `fly.toml`, Terraform provider available.

### Render

**Best for:** Simple web services, background workers, static sites. Heroku replacement.

| Feature | Details |
|---------|---------|
| Deploy model | Git push, Docker |
| Databases | Managed Postgres included |
| Auto-scaling | Horizontal scaling on paid plans |
| Preview Environments | Automatic per PR |
| Cron Jobs | Built-in scheduled tasks |

**Pricing:** Free tier (with sleep). Starter $7/mo per service.
**IaC:** `render.yaml` blueprint. No Terraform provider.

## Decision Framework

### For MVP / Solo Developer
**Recommended:** Railway or Render
- Minimal config, fast deploys, built-in databases
- Cost: $5-20/mo

### For Growing Startup
**Recommended:** Vercel (frontend) + Railway/Fly.io (backend) or AWS Fargate
- Preview deploys, auto-scaling, reasonable cost
- Cost: $50-200/mo

### For Scale / Enterprise
**Recommended:** AWS, GCP, or Azure
- Full control, compliance, multi-region, SLAs
- Cost: $500+/mo (varies widely)

</infrastructure_layer>

## Serverless Patterns

<infrastructure_layer type="serverless">

### AWS Lambda
- **Runtime:** Node.js, Python, Go, Java, .NET, Rust (custom runtime)
- **Triggers:** API Gateway, S3, SQS, EventBridge, CloudWatch Events
- **Cold start:** 100ms-2s depending on runtime and bundle size
- **Limits:** 15 min max execution, 10 GB memory, 250 MB deployment package
- **IaC:** SAM, Serverless Framework, CDK, Terraform

### Google Cloud Functions / Cloud Run
- **Cloud Functions:** Event-driven, auto-scaling, pay per invocation
- **Cloud Run:** Container-based, scale to zero, HTTP-triggered
- **Best practice:** Use Cloud Run for HTTP services, Cloud Functions for event handlers

### Edge Functions
- **Vercel Edge Functions:** V8 isolates, sub-10ms cold start, limited API surface
- **Cloudflare Workers:** V8 isolates, 128 MB memory, Workers KV for storage
- **Deno Deploy:** TypeScript-native, global distribution, built-in KV
- **Best for:** Request routing, A/B testing, geolocation, auth checks, API response transformation

### When to Choose Serverless
| Signal | Serverless Fit | Container Fit |
|--------|---------------|---------------|
| Traffic pattern | Spiky / unpredictable | Steady baseline |
| Execution time | < 30 seconds | Long-running |
| State | Stateless | Stateful / WebSocket |
| Scale | 0 to thousands of concurrent | Predictable load |
| Cost sensitivity | Pay-per-use preferred | Reserved capacity cheaper |

</infrastructure_layer>

## Networking Fundamentals

<infrastructure_layer type="networking">

### Protocols Awareness
| Protocol | Port | Usage |
|----------|------|-------|
| HTTP | 80 | Web traffic (redirect to HTTPS) |
| HTTPS | 443 | Encrypted web traffic |
| SSH | 22 | Server access, git operations |
| DNS | 53 | Domain name resolution |
| SMTP | 587 | Email sending (TLS) |

### TLS/SSL
- Always terminate TLS at the load balancer or reverse proxy
- Use automated certificate management (Let's Encrypt, cert-manager, ACM)
- Minimum TLS 1.2; prefer TLS 1.3
- HSTS headers for production (`Strict-Transport-Security: max-age=31536000`)

### DNS Management
- Use a managed DNS provider (Cloudflare, Route 53, Google Cloud DNS)
- Set up CNAME records for services, A records for root domains
- Configure health-check-based DNS failover for critical services
- Set reasonable TTLs (300s for services, 3600s for stable records)

</infrastructure_layer>

## Cost Optimization

1. **Right-size instances** — Start small, scale based on metrics not guesses
2. **Use spot/preemptible** — 60-90% savings for fault-tolerant workloads
3. **Auto-scale down** — Scale to zero when idle (Cloud Run, Lambda, Fargate)
4. **Reserved capacity** — 30-60% savings for predictable baseline
5. **CDN for static assets** — Reduce origin server load and egress costs
6. **Monitor spend** — Set budget alerts at 50%, 80%, 100% of monthly target
7. **Clean up unused resources** — Orphaned volumes, old snapshots, unused IPs
