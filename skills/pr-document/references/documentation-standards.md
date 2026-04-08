# Documentation Standards

Templates and frameworks for producing consistent, high-quality documentation.

## Diataxis Framework

Diataxis organizes documentation into four modes based on the reader's need. Each mode has a distinct purpose and structure — do not mix them within a single document.

| Mode | Orientation | Reader need | Key trait |
|------|-------------|-------------|-----------|
| **Tutorial** | Learning | "Teach me" | Step-by-step, hands-on, guaranteed success path |
| **How-to** | Task | "Help me do X" | Goal-oriented, assumes basic competence, practical |
| **Explanation** | Understanding | "Help me understand" | Conceptual, discusses why and trade-offs, no steps |
| **Reference** | Information | "Give me the facts" | Austere, accurate, structured for lookup, not reading |

### Choosing the Right Mode

- New user onboarding a feature for the first time? **Tutorial**
- Developer needs to accomplish a specific task? **How-to**
- Someone asking "why does it work this way?" **Explanation**
- Looking up API parameters, config keys, or schema fields? **Reference**

When a subject spans multiple modes, create separate documents and cross-link them.

### Diataxis Classification for Common Doc Types

| Doc Type | Primary Mode | Secondary Mode | Rationale |
|----------|-------------|----------------|-----------|
| SOP | How-to | Reference | Task-oriented with reference lookup tables |
| Runbook | How-to | Reference | Task-oriented under pressure; quick-reference tables |
| Knowledge Base | Explanation | Reference | Understanding-oriented with factual details |
| Tutorial | Tutorial | — | Pure learning orientation |
| How-to Guide | How-to | — | Pure task orientation |
| API Reference | Reference | — | Pure information orientation |
| Architecture Doc | Explanation | Reference | Understanding of design with factual architecture details |

---

## Developer Journey Mapping

Documentation should support developers at every stage of their journey with the project.

### Onboarding — "First 5 Minutes"

The developer's first experience with the project. Docs at this stage must:

- Get the developer from zero to "it works" in under 5 minutes
- Require minimal prerequisites (ideally just git clone + one command)
- Show immediate visible results (a running app, passing tests, a working API call)
- Avoid jargon or assume project-specific knowledge

**Template: Quick Start**

```markdown
# Getting Started with [Project]

## Prerequisites

- [Tool 1] version X+
- [Tool 2] version Y+

## Setup (< 5 minutes)

1. Clone the repository:
   ```bash
   git clone <repo-url>
   cd <project>
   ```

2. Install dependencies:
   ```bash
   <install command>
   ```

3. Run the project:
   ```bash
   <run command>
   ```

4. Verify it works:
   - Open [URL] in your browser
   - You should see [expected result]

## What's Next

- [Tutorial: Build your first X](link)
- [How-to: Configure Y](link)
- [Explanation: How Z works](link)
```

### Productive — Daily Workflows

Once onboarded, developers need docs for common tasks:

- How-to guides for frequent operations
- Reference docs for APIs, configs, and schemas
- Troubleshooting guides for common errors
- Code examples for typical use cases

### Advanced — Deep Dives

Experienced developers need:

- Architecture explanations and design decision records
- Extension and plugin development guides
- Performance tuning and optimization guides
- Contribution guidelines and internal processes

---

## API Documentation Standards

### REST APIs — OpenAPI/Swagger

For REST APIs, use OpenAPI 3.0+ specification:

```yaml
openapi: 3.0.3
info:
  title: [API Name]
  version: [version]
  description: [1-2 sentence description]

paths:
  /resource:
    get:
      summary: [Short action description]
      description: [Detailed description]
      parameters:
        - name: [param]
          in: query
          required: [true/false]
          schema:
            type: [type]
          description: [What this parameter does]
      responses:
        '200':
          description: [Success description]
          content:
            application/json:
              schema:
                $ref: '#/components/schemas/Resource'
        '400':
          description: [Error description]
        '404':
          description: [Not found description]
```

**API doc checklist:**
- Every endpoint has a summary and description
- All parameters documented with type, required flag, and description
- All response codes documented with schema references
- Error response format is consistent and documented
- Authentication requirements stated per-endpoint or globally
- Rate limiting documented
- Pagination format documented for list endpoints

