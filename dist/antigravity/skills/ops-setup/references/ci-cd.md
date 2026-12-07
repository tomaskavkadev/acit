# CI/CD Pipeline Patterns

<infrastructure_layer type="ci_cd">

## Pipeline Platforms

### GitHub Actions
- Workflow files in `.github/workflows/`
- YAML-based, event-driven (push, PR, schedule, manual)
- Rich marketplace of reusable actions
- Built-in secrets management via repository/organization secrets
- Matrix builds for multi-version testing

### GitLab CI
- Single `.gitlab-ci.yml` at repo root
- Stage-based pipeline model
- Built-in container registry
- Auto DevOps for common patterns
- Environment-scoped variables

### Other Platforms
- **CircleCI** — Orbs for reusable config, Docker-layer caching
- **Jenkins** — Jenkinsfile, plugin ecosystem, self-hosted
- **Bitbucket Pipelines** — Integrated with Atlassian suite

## Pipeline Stages

A well-structured pipeline follows this stage progression:

```
install → lint → typecheck → test → build → security-scan → deploy
```

### Stage Breakdown

| Stage | Purpose | Typical Duration |
|-------|---------|-----------------|
| **Install** | Dependency resolution + caching | 30s-2min |
| **Lint** | Code style, formatting, static analysis | 15s-1min |
| **Typecheck** | Type safety verification | 15s-2min |
| **Test** | Unit + integration tests | 1-10min |
| **Build** | Compile, bundle, Docker image | 1-5min |
| **Security** | Dependency audit, SAST, container scan | 1-3min |
| **Deploy** | Push to target environment | 1-5min |

### Parallelization

Run independent stages concurrently:
- Lint, typecheck, and test can run in parallel after install
- Security scan can run in parallel with build
- Deploy is sequential and gated

## Caching Strategies

### Node.js
```yaml
- uses: actions/cache@v4
  with:
    path: node_modules
    key: ${{ runner.os }}-node-${{ hashFiles('**/package-lock.json') }}
```

### Python
```yaml
- uses: actions/cache@v4
  with:
    path: ~/.cache/pip
    key: ${{ runner.os }}-pip-${{ hashFiles('**/requirements.txt') }}
```

### Go
```yaml
- uses: actions/cache@v4
  with:
    path: ~/go/pkg/mod
    key: ${{ runner.os }}-go-${{ hashFiles('**/go.sum') }}
```

### Docker Layer Caching
```yaml
- uses: docker/build-push-action@v5
  with:
    cache-from: type=gha
    cache-to: type=gha,mode=max
```

## Artifacts

- Upload test reports, coverage, build outputs
- Use `actions/upload-artifact` / `actions/download-artifact`
- Set retention policies (default 90 days, reduce for large artifacts)
- Share artifacts between jobs in the same workflow

## Secrets in CI

### Principles
1. Never echo secrets in logs
2. Use platform-native secret stores (GitHub Secrets, GitLab CI Variables)
3. Scope secrets to environments (staging vs production)
4. Rotate secrets on a schedule
5. Use OIDC for cloud provider authentication when possible

### GitHub Actions OIDC
```yaml
permissions:
  id-token: write
  contents: read
steps:
  - uses: aws-actions/configure-aws-credentials@v4
    with:
      role-to-assume: arn:aws:iam::role/deploy
      aws-region: us-east-1
```

## Branch Protection & Deploy Gates

- Require PR reviews before merge to main
- Require status checks to pass (lint, test, build)
- Use environment protection rules for production deploys
- Manual approval gates for production
- Auto-deploy to staging on merge to main

## Common Patterns

### Monorepo Path Filtering
```yaml
on:
  push:
    paths:
      - 'packages/api/**'
      - 'shared/**'
```

### Reusable Workflows
```yaml
jobs:
  deploy:
    uses: ./.github/workflows/deploy-template.yml
    with:
      environment: production
    secrets: inherit
```

### Conditional Deploys
- Deploy staging on push to `main`
- Deploy production on release tags (`v*`)
- Preview deploys on PRs (Vercel, Netlify)

## Security Scanning in CI

### SAST (Static Application Security Testing)
- **CodeQL** (GitHub native) — free for public repos, built into Actions
- **Semgrep** — fast, customizable rules, supports many languages
- **Snyk Code** — commercial SAST with IDE integration

### Dependency Scanning
```yaml
# GitHub Actions: npm audit
- run: npm audit --audit-level=critical

# GitHub Actions: Snyk
- uses: snyk/actions/node@master
  env:
    SNYK_TOKEN: ${{ secrets.SNYK_TOKEN }}
```

### Container Scanning
```yaml
# Trivy scan in CI
- uses: aquasecurity/trivy-action@master
  with:
    image-ref: 'app:${{ github.sha }}'
    severity: 'CRITICAL,HIGH'
    exit-code: '1'
```

</infrastructure_layer>
