# Codebase Mapping Workflow

## Table of Contents

1. [Step 1: Determine Scope](#step-1-determine-scope)
2. [Step 2: Map Structure](#step-2-map-structure)
3. [Step 3: Identify Patterns](#step-3-identify-patterns)
4. [Step 4: Catalog Key Symbols](#step-4-catalog-key-symbols)
5. [Step 5: Find Integration Points](#step-5-find-integration-points)
6. [Step 6: Note Concerns](#step-6-note-concerns)
7. [Step 7: Save Output](#step-7-save-output)

---

## Step 1: Determine Scope

When the user runs `/acit:de-map-codebase [path]`:

1. If `[path]` is provided:
   - Verify the path exists
   - Use it as the analysis root
   - Name the output after the directory (e.g., `packages-engine.md` for `packages/engine`)
2. If no path:
   - Use the project root
   - Name the output after the project (e.g., `full-project.md`)
3. Check for existing maps in `.acit/codebase-maps/`:
   - If a recent map exists (< 7 days old), ask: "A codebase map from <date> exists. Refresh it or view the existing one?"
   - If stale or missing, proceed with analysis

---

## Step 2: Map Structure

Use directory listing and file discovery tools to understand the layout:

1. **Directory tree** — `list_dir` with recursive scan (skip `node_modules`, `dist`, `.git`, etc.)
2. **Package structure** — identify monorepo packages, workspaces, or module boundaries
3. **Entry points** — find `index.ts`, `main.ts`, `app.ts`, `server.ts`, route registrations
4. **Config files** — `tsconfig.json`, `package.json`, build configs, environment files
5. **Test structure** — where tests live, naming conventions, test runner config

Produce an annotated directory tree:

```
src/
├── index.ts              <- app entry point
├── container.ts           <- DI container setup
├── config.ts              <- environment config (Zod validated)
├── routes/                <- API routes (Hono)
│   ├── index.ts           <- route registration
│   ├── runs.ts            <- /api/runs endpoints
│   └── workflows.ts       <- /api/workflows endpoints
├── services/              <- business logic
│   ├── workflow-engine.ts <- core orchestration
│   └── ...
├── storage/               <- data persistence
│   ├── adapter.ts         <- StorageAdapter interface
│   └── ...
└── __tests__/             <- test files mirror src structure
```

---

## Step 3: Identify Patterns

Analyze code to extract conventions. For each area, find **3+ examples** to confirm it's a pattern (not a one-off):

### What to look for

| Area | How to detect |
|------|--------------|
| **Naming** | `get_symbols_overview` on key files, compare naming across files |
| **Error handling** | `search_for_pattern` for `throw`, `catch`, error class definitions |
| **DI / wiring** | `search_for_pattern` for constructor patterns, `register`, `inject` |
| **API responses** | `search_for_pattern` for `res.json`, `return {`, response type definitions |
| **State management** | `find_symbol` for stores, state classes, context providers |
| **Config access** | `search_for_pattern` for `process.env`, config imports, validation |
| **Logging** | `search_for_pattern` for `logger`, `console.log`, `log.` patterns |
| **Testing** | `search_for_pattern` for `describe`, `it(`, `test(`, mock patterns |

### Output format

```
## Patterns & Conventions

| Area | Convention | Example | Files |
|------|-----------|---------|-------|
| Naming | camelCase functions, PascalCase classes | `getUserById()`, `UserService` | throughout |
| Errors | Custom errors extend `AppError` with status code | `class NotFoundError extends AppError` | src/errors/ |
| DI | Constructor injection | `constructor(private storage: StorageAdapter)` | src/services/ |
| API | All routes return `{ data, error }` | `return c.json({ data: runs, error: null })` | src/routes/ |
| Config | Zod-validated env vars | `const config = ConfigSchema.parse(process.env)` | src/config.ts |
| Tests | Co-located in `__tests__/`, vitest | `describe('WorkflowEngine', () => {` | **/*.test.ts |
```

---

## Step 4: Catalog Key Symbols

Use Serena's symbolic tools to find the most important code entities:

1. **`get_symbols_overview`** on key directories to find top-level exports
2. **`find_symbol`** with `depth=1` for important classes/interfaces to see their methods
3. **`find_referencing_symbols`** for heavily-referenced symbols to understand their centrality

### Priority order

1. **Interfaces/contracts** — what other code must conform to
2. **Factory/registry patterns** — where new implementations register
3. **Configuration types** — what the system accepts
4. **Core service classes** — business logic orchestrators
5. **Shared types** — types used across modules

### Output format

```
## Key Symbols

| Symbol | Location | Role | Referenced by |
|--------|----------|------|---------------|
| `StorageAdapter` | storage/adapter.ts:5 | Interface for all storage backends | 12 files |
| `StepExecutor` | engine/registry.ts:8 | Interface for step executors | 5 files |
| `WorkflowConfig` | shared/types.ts:42 | Zod schema for workflow YAML | 8 files |
| `ServiceContainer` | container.ts:15 | DI container | 20 files |
```

---

## Step 5: Find Integration Points

Identify where and how new code should integrate:

1. **Registration points** — `search_for_pattern` for `register`, `use(`, `addRoute`, `bind`
2. **Factory/builder patterns** — `search_for_pattern` for `create`, `build`, `make`
3. **Plugin/middleware chains** — `search_for_pattern` for `middleware`, `plugin`, `hook`
4. **Event systems** — `search_for_pattern` for `on(`, `emit(`, `addEventListener`
5. **Extension via inheritance** — `find_symbol` for abstract classes, `search_for_pattern` for `extends`

### Output format

```
## Integration Points

### Adding a new service
1. Create class in `src/services/`
2. Implement interface if applicable
3. Register in `src/container.ts`: `container.register('myService', MyService)`
4. Inject via constructor in dependent services

### Adding a new API route
1. Create route file in `src/routes/`
2. Export Hono route group
3. Register in `src/routes/index.ts`: `app.route('/api/myroute', myRoutes)`

### Adding a new storage backend
1. Implement `StorageAdapter` interface
2. Export from `src/storage/`
3. Add to adapter factory in `src/storage/index.ts`
```

---

## Step 6: Note Concerns

Flag issues that could affect future development:

1. **Tech debt** — `search_for_pattern` for `TODO`, `FIXME`, `HACK`, `@deprecated`
2. **Missing types** — `search_for_pattern` for `any`, `as any`, type assertions
3. **Test gaps** — compare source files with test files, find untested modules
4. **Circular deps** — check import graphs for cycles
5. **Security** — `search_for_pattern` for `eval`, `innerHTML`, raw SQL, hardcoded secrets
6. **Deprecated APIs** — `search_for_pattern` for `@deprecated`, known deprecated patterns

### Output format

```
## Concerns

| Severity | Area | Issue | Location |
|----------|------|-------|----------|
| High | Security | Raw SQL query without parameterization | src/db/legacy.ts:45 |
| Medium | Tech debt | 15 TODO comments in services/ | src/services/*.ts |
| Medium | Types | 8 uses of `any` in adapter code | src/adapters/*.ts |
| Low | Testing | No tests for src/utils/ (4 files) | src/utils/ |
```

---

## Step 7: Save Output

### Save the codebase map

Create directory if needed and save:

```
.acit/codebase-maps/<scope-name>.md
```

Include metadata header:

```markdown
# Codebase Map — <scope>

Generated: <ISO 8601>
Scope: <path or "full project">
Files analyzed: <count>
Key symbols: <count>
Integration points: <count>
Concerns: <count>
```

### Present summary to user

Show a concise summary:

```
Codebase map saved to .acit/codebase-maps/<name>.md

Key findings:
- <N> packages with <dependency direction> structure
- Primary patterns: <top 3 patterns>
- <N> integration points identified
- <N> concerns flagged (<high count> high severity)

Recommended next:
- /acit:de-brainstorm — gather requirements for a new feature using this map as context
- /acit:de-implement — implement a feature with this codebase map as context
```

---

## Multi-Agent Strategy

For large codebases (> 50 files in scope), spawn parallel research agents:

| Agent | Scope | Tools to use |
|-------|-------|-------------|
| Structure agent | Directory layout, packages, configs | `list_dir`, `find_file` |
| Pattern agent | Code conventions, naming, error handling | `search_for_pattern`, `get_symbols_overview` |
| Symbol agent | Key interfaces, types, services | `find_symbol`, `find_referencing_symbols` |
| Integration agent | Extension points, registries, factories | `search_for_pattern`, `find_symbol` |

Merge results into the final map. Each agent is read-only and receives only its scope.

---

## Best Practices

- **Use symbolic tools first** — `get_symbols_overview` and `find_symbol` before reading full files
- **Confirm patterns with 3+ examples** — one occurrence is not a pattern
- **Focus on interfaces over implementations** — what code must conform to matters most
- **Skip generated code** — ignore `dist/`, `node_modules/`, generated types
- **Be concise** — the map should be useful context, not a full code dump
- **Include examples** — short code snippets make patterns concrete
- **Flag, don't fix** — concerns section identifies issues but doesn't propose solutions