### Event-Driven APIs — AsyncAPI

For event-driven or message-based APIs, use AsyncAPI 2.0+:

```yaml
asyncapi: 2.6.0
info:
  title: [Service Events]
  version: [version]
channels:
  user/signup:
    publish:
      message:
        payload:
          type: object
          properties:
            userId:
              type: string
            email:
              type: string
```

### gRPC — Proto Documentation

For gRPC services, document proto files with comments:

```protobuf
// ServiceName provides [description of what the service does].
service ServiceName {
  // MethodName performs [action description].
  // Returns [what it returns].
  // Errors: INVALID_ARGUMENT if [condition], NOT_FOUND if [condition].
  rpc MethodName(MethodRequest) returns (MethodResponse);
}
```

---

## Documentation-as-Code

### Principles

- **Docs live with source** — documentation files reside in the same repository as the code they describe
- **Version controlled** — docs are tracked in git, reviewed in PRs, and tagged with releases
- **Automated generation** — API docs, config references, and schema docs are generated from source when possible
- **CI validation** — broken links, outdated references, and formatting issues are caught in CI

### File Organization

```
project/
├── docs/
│   ├── getting-started.md        # Tutorial: onboarding
│   ├── tutorials/                # Tutorial: learning-oriented
│   ├── how-to/                   # How-to: task-oriented
│   ├── explanation/              # Explanation: understanding-oriented
│   ├── reference/                # Reference: information-oriented
│   ├── api/                      # Auto-generated API docs
│   ├── runbooks/                 # Operational runbooks
│   └── sops/                     # Standard operating procedures
├── README.md                     # Project overview + quick start
└── CONTRIBUTING.md               # Contribution guidelines
```

### Auto-Generation Patterns

| Source | Tool | Output |
|--------|------|--------|
| OpenAPI spec | Swagger UI, Redoc | Interactive API docs |
| JSDoc/TSDoc comments | TypeDoc, JSDoc | API reference |
| Python docstrings | Sphinx, pdoc | API reference |
| Proto files | protoc-gen-doc | gRPC reference |
| Database schema | SchemaSpy, dbdocs | Schema documentation |
| CLI help text | Custom scripts | CLI reference |

---

## Documentation Quality Metrics

Track these metrics to maintain documentation health:

| Metric | Definition | Target | How to Measure |
|--------|------------|--------|----------------|
| **Freshness** | Time since last update relative to code changes | Updated within 30 days of related code change | Compare doc last-modified date to related code commits |
| **Coverage** | Percentage of public APIs/features with documentation | >90% of public APIs documented | Count documented vs. undocumented endpoints/features |
| **Accuracy** | Whether docs match current code behavior | Zero known inaccuracies | Periodic review against codebase; user-reported issues |
| **Findability** | Can users locate the doc they need? | <3 clicks from entry point | Navigation testing; search analytics |
| **Completeness** | Does the doc contain all required sections? | All template sections filled | Automated template compliance check |
| **Readability** | Is the doc understandable by target audience? | Grade level appropriate for audience | Readability scoring; user feedback |

### Freshness Tracking

Add metadata to documents for automated freshness monitoring:

```markdown
---
last_reviewed: 2025-01-15
review_cadence: quarterly
related_code:
  - src/auth/
  - src/api/users.ts
owner: platform-team
---
```

---

## SOP Template

<doc_type>

### SOP (Standard Operating Procedure)

**Diataxis mode:** How-to (task-oriented)
**Purpose:** Define repeatable processes with clear ownership and steps.
**Audience:** Operators, team members executing the process.

</doc_type>

