---
name: cms-config
description: >
  Use when the user needs CMS content modeling, editorial workflow configuration,
  content migration planning, or structured content governance setup. Also use when
  the user says "set up the CMS", "design content types", or "plan the content
  migration". Triggers on /acit:cms-config <cms-or-project>.
argument-hint: "<cms-or-project>"
license: MIT
compatibility: Claude Code, Codex CLI, Antigravity CLI. Optional tools are used when installed.
metadata:
  acit-domain: cms
  acit-tier: balanced
  acit-side-effects: none
effort: medium
---

# cms-config — CMS Configuration & Content Modeling

## Overview

Designs CMS content models, editorial workflows, and migration strategies. Starts from content strategy outputs to define structured content types, fields, relationships, and governance rules. Generates CMS configuration files and schema definitions. Every schema change requires AC approval. Migration plans always include rollback strategies.

## When NOT to Use

- **Content governance / tone** --> use `/acit:con-strategy` (strategy, not CMS configuration)
- **Writing content** --> use `/acit:mk-content` or `/acit:con-copy` (content creation, not CMS setup)
- **Architecture decisions** --> use `/acit:de-architecture` (system design, not CMS-specific)
- **Implementation / coding** --> use `/acit:de-implement` (this skill designs, it doesn't code)

## Workflow

| Phase | Name | Mode | Description |
|-------|------|------|-------------|
| 1 | **Load Context** | Autonomous | Read content model from `con-strategy`, existing CMS config |
| 2 | **Content Model Design** | Interactive | Agent: `cms-architect` designs content types, fields, relationships |
| 3 | **Editorial Workflow** | Autonomous | Define CMS workflow states, roles, permissions |
| 4 | **Migration Planning** | Interactive | Data mapping, migration scripts, rollback strategy |
| 5 | **Configuration** | Autonomous | Generate CMS config files, schema definitions |
| 6 | **Review** | Interactive | AC reviews content model and workflow |

## Phase Details

### Phase 1 — Load Context

1. Read content model from `con-strategy` outcomes if available
2. Read existing CMS configuration files (schemas, content types, field definitions)
3. Read `de-architecture` ADRs for tech stack decisions (which CMS platform, headless vs. traditional)
4. Identify current content types, taxonomies, and relationships already in place
5. Note any migration constraints (existing content volume, live traffic, editorial deadlines)

### Phase 2 — Content Model Design

**Agent:** [cms-architect](../../agents/cms-architect.md)

Prepare context document per [../shared-references/context-protocol.md](../shared-references/context-protocol.md) including:
- Content strategy outputs (content types, audience segments, content pillars)
- Existing CMS schema (if any)
- Tech stack constraints (CMS platform, API requirements)
- Content relationships and reuse patterns

The agent designs:

1. **Content types** — define each type with name, description, and purpose
2. **Fields per type** — field name, field type (text, rich text, media, reference, enum, etc.), validation rules, required/optional
3. **Relationships** — references between content types (one-to-one, one-to-many, many-to-many)
4. **Taxonomies** — categories, tags, and classification schemes
5. **Component/block types** — reusable content blocks for flexible page composition
6. **Localization** — locale strategy, translatable fields, fallback rules

Present the content model to AC for approval before proceeding.

### Phase 3 — Editorial Workflow

Define the editorial workflow based on the approved content model:

1. **Workflow states** — Draft, In Review, Approved, Published, Archived (customize per project)
2. **Transitions** — which state transitions are allowed and by whom
3. **Roles and permissions** — Author, Editor, Reviewer, Publisher, Admin — mapped to CMS capabilities
4. **Approval gates** — which content types require editorial review before publishing
5. **Scheduling** — publish/unpublish scheduling rules
6. **Versioning** — content revision history, rollback capabilities

### Phase 4 — Migration Planning

If existing content needs migration, plan the process:

1. **Source audit** — inventory existing content (types, volume, quality, metadata)
2. **Data mapping** — map source fields to target content model fields
3. **Transformation rules** — data cleaning, format conversion, enrichment steps
4. **Migration scripts** — define the approach (API-based, bulk import, database-level)
5. **Rollback strategy** — backup procedures, rollback triggers, point-of-no-return criteria
6. **Validation** — post-migration content integrity checks, broken link detection, media verification
7. **Cutover plan** — timeline, freeze periods, go/no-go criteria

Present the migration plan to AC for approval. No migration proceeds without a documented rollback strategy.

### Phase 5 — Configuration

Generate CMS configuration artifacts:

1. **Schema definitions** — content type schemas in the CMS platform's native format (JSON Schema, GraphQL SDL, platform-specific config)
2. **Field configurations** — validation rules, default values, help text for editors
3. **Workflow configuration** — state machine definitions, role-permission mappings
4. **API configuration** — content delivery API endpoints, preview URLs, webhook definitions
5. **Seed data** — sample content for each type to validate the model

### Phase 6 — Review

Present to AC:

- Content model diagram (types, fields, relationships)
- Editorial workflow state diagram
- Migration plan summary (if applicable)
- Generated configuration files for review
- Recommended next: hand off implementation to `de-implement`

## Workflow Protocol

- Announce each completed phase before starting the next one
- Phase 2 (content model) must be AC-approved before proceeding to workflow design
- Phase 4 (migration) is optional — skip if no existing content needs migration
- End with review and recommended next command(s)
- Reference [../shared-references/workflow-protocol.md](../shared-references/workflow-protocol.md)

## Constraints

1. **Design-before-build** — no CMS configuration without an approved content model
2. **Migration requires rollback** — every migration plan must include a documented rollback strategy
3. **AC-gated schema changes** — content type definitions and field changes require AC approval
4. **Platform-agnostic design** — content model is designed first, then mapped to the specific CMS platform
5. **Read-mostly** — generates configuration specs and schema files; does not deploy to production CMS

## Rationalization Resistance

### Core rules

1. **Design and approve the content model before configuring the CMS**, because configuration built without a model has to be reworked once the model exists.
2. **Document a rollback strategy before migrating content**, because data lost in a migration is often unrecoverable.

### Rationalization Table

| Excuse the Model Generates | Reality |
|---|---|
| "We can design the content model as we configure" | Content model must be approved before configuration. Design-first prevents rework. |
| "The migration is simple, we don't need a rollback plan" | All migrations need rollback. Even "simple" migrations can corrupt data silently. |
| "Let's just copy the existing content types" | Existing types may not match the content strategy. Audit and redesign before replicating. |

### Red Flags

- "If you find yourself writing implementation code instead of configuration specs, stop." --> This skill designs; `de-implement` codes.
- "If you find yourself starting migration without a rollback plan, stop." --> Document rollback before any data moves.

## Integration

| Direction | Skills |
|-----------|--------|
| **Called By** | `run`, `pipeline` |
| **Calls** | `de-implement` (for migration scripts implementation) |
| **Consumes** | `con-strategy` content model, `de-architecture` tech stack decisions |
| **Produces** | CMS configuration, content type definitions, migration plan, editorial workflow config |

## Session Artifacts

| Artifact | Location | Created By | Consumed By |
|----------|----------|------------|-------------|
| CMS config spec | `.acit/outcomes/<slug>/cms-config.md` | Phase 5 | `de-implement`, AC |
| Content type definitions | `.acit/outcomes/<slug>/content-types.md` | Phase 2 | Phase 5, `de-implement` |
| Migration plan | `.acit/outcomes/<slug>/migration-plan.md` | Phase 4 | `de-implement`, `ops-deploy` |
| Editorial workflow config | Embedded in CMS config spec | Phase 3 | `de-implement`, AC |

## References

- **[CMS Architect Agent](../../agents/cms-architect.md)** — Content modeling, schema design, CMS platform expertise
- **[Workflow Protocol](../shared-references/workflow-protocol.md)** — Phase transition contracts and completion format
- **[Context Protocol](../shared-references/context-protocol.md)** — Agent context document structure
- **[Escalation Protocol](../shared-references/escalation-protocol.md)** — When to escalate to AC
