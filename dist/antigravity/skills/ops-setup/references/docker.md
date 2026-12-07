# Docker Best Practices

<infrastructure_layer type="container">

## Dockerfile Structure

### Multi-Stage Builds

Multi-stage builds reduce final image size by separating build dependencies from runtime:

```dockerfile
# Stage 1: Build
FROM node:22-alpine AS builder
WORKDIR /app
COPY package*.json ./
RUN npm ci --ignore-scripts
COPY . .
RUN npm run build

# Stage 2: Runtime
FROM node:22-alpine AS runtime
WORKDIR /app
COPY --from=builder /app/dist ./dist
COPY --from=builder /app/node_modules ./node_modules
COPY package*.json ./
EXPOSE 3000
USER node
CMD ["node", "dist/index.js"]
```

### Language-Specific Patterns

#### Python
```dockerfile
FROM python:3.12-slim AS builder
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir --prefix=/install -r requirements.txt

FROM python:3.12-slim
WORKDIR /app
COPY --from=builder /install /usr/local
COPY . .
USER nobody
CMD ["python", "-m", "app"]
```

#### Go
```dockerfile
FROM golang:1.22-alpine AS builder
WORKDIR /app
COPY go.* ./
RUN go mod download
COPY . .
RUN CGO_ENABLED=0 go build -ldflags="-s -w" -o /server

FROM scratch
COPY --from=builder /server /server
COPY --from=builder /etc/ssl/certs/ca-certificates.crt /etc/ssl/certs/
EXPOSE 8080
ENTRYPOINT ["/server"]
```

## Image Optimization

### Size Reduction
1. **Use Alpine or slim base images** — `node:22-alpine` (< 200MB) vs `node:22` (> 1GB)
2. **Multi-stage builds** — keep build tools out of final image
3. **Minimize layers** — combine related RUN commands with `&&`
4. **Clean up in the same layer** — `RUN apt-get install -y pkg && rm -rf /var/lib/apt/lists/*`
5. **Use .dockerignore** — exclude node_modules, .git, tests, docs

### .dockerignore
```
.git
.github
node_modules
*.md
.env*
.vscode
coverage
test
__tests__
```

### Layer Caching
- Copy dependency files first (`package.json`, `requirements.txt`)
- Install dependencies before copying source code
- Source code changes invalidate fewer layers this way

## Security

### Principles
1. **Run as non-root** — always include `USER node` / `USER nobody`
2. **Pin base image versions** — `node:22.12-alpine`, not `node:latest`
3. **Scan images** — `docker scout`, `trivy`, `snyk container`
4. **No secrets in images** — use build args only for non-sensitive build config
5. **Read-only filesystem** — use `--read-only` flag where possible
6. **Drop capabilities** — `--cap-drop=ALL` and add back only what is needed

### Health Checks
```dockerfile
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD curl -f http://localhost:3000/health || exit 1
```

## Docker Compose

### Development Setup
```yaml
services:
  app:
    build:
      context: .
      target: builder
    volumes:
      - .:/app
      - /app/node_modules
    ports:
      - "3000:3000"
    environment:
      - NODE_ENV=development
    depends_on:
      db:
        condition: service_healthy

  db:
    image: postgres:16-alpine
    environment:
      POSTGRES_DB: app
      POSTGRES_USER: app
      POSTGRES_PASSWORD: ${DB_PASSWORD:-devpassword}
    volumes:
      - db_data:/var/lib/postgresql/data
    ports:
      - "5432:5432"
    healthcheck:
      test: ["CMD-SHELL", "pg_isready -U app"]
      interval: 5s
      timeout: 3s
      retries: 5

volumes:
  db_data:
```

### Production Compose
- Use `image:` instead of `build:` (pre-built images)
- Set `restart: unless-stopped`
- Configure resource limits (`deploy.resources.limits`)
- Use named networks for service isolation
- External volumes for persistence

## Registry Patterns

### Tagging Strategy
- `latest` — most recent build from main
- `v1.2.3` — semantic version (immutable)
- `sha-abc1234` — git SHA for traceability
- `main-20260310` — branch + date for staging

### Multi-Platform Builds
```bash
docker buildx build --platform linux/amd64,linux/arm64 -t app:latest --push .
```

## Web Server Patterns (Reverse Proxy)

### Nginx (Static Sites / Reverse Proxy)
```dockerfile
# Multi-stage: build then serve with Nginx
FROM node:22-alpine AS builder
WORKDIR /app
COPY package*.json ./
RUN npm ci
COPY . .
RUN npm run build

FROM nginx:alpine
COPY --from=builder /app/dist /usr/share/nginx/html
COPY nginx.conf /etc/nginx/conf.d/default.conf
EXPOSE 80
```

### Caddy (Automatic HTTPS)
```dockerfile
FROM caddy:alpine
COPY Caddyfile /etc/caddy/Caddyfile
COPY dist /srv
EXPOSE 80 443
```

### Traefik (Dynamic Reverse Proxy)
- Container labels for automatic service discovery
- Built-in Let's Encrypt support
- Dashboard for route visualization
- Docker Compose integration via labels:
```yaml
labels:
  - "traefik.enable=true"
  - "traefik.http.routers.app.rule=Host(`app.example.com`)"
  - "traefik.http.routers.app.tls.certresolver=letsencrypt"
```

</infrastructure_layer>
