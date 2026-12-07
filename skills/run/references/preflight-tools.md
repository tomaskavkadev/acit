# Preflight: Environment Tool Checks

**Runs automatically when `/acit:run` is invoked.** Before any stage begins, verify that required tools are installed on the machine. Missing tools cause silent failures deep in the pipeline — catching them upfront saves hours.

## How to Check

Run `which <tool>` or `command -v <tool>` for each tool. For npx-based tools, verify `npx` itself is available. Present results as a table.

## Core Tools (always required)

| Tool | Check command | Purpose | Install if missing |
|------|--------------|---------|-------------------|
| `git` | `git --version` | Version control | `brew install git` or system package manager |
| `node` | `node --version` | JavaScript runtime (v18+) | `brew install node` or `nvm install --lts` |
| `npx` | `npx --version` | Run npm packages without installing | Comes with Node.js |
| `rg` | `rg --version` | ripgrep, the search engine behind code-intel's Grep-first routing; Claude Code bundles it, Codex does not | `brew install ripgrep`, `apt install ripgrep`, `winget install BurntSushi.ripgrep.MSVC` |
| `agent-browser` | `agent-browser --version` | Browser automation for QA, screenshots, experience review | `npm install -g agent-browser` |

## Package Manager (detect from project)

| Tool | Check command | Purpose | Install if missing |
|------|--------------|---------|-------------------|
| `pnpm` | `pnpm --version` | Fast package manager | `npm install -g pnpm` |
| `npm` | `npm --version` | Default package manager | Comes with Node.js |
| `yarn` | `yarn --version` | Alternative package manager | `npm install -g yarn` |
| `pip` | `pip --version` | Python package manager | Comes with Python |
| `cargo` | `cargo --version` | Rust package manager | `curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs \| sh` |

Detect which package manager the project uses (check for `pnpm-lock.yaml`, `yarn.lock`, `package-lock.json`, `Cargo.toml`, `requirements.txt`) and verify that one is installed.

## Stage-Specific Tools (check when entering stage)

### Stage 3: Build & QA

| Tool | Check command | Purpose | Install if missing |
|------|--------------|---------|-------------------|
| `lighthouse` | `npx lighthouse --version` | Performance, accessibility, SEO audits | `npm install -g lighthouse` (or use via npx) |
| `axe` | `npx axe --version` | WCAG accessibility scanning | Use via npx: `npx @axe-core/cli` |
| `pa11y` | `npx pa11y --version` | Accessibility testing | Use via npx: `npx pa11y` |

### Stage 3: DevOps & Deployment

| Tool | Check command | Purpose | Install if missing |
|------|--------------|---------|-------------------|
| `docker` | `docker --version` | Container builds and deploys | [Install Docker Desktop](https://docs.docker.com/get-docker/) |
| `gh` | `gh --version` | GitHub CLI for PRs, issues, releases | `brew install gh` |

### Stage 4: GTM & SEO

No additional CLI tools required — GTM skills produce content artifacts, not code.

## Presentation Format

```
PREFLIGHT: Environment Check

Core Tools:
  git        v2.43.0
  node       v20.11.0
  npx        v10.2.4
  rg         14.1.1
  agent-browser  NOT FOUND

Package Manager:
  Detected: pnpm (pnpm-lock.yaml found)
  pnpm       v8.15.1

Stage-Specific (checked later):
  lighthouse   -- (checked at Stage 3)
  docker       -- (checked at Stage 3 if ops:deploy needed)
  gh           -- (checked at Stage 3 if GitHub integration needed)

Missing tools:
  agent-browser -- Install with: npm install -g agent-browser
    Required for: QA experience review, screenshots, browser testing

Proceed? (Install missing tools first, or continue without them)
```

## Rules

- **Core tools missing = block.** Do not proceed without git, node, npx, and a package manager.
- **rg missing = warn.** Code search still works through slower fallbacks, but they ignore `.gitignore`/`.ignore` and cost more tokens; recommend installing it, especially before running under Codex.
- **agent-browser missing = warn.** The workflow can start, but Stage 3 QA (experience review, screenshots) will fail. Recommend installing before Stage 3.
- **Stage-specific tools missing = warn when entering that stage.** Don't block Stage 0/1/2 for a missing Docker that's only needed in Stage 3.
- **Never silently skip a tool check.** If a tool is missing and the AC proceeds anyway, record it in the decisions log: "Proceeded without agent-browser — experience review will be manual."
