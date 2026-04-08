# Secrets Management

## Principles

1. **Never commit secrets** — No API keys, passwords, or tokens in source control
2. **Rotate regularly** — Automated rotation on a schedule (90 days minimum)
3. **Least privilege** — Each service gets only the secrets it needs
4. **Audit access** — Log who accessed which secret and when
5. **Encrypt at rest** — Secrets stored encrypted, decrypted only at runtime

## Environment Variables

### Local Development

Use `.env` files for local development only:

```bash
# .env (NEVER committed — must be in .gitignore)
DATABASE_URL=postgres://user:pass@localhost:5432/app
API_KEY=sk-dev-1234567890
REDIS_URL=redis://localhost:6379
```

Provide a template without real values:

```bash
# .env.example (committed — documents required vars)
DATABASE_URL=postgres://user:password@host:5432/dbname
API_KEY=your-api-key-here
REDIS_URL=redis://host:6379
```

### Loading Patterns

| Framework | Method |
|-----------|--------|
| Node.js | `dotenv` package, `process.env.VAR` |
| Python | `python-dotenv`, `os.environ['VAR']` |
| Go | `godotenv`, `os.Getenv("VAR")` |
| Docker | `env_file:` in compose, `--env-file` flag |

### Validation

Always validate required env vars at startup:

```javascript
const required = ['DATABASE_URL', 'API_KEY', 'JWT_SECRET'];
const missing = required.filter(key => !process.env[key]);
if (missing.length > 0) {
  console.error(`Missing required env vars: ${missing.join(', ')}`);
  process.exit(1);
}
```

## CI/CD Secrets

### GitHub Actions

```yaml
# Repository Settings > Secrets and variables > Actions
env:
  DATABASE_URL: ${{ secrets.DATABASE_URL }}

# Environment-scoped secrets (staging vs production)
jobs:
  deploy:
    environment: production
    steps:
      - run: deploy --token ${{ secrets.DEPLOY_TOKEN }}
```

### GitLab CI

```yaml
# Settings > CI/CD > Variables
# Protect variable: only available on protected branches
# Mask variable: hidden in job logs
variables:
  DATABASE_URL: $DATABASE_URL  # Set in CI/CD settings
```

### Principles for CI Secrets
1. Scope secrets to environments (staging secrets != production secrets)
2. Use OIDC authentication for cloud providers instead of long-lived keys
3. Mask secrets in logs (most CI platforms do this automatically)
4. Never echo or print secret values in pipeline steps
5. Review pipeline logs regularly for accidental exposure

## Vault Solutions

### HashiCorp Vault

**Best for:** Self-hosted, enterprise, multi-cloud, fine-grained policies.

```bash
# Store a secret
vault kv put secret/app/database url="postgres://..."

# Retrieve in application
vault kv get -field=url secret/app/database
```

Key features:
- Dynamic secrets (generate DB credentials on demand, auto-revoke)
- Secret leasing and automatic rotation
- PKI certificate management
- Transit encryption as a service

### Cloud-Native Vaults

| Service | Provider | Best For |
|---------|----------|----------|
| AWS Secrets Manager | AWS | RDS credential rotation, AWS-native |
| AWS Parameter Store | AWS | Config + secrets, free tier |
| GCP Secret Manager | GCP | Simple secret storage, IAM-based |
| Azure Key Vault | Azure | Certificates, keys, secrets |

### External Secrets Operator (Kubernetes)

Syncs secrets from external vaults into Kubernetes secrets:

```yaml
apiVersion: external-secrets.io/v1beta1
kind: ExternalSecret
metadata:
  name: app-secrets
spec:
  refreshInterval: 1h
  secretStoreRef:
    name: aws-secrets-manager
    kind: ClusterSecretStore
  target:
    name: app-secrets
  data:
    - secretKey: database-url
      remoteRef:
        key: prod/app/database-url
```

## Rotation Strategy

### Automated Rotation

| Secret Type | Rotation Period | Method |
|-------------|----------------|--------|
| Database passwords | 90 days | Vault dynamic secrets or AWS Secrets Manager rotation |
| API keys | 90 days | Generate new key, update references, revoke old |
| JWT signing keys | 180 days | Dual-key (sign with new, verify with both) |
| TLS certificates | Before expiry | cert-manager auto-renewal |
| SSH keys | Annually | Key pair regeneration |

### Zero-Downtime Rotation

1. Generate new secret
2. Configure application to accept both old and new
3. Update all consumers to use new secret
4. Verify all consumers are using new secret
5. Revoke old secret

## .env Handling Checklist

- `.env` is in `.gitignore`
- `.env.example` is committed with placeholder values
- All required vars are validated at application startup
- Production secrets are in a vault or CI/CD secret store, not `.env` files
- `.dockerignore` excludes `.env*` files
- CI/CD pipeline uses environment-scoped secrets
- Secret values are never logged, even in debug mode

## Common Mistakes

1. **Committing `.env` to git** — Even after removing, it stays in history. Use `git filter-repo` to purge.
2. **Using the same secrets across environments** — Staging DB credentials should differ from production.
3. **Hardcoding secrets in Docker images** — Use runtime env vars or volume-mounted secrets.
4. **Sharing secrets via Slack/email** — Use a vault or secure sharing tool (1Password, Doppler).
5. **No rotation plan** — If a secret is compromised, you need to rotate immediately.
