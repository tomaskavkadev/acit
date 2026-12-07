# Documentation Structure

```text
.acit/design-system/<project>/
  context.md              # Phase 1 output
  tokens/                 # Phase 6 output — generated token files
  design-tokens.md        # Phase 3 output — token definitions
  component-specs.md      # Phase 5 output — component specifications
  consistency-audit.md    # Phase 7 output — audit report
  design-system-doc.md    # Phase 8 output — final documentation
  CHANGELOG.md            # Version history
```

This is separate from the session directory — design systems are reusable across features.

## Design System Doc Sections

Phase 8 presents the design system documentation in these sections:

1. **Overview** — purpose, scope, usage guidelines
2. **Token reference** — all tokens by category with values and usage
3. **Component reference** — each component with variants, sizes, states, and code snippets
4. **Integration guide** — how to import and use the generated token files
5. **Dark mode guide** — switching mechanism and token behavior (if applicable)
6. **Responsive guide** — breakpoint usage and component behavior across screen sizes
7. **Governance** — contribution guidelines, deprecation process, versioning policy

## Session Artifacts

| Artifact | Location | Created By | Consumed By |
|----------|----------|------------|-------------|
| `context.md` | `.acit/design-system/<project>/` | Phase 1 | Phase 2 (criteria), Phase 3 (token decisions) |
| `design-tokens.md` | `.acit/design-system/<project>/` | Phase 3 | Phase 5 (component mapping), Phase 6 (generation source), Phase 7 (audit) |
| `component-specs.md` | `.acit/design-system/<project>/` | Phase 5 | Phase 6 (token generation context), Phase 7 (audit), `de-implement` |
| `tokens/` | `.acit/design-system/<project>/tokens/` | Phase 6 | Phase 7 (audit), `de-implement` (import into project) |
| `consistency-audit.md` | `.acit/design-system/<project>/` | Phase 7 (agent) | Phase 8 (review), AC decision |
| `design-system-doc.md` | `.acit/design-system/<project>/` | Phase 8 | `de-implement` (integration guide), onboarding |
| `CHANGELOG.md` | `.acit/design-system/<project>/` | Phase 8+ | Version tracking, governance |
| `DESIGN.md` | Project root or `.acit/outcomes/<slug>/` | `ds-design-md` (optional) | `de-implement`, AI coding agents |
