---
name: ops-setup
description: >
  Use when the user needs CI/CD pipelines, Dockerfiles, infrastructure-as-code,
  or monitoring configuration. Also use when the user says "set up deployment",
  "configure CI/CD", or "containerize this".
  Triggers on /acit:ops-setup <project>.
argument-hint: "<project>"
license: MIT
compatibility: Claude Code, Codex CLI, Antigravity CLI. Optional tools are used when installed.
metadata:
  acit-domain: ops
  acit-tier: balanced
  acit-side-effects: none
effort: medium
---

# ops-setup — Infrastructure & Deployment Setup

## Overview

Generates production-ready infrastructure configuration for a project. Walks through architecture decisions with the user, agrees on acceptance criteria, then produces CI/CD pipelines, container configuration, infrastructure-as-code, monitoring, and a deployment runbook.

## Quick Start

```
/acit:ops-setup <project>
```

Where `<project>` is the project name or path to analyze.


## When NOT to Use

- **Deploying to an environment** → use `/acit:ops-deploy`
- **Architecture decisions** → use `/acit:de-architecture`
- **Monitoring existing systems** → use `/acit:ops-monitor`

## Workflow

| Phase | Name | Mode | Description |
|-------|------|------|-------------|
| 1 | **Discovery** | Autonomous | Read project structure, detect stack, identify architecture decisions |
| 2 | **Criteria Proposal** | Interactive | Propose acceptance criteria for the infrastructure setup |
| 3 | **AC Approval** | Interactive | User reviews and approves or adjusts the acceptance criteria |
| 4 | **CI/CD Generation** | Autonomous | Generate pipeline configuration (GitHub Actions, GitLab CI, etc.) |
| 5 | **Containerization** | Autonomous | Generate Dockerfiles, compose files, image optimization |
| 6 | **Infrastructure as Code** | Autonomous | Generate IaC templates for the target cloud platform |
| 7 | **Monitoring Setup** | Autonomous | Generate monitoring, alerting, and observability configuration |
| 8 | **Deployment Runbook** | Autonomous | Produce a step-by-step deployment runbook with rollback procedures |
| 9 | **Verification** | Interactive | Walk through deliverables with AC, confirm acceptance criteria met |

## Phase Details

### Phase 1: Discovery

<infrastructure_layer type="assessment">

Analyze the project to determine:
- Language/framework stack (package.json, requirements.txt, go.mod, etc.)
- Existing infrastructure files (Dockerfile, docker-compose, CI configs)
- Environment variable usage and secrets patterns
- Database and service dependencies
- Build and test commands
- OS and runtime requirements (Linux distribution, process management)
- Networking requirements (HTTP/HTTPS, DNS, SSH, TLS/SSL certificates)
- Web server patterns (Nginx, Caddy, Traefik as reverse proxies)
- Serverless fit assessment (Lambda, Cloud Functions, edge functions)

</infrastructure_layer>

### Phase 2-3: Acceptance Criteria

Propose criteria covering:
- Pipeline stages (build, test, lint, deploy)
- Target environments (staging, production)
- Container strategy (single vs multi-stage, base image)
- Cloud platform and deployment target
- Monitoring requirements (uptime SLO, alerting thresholds)
- Secrets management approach
- Web server / reverse proxy configuration
- Serverless vs container-based deployment decision

Present criteria to AC for approval. AC may adjust scope, add requirements, or remove items before proceeding.

### Phase 4: CI/CD Generation

<infrastructure_layer type="ci_cd">

Delegate to the CI/CD Agent. For details on pipeline patterns, caching strategies, and secrets handling, read [references/ci-cd.md](references/ci-cd.md).

</infrastructure_layer>

### Phase 5: Containerization

<infrastructure_layer type="container">

Delegate to the Container Agent. For Dockerfile best practices, multi-stage builds, and image optimization, read [references/docker.md](references/docker.md).

</infrastructure_layer>

### Phase 6: Infrastructure as Code

<infrastructure_layer type="infrastructure">

Delegate to the IaC Agent. For cloud platform comparison and IaC patterns, read [references/cloud-platforms.md](references/cloud-platforms.md).

</infrastructure_layer>

### Phase 7: Monitoring Setup

<infrastructure_layer type="observability">

Delegate to the Monitoring Agent. For observability tooling, SLI/SLO definitions, and alerting strategies, read [references/monitoring.md](references/monitoring.md).

</infrastructure_layer>

### Phase 8: Deployment Runbook

Synthesize outputs from Phases 4-7 into a deployment runbook covering:
- Pre-deployment checklist
- Step-by-step deployment procedure
- Health check verification
- Rollback procedure
- Incident response contacts

### Phase 9: Verification

Walk through each deliverable with the AC:
- Confirm all acceptance criteria are met with evidence
- Verify generated configs are syntactically valid
- Ensure secrets are handled correctly (no hardcoded values)
- Max 3 fix attempts per item before escalation


## Rationalization Resistance

### Core rules

1. **Read the architecture decisions before generating infrastructure config**, because the ADRs fix the platform, runtime, and scaling choices the config has to match.
2. **Get AC approval of the acceptance criteria before generating anything**, because config built against unapproved criteria usually has to be redone.

### Rationalization Table

| Excuse the Model Generates | Reality |
|---|---|
| "Standard Docker setup works" | Read ADRs first. Architecture drives infrastructure choices. |
| "CI/CD is straightforward" | Check the pipeline against the project requirements. |