```markdown
# SOP: [Process Name]

**Owner:** [Team / Role]
**Last reviewed:** [Date]
**Review cadence:** [Quarterly / Annually / On change]

## Purpose

[1-2 sentences: what this process achieves and why it exists.]

## Scope

- **Applies to:** [Systems, teams, situations]
- **Excludes:** [What this SOP does NOT cover]

## Prerequisites

- [ ] [Prerequisite 1 — access, tools, permissions]
- [ ] [Prerequisite 2]

## Procedure

### Step 1: [Action name]

[Concrete instruction with actual commands, paths, or UI steps.]

**Expected result:** [What the operator should see after this step.]

### Step 2: [Action name]

[Next instruction.]

**Expected result:** [Observable outcome.]

### Step N: Verification

[How to confirm the process completed successfully.]

## Rollback

[Steps to reverse if something goes wrong. If no rollback is possible, state that explicitly.]

## Troubleshooting

| Symptom | Likely cause | Resolution |
|---------|-------------|------------|
| [What the operator sees] | [Root cause] | [Fix or escalation path] |

## References

- [Related SOP or doc]
- [External resource]
```

### SOP Writing Guidelines

- Each step is one action — if a step has "and" in it, split it
- Use imperative mood: "Run the migration" not "The migration should be run"
- Include expected results so the operator can verify each step
- Rollback section is mandatory even if it says "Not applicable — contact [team]"

---

## Runbook Template

<doc_type>

### Runbook

**Diataxis mode:** How-to (task-oriented)
**Purpose:** Operational procedures for responding to specific events — incidents, deployments, maintenance windows.
**Audience:** On-call engineers, SREs, operations team.

</doc_type>

```markdown
# Runbook: [Event / Scenario Name]

**Severity:** [P1-P4 or Critical/High/Medium/Low]
**On-call team:** [Team name]
**Last tested:** [Date]

## When to Use

[Specific trigger conditions — alerts, symptoms, or scheduled events that invoke this runbook.]

## Quick Reference

| Item | Value |
|------|-------|
| Service | [Service name] |
| Dashboard | [URL] |
| Logs | [Log location or query] |
| Escalation | [Contact / channel] |

## Diagnosis

### 1. Confirm the issue

```bash
[Command to verify the problem exists]
```

Expected output if the issue is present: [description]

### 2. Assess impact

- [ ] Number of affected users/requests
- [ ] Downstream services impacted
- [ ] Data integrity at risk?

## Mitigation

### Immediate (stop the bleeding)

[Steps to reduce impact before root cause is resolved.]

### Resolution

[Steps to fix the root cause.]

## Post-Incident

- [ ] Update monitoring if alert was noisy or missing
- [ ] File follow-up ticket for permanent fix if mitigation was temporary
- [ ] Schedule retrospective if severity >= [threshold]

## History

| Date | Operator | Notes |
|------|----------|-------|
| [Date] | [Name] | [What happened, what was learned] |
```

### Runbook Writing Guidelines

- Diagnosis comes before mitigation — do not fix before understanding
- Include actual commands, not descriptions of commands
- Quick Reference section enables fast orientation under pressure
- Test runbooks periodically; a runbook that has never been executed is a guess

---

## Knowledge Base Template

<doc_type>

### Knowledge Base Article

**Diataxis mode:** Explanation (understanding-oriented)
**Purpose:** Explain systems, architectures, and design decisions for long-term organizational understanding.
**Audience:** Developers, architects, new team members seeking context.

</doc_type>

```markdown
# [System / Feature / Concept Name]

## Overview

[2-3 sentences: what this is and why it matters. A reader should know after this paragraph whether this article is relevant to their question.]

## Architecture

[How the system is structured. Include diagrams (Mermaid or ASCII) for non-trivial architectures.]

## Key Concepts

### [Concept 1]

[Explanation with concrete examples from the codebase.]

### [Concept 2]

[Explanation.]

## Design Decisions

| Decision | Rationale | Alternatives considered |
|----------|-----------|----------------------|
| [Choice made] | [Why] | [What else was evaluated] |

## Integration Points

- **[System A]** — [How and why this integrates with A]
- **[System B]** — [Relationship with B]

## Known Limitations

- [Limitation 1 — with context on why it exists and any planned resolution]

## Further Reading

- [Internal doc links]
- [External references]
```

### Knowledge Base Writing Guidelines

- Overview paragraph is the most important — optimize it for scannability
- Design Decisions table preserves institutional knowledge that would otherwise be lost
- Known Limitations section prevents repeated rediscovery of the same constraints
- Update when the system changes; stale knowledge base articles are worse than none

---

## Tutorial Template

<doc_type>

### Tutorial

