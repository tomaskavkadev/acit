# Error Recovery — ds-system

| Situation | Detection | Response | Escalation |
|-----------|-----------|----------|------------|
| Brand colors fail WCAG AA contrast | Consistency audit reports contrast ratio below threshold | Propose adjusted shades that preserve brand hue but meet AA; present both to AC | AC decides: accept adjusted colors, override brand guidelines, or target AAA on some and AA on others |
| Token reference chain is broken | Audit finds component token referencing undefined alias or global | Trace the break point, propose the missing token definition | If the break spans tiers (e.g., alias references unknown global), escalate to AC for naming decision |
| Generated output has format-specific syntax errors | Audit reports mismatch or invalid syntax in one output format | Regenerate the failing format from the canonical token definitions | After 3 regeneration failures, escalate as tooling issue |
| Tech stack changed after Phase 2 | AC reports stack change mid-workflow | Re-evaluate output formats; regenerate tokens for new stack from Phase 6 | If stack change invalidates component specs, return to Phase 5 |
| Existing design system conflicts with new tokens | Context gathering reveals pre-existing token files | Propose migration strategy: parallel adoption, incremental replacement, or clean break | AC decides migration approach; document in decisions log |
| Dark mode creates systemic contrast failures | Audit reports 5+ dark mode contrast failures | Escalate as palette-level issue requiring rework of the neutral scale | Return to Phase 3 for dark palette redesign |
