# Error Recovery — pm-spec

| Situation | Detection | Response | Escalation |
|-----------|-----------|----------|------------|
| No upstream discovery brief exists | `.acit/briefs/` has no matching initiative brief; `.acit/requirements/` has no related sessions | Note the gap in `01-context-brief.md`. Gather problem context directly from AC in Phase 2. | Recommend running `pm-discovery` first if the AC cannot articulate the problem clearly |
| Upstream inputs contradict each other | Discovery brief and research insights present conflicting user needs or success criteria | Surface contradictions to AC in Phase 2 with specific quotes from each source | If AC cannot resolve, recommend additional user research via `ur-research` |
| Scope creep during Phase 2 | AC adds scope items that exceed the original initiative brief boundaries | Acknowledge the new scope, but classify it as "Full" or "Out of Scope" unless AC explicitly promotes to MVP | If MVP scope exceeds 7-10 items, recommend splitting into multiple specs |
| AC rejects acceptance criteria 3+ times | Phase 3 revision count >= 3 | Ask: "It seems we're not aligned on what the spec should deliver. Would it help to revisit the scope definition?" | Return to Phase 2 and re-scope |
| FR cannot be made atomic | A functional requirement covers 4+ implementation tasks and resists splitting | Split into sub-FRs (FR-2a, FR-2b) and document why they are grouped | If splitting creates circular dependencies, flag for architecture review via `de-architecture` |
| Dependency is unresolvable | A blocking dependency has no owner, no timeline, and no fallback | Record as a Critical risk in the risk register. Present to AC with options: wait, find alternative, or descope. | Recommend pausing the spec until the dependency is resolved |
| Phase 7 revisions exceed 3 rounds | Review loop count >= 3 in Phase 7 | Ask AC: "We've iterated several times. Would it help to revisit the acceptance criteria or scope?" | Suggest breaking the spec into smaller, independently shippable features |