### Red Flags

- "If you find yourself generating config without reading ADRs, stop." → Architecture first.
- "If you find yourself skipping AC criteria approval, stop." → AC approves before generation.


## Integration

| Direction | Skills |
|-----------|--------|
| **Called By** | `run` (Step 2.6) |
| **Calls** | `cicd-agent`, `container-agent`, `iac-agent`, `monitoring-agent` |
| **Consumes** | ADRs from `de-architecture` |
| **Produces** | CI/CD config, Dockerfiles, IaC, monitoring config, runbook |

## Output Structure

All generated files are placed in the project directory under `ops/` (or as appropriate for the project):

| File | Phase | Content |
|------|-------|---------|
| `.github/workflows/ci.yml` or `.gitlab-ci.yml` | 4 | CI/CD pipeline |
| `Dockerfile` | 5 | Container build |
| `docker-compose.yml` | 5 | Local development and service orchestration |
| `.dockerignore` | 5 | Build context exclusions |
| `infra/` | 6 | IaC templates (Terraform, Pulumi, CDK, etc.) |
| `monitoring/` | 7 | Dashboards, alerts, SLO definitions |
| `DEPLOYMENT.md` | 8 | Deployment runbook |

## Agents

Each phase delegates to a specialist agent:

- **[CI/CD Agent](../../agents/cicd-agent.md)** — Pipeline design and generation
- **[Container Agent](../../agents/container-agent.md)** — Docker and container optimization
- **[IaC Agent](../../agents/iac-agent.md)** — Infrastructure as Code templates
- **[Monitoring Agent](../../agents/monitoring-agent.md)** — Observability and alerting

- **Never hardcodes secrets** — all sensitive values use environment variables or vault references
- **Evidence over claims** — every verification requires proof (command output, config validation)
- **AC approval required** — no generation begins until acceptance criteria are approved
- **Max 3 attempts** per subtask before escalation to AC
- **Idempotent** — running the skill again on the same project updates existing configs rather than duplicating
| Situation | Detection | Response | Escalation |
|-----------|-----------|----------|------------|
| Stack not detected | No package.json, requirements.txt, go.mod, or equivalent found | Ask AC to specify language and framework | After 1 clarification attempt |
| Existing infra conflicts | Pre-existing CI config, Dockerfile, or IaC templates detected | Read and propose improvements; do not overwrite without AC approval | If merge strategy is unclear |
| Agent subtask fails 3x | Agent reports 3 consecutive failures on the same subtask | Skip the subtask, document what failed, continue with remaining phases | Include failed subtask in Phase 9 verification |
| Secrets found in source | Hardcoded API keys, passwords, or tokens in codebase | Halt generation, warn AC, recommend secret rotation | Immediately — do not proceed |
| Build command unknown | No build script, Makefile, or equivalent found | Ask AC for build command; do not guess | After 1 clarification attempt |
| Platform choice ambiguous | Multiple cloud platforms could work, no clear signal | Present decision framework from cloud-platforms reference | AC must decide before Phase 6 |
- **Empty project:** Generate skeleton configs with placeholder comments for each phase. Deliver the skeleton as a starting point rather than failing.
- **Monorepo with multiple services:** Run discovery per service directory. Generate separate container configs per service and a unified CI pipeline. Ask AC to confirm service boundaries if ambiguous.
- **Serverless-only project:** Skip Phase 5 (containerization). Generate serverless deployment config (SAM, Serverless Framework, or platform-native) in Phase 6 instead.
- **Pre-existing full setup:** Audit existing configs, propose improvements, and generate a gap analysis rather than regenerating everything.
- **Partial AC approval:** If AC approves only some phases, generate only those. Do not generate unapproved phases.
## Session Artifacts

| Artifact | Created By | Location | Consumed By |
|----------|-----------|----------|-------------|
| Stack discovery report | Phase 1 | stdout | All subsequent phases |
| Acceptance criteria | Phase 2-3 | stdout (approved by AC) | All generation phases |
| CI/CD pipeline | Phase 4 (CI/CD Agent) | `.github/workflows/ci.yml` or `.gitlab-ci.yml` | Deployment runbook, IaC Agent |
| Dockerfile + compose | Phase 5 (Container Agent) | `Dockerfile`, `docker-compose.yml`, `.dockerignore` | CI/CD Agent, IaC Agent |
| IaC templates | Phase 6 (IaC Agent) | `infra/` | Monitoring Agent, deployment runbook |
| Monitoring config | Phase 7 (Monitoring Agent) | `monitoring/` | Deployment runbook |
| Deployment runbook | Phase 8 | `DEPLOYMENT.md` | Operators, ops-deploy skill |

## References

- **[CI/CD Patterns](references/ci-cd.md)** — Pipeline stages, caching, artifacts, secrets in CI
- **[Docker Best Practices](references/docker.md)** — Multi-stage builds, image optimization, security
- **[Cloud Platforms](references/cloud-platforms.md)** — AWS/GCP/Azure/Vercel/Railway comparison and cost optimization
- **[Monitoring & Observability](references/monitoring.md)** — Prometheus, Grafana, Datadog, SLI/SLO/SLA
- **[Secrets Management](references/secrets-management.md)** — Env vars, vault, rotation, .env handling
