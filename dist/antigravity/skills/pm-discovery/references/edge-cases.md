# Edge Cases — pm-discovery

- **Empty initiative argument** --- If `/acit:pm-discovery` is invoked without an initiative name, ask the AC: "What initiative or problem area would you like to explore?" Do not proceed with a blank context.
- **Conflicting upstream context** --- If Company Brain strategy conflicts with active outcome goals, surface both perspectives to the AC in Phase 2 rather than silently choosing one.
- **Partial completion / session interrupted** --- If the session is interrupted mid-phase, on resumption: read the brief file (if created), identify the last completed phase from its contents, and resume from the next phase. Announce: "Resuming discovery for [initiative] at Phase [N]."
- **AC provides a solution instead of a problem** --- Capture the proposed solution as context, then work backward: "What problem does this solution address? Who experiences that problem? How do they cope today?"
- **No measurable impact available** --- If the AC cannot quantify the problem's impact, use proxy metrics or qualitative indicators. Flag these as "estimated" in the brief and recommend validation via `bp-validate`.
- **Initiative duplicates a completed brief** --- If a brief already exists in `.acit/briefs/` for this initiative, present it to the AC and ask: "An existing brief covers this area. Would you like to update it, create a new one, or review the existing brief first?"
