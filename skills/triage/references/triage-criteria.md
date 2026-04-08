# Triage Criteria

Detailed T-shirt size boundary definitions for the scale-analyzer agent and triage skill.

## Size Definitions

### XS — Trivial Change

**Scope:** 1 file, < 20 lines changed
**Risk:** Near-zero
**Pipeline:** Minimal — implement → verify → commit

**Examples:**
- Fix a typo in documentation or UI text
- Update a configuration value (timeout, feature flag, version)
- Change a CSS color or spacing value
- Fix an import path
- Update a dependency version (patch)
- Add or remove a comment

**NOT XS if:**
- The "config tweak" changes behavior (e.g., enabling a feature flag that activates untested code)
- The typo fix is in a security-critical string (e.g., auth token format)

---

### S — Simple Change

**Scope:** 1-2 files, < 100 lines changed
**Risk:** Low
**Pipeline:** Minimal — implement → review → verify → commit

**Examples:**
- Fix a bug in a single function with clear root cause
- Add a simple feature to an existing component (new button, new field)
- Update styling across a component
- Add a new environment variable and its usage
- Write a missing unit test for existing code
- Add input validation to an existing endpoint

**NOT S if:**
- The bug fix requires understanding multiple interacting systems
- The "simple feature" needs a new database column or API endpoint
- The styling change requires responsive breakpoint work across many components

---

### M — Standard Change

**Scope:** 3-8 files, 100-500 lines changed
**Risk:** Moderate
**Pipeline:** Standard — brainstorm → spec → implement → review → test

**Examples:**
- New API endpoint with request validation, handler, and tests
- New UI component with state management and styling
- Add authentication to an existing route group
- Implement a new notification type (template, trigger, delivery)
- Refactor a module to improve testability

**NOT M if:**
- The new endpoint introduces a new domain model
- The component requires a new state management pattern
- The authentication change affects the entire app's middleware stack

---

### L — Large Change

**Scope:** 9-20 files, 500-2000 lines changed
**Risk:** High
**Pipeline:** Full — brainstorm → spec → ADR → implement → review → test

**Examples:**
- Cross-cutting feature (e.g., adding i18n, adding audit logging)
- New domain with models, services, API, and UI
- Significant refactor (e.g., migrating from REST to GraphQL for a subsystem)
- Multi-step workflow implementation (e.g., onboarding flow)

**NOT L if:**
- The change introduces new infrastructure patterns (that's XL)
- The refactor affects the entire codebase (that's XL)

---

### XL — Architectural Change

**Scope:** 20+ files or introduces new architectural patterns
**Risk:** Very high
**Pipeline:** Full + architecture review + design doc + ADR + acceptance test generation

**Examples:**
- New system or platform (e.g., adding a microservice)
- Platform migration (e.g., moving from Express to Hono, CRA to Next.js)
- Fundamental architecture change (e.g., adding event sourcing, CQRS)
- New infrastructure patterns (e.g., adding containerization, adding CI/CD from scratch)
- Major dependency upgrade with breaking changes across the codebase

---

## Borderline Decision Guide

When a feature sits between two sizes:

| Borderline | Default to | Reason |
|------------|------------|--------|
| XS/S | S | Better to add a quick review than to skip it |
| S/M | M | Standard pipeline catches integration issues that quick-path misses |
| M/L | L | ADR review prevents architectural debt |
| L/XL | XL | Architecture review prevents costly rewrites |

**General rule:** When in doubt, size UP. The cost of running a slightly deeper pipeline is low. The cost of under-scoping and missing issues is high.

## Complexity Multipliers

These factors push a classification UP one size regardless of file/line count:

1. **New pattern** — Introducing a coding or architectural pattern not present in the codebase
2. **Data model change** — Schema migrations, new entities, relationship changes
3. **Public API change** — Breaking changes to external-facing interfaces
4. **Cross-domain** — Changes span 3+ architectural layers (UI, API, data, infra)
5. **Third-party integration** — New external service or API dependency
6. **Security-sensitive** — Auth, encryption, PII handling, payment processing
7. **Concurrency** — Changes to async, parallel, or distributed processing patterns