**Diataxis mode:** Tutorial (learning-oriented)
**Purpose:** Guide newcomers through a learning experience with guaranteed success.
**Audience:** New users, developers unfamiliar with the system.

</doc_type>

```markdown
# Tutorial: [What You'll Build/Learn]

## What You'll Learn

By the end of this tutorial, you will:
- [Outcome 1]
- [Outcome 2]
- [Outcome 3]

## Prerequisites

- [Prerequisite 1]
- [Prerequisite 2]

## Step 1: [First Action]

[Instruction with exact commands and expected output.]

```bash
[command]
```

You should see:
```
[expected output]
```

## Step 2: [Next Action]

[Continue with concrete steps...]

## Step N: Verify Your Work

[Final verification that everything worked.]

## What's Next

- [Link to next tutorial]
- [Link to related how-to guide]
- [Link to explanation of concepts used]
```

### Tutorial Writing Guidelines

- Every step must produce a visible, verifiable result
- Never explain concepts in a tutorial — link to explanations instead
- The reader should succeed on the first attempt if they follow exactly
- Use real values and real examples, not abstract placeholders
- Keep tutorials short (15-30 minutes maximum)

---

## API Reference Template

<doc_type>

### API Reference

**Diataxis mode:** Reference (information-oriented)
**Purpose:** Provide complete, accurate technical description of APIs, configs, and schemas.
**Audience:** Developers integrating with or using the API.

</doc_type>

```markdown
# API Reference: [Service/Module Name]

## Base URL

`[base URL]`

## Authentication

[Auth method: API key, OAuth2, JWT, etc.]

## Endpoints

### `[METHOD] /path`

[One-line description.]

**Parameters:**

| Name | Type | Required | Description |
|------|------|----------|-------------|
| [param] | [type] | [yes/no] | [description] |

**Request body:**

```json
{
  "field": "value"
}
```

**Response:**

| Status | Description |
|--------|-------------|
| 200 | [Success description] |
| 400 | [Error description] |
| 404 | [Not found description] |

**Example:**

```bash
curl -X [METHOD] [base-url]/path \
  -H "Authorization: Bearer $TOKEN" \
  -d '{"field": "value"}'
```

## Error Format

[Consistent error response format used across all endpoints.]

```json
{
  "error": {
    "code": "[ERROR_CODE]",
    "message": "[Human-readable message]"
  }
}
```
```

### API Reference Writing Guidelines

- Every field, parameter, and response code must be documented
- Use consistent naming and formatting across all endpoints
- Include working curl examples for every endpoint
- Document error responses with the same rigor as success responses
- Note rate limits, pagination, and versioning at the top level

---

## Content Templates Summary

| Doc Type | Key Sections | Length Guide | Update Trigger |
|----------|-------------|-------------|----------------|
| SOP | Purpose, Scope, Prerequisites, Procedure, Rollback, Troubleshooting | 1-3 pages | Process changes |
| Runbook | When to Use, Quick Reference, Diagnosis, Mitigation, Post-Incident | 1-2 pages | Incident learnings |
| Knowledge Base | Overview, Architecture, Key Concepts, Design Decisions, Limitations | 2-5 pages | System changes |
| Tutorial | What You'll Learn, Prerequisites, Steps, Verify, What's Next | 1-3 pages | Feature changes |
| How-to Guide | Goal, Prerequisites, Steps, Verification | 0.5-2 pages | Workflow changes |
| API Reference | Base URL, Auth, Endpoints, Error Format | Variable | API changes |

---

## Cross-Cutting Standards

These apply regardless of documentation type:

1. **Title format** — use the template prefix (`SOP:`, `Runbook:`, or plain title for KB) for consistent identification
2. **Date stamps** — include "Last reviewed" with review cadence so readers can assess freshness
3. **Concrete over abstract** — real commands, actual paths, working examples; never "run the appropriate command"
4. **One document, one purpose** — if a document serves two Diataxis modes, split it
5. **Link, don't duplicate** — reference other docs instead of copying their content
6. **Mark staleness risk** — sections that change frequently should note their volatility
7. **Progressive complexity** — start with the simplest case, add complexity incrementally
8. **Testable examples** — all code examples should be copy-paste runnable
