# Design System Governance

## Contribution Guidelines

When extending the design system after initial creation:

1. **Propose** — describe the new token or component with justification
2. **Review** — run the consistency auditor against the proposed addition
3. **Approve** — AC approves the addition
4. **Document** — update the design system doc and CHANGELOG

## Deprecation Process

1. Mark the token/component as `@deprecated` with a replacement reference
2. Log in CHANGELOG with the version number
3. Allow one release cycle for consumers to migrate
4. Remove in the next major version

## Breaking Change Policy

Breaking changes (token renames, removals, value changes that alter appearance) require:

- Major version bump
- Migration guide listing every affected token with old -> new mapping
- AC approval before execution
