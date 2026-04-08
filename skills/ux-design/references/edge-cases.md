# Edge Cases — ux-design

## Edge Cases

- **Empty input** — If invoked with no argument and no active session exists, prompt the AC: "No active session found. Please provide a feature name or session path."
- **Conflicting platform constraints** — If the spec requires both mobile-first and desktop-heavy features (e.g., complex data tables on mobile), document the tension and propose responsive adaptation strategies in Phase 6.
- **Partial completion** — If the AC abandons mid-workflow (e.g., after Phase 4 but before Phase 8), save all completed artifacts to the session directory with a `[DRAFT]` prefix. The AC can resume by re-invoking the skill with the same session path.
- **No existing design system** — If no component library or design system is found in Phase 1, propose a minimal set of reusable components and document them in the design spec as "suggested components."
- **Oversized feature** — If the feature produces more than 15 screens, recommend splitting into sub-features with separate design specs. Present the proposed split to the AC for approval.
- **Accessibility level conflict** — If the AC requests AAA but the feature includes third-party components that only meet AA, document the gap and recommend mitigation strategies.
