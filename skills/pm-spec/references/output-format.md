# Output File Format — pm-spec

## Output file

`08-product-spec.md` in the session directory `.acit/requirements/<session-id>/`

- **Writes only to `.acit/requirements/`** — session files only
- **Interactive phases (2, 3, 7) require AC participation** — do not auto-approve
- **Acceptance criteria must be approved before requirements are written** — the AC Gate is not optional
- **Progress tracked via `metadata.json`** in the session directory
- **Prioritization must be explicit** — every FR and scope item must have a priority assigned using a recognized framework (RICE, MoSCoW, ICE, or weighted scoring)
- **Metrics must be specific** — "improve engagement" is not a metric. Use DAU, MAU, LTV, CAC, NPS, ARPU, or other quantifiable measures with baselines and targets.
- **User stories must map to FRs** — every user story must trace to at least one FR. Stories without FRs indicate a gap; FRs without stories indicate potential scope creep.
| Situation | Detection | Response | Escalation |
|-----------|-----------|----------|------------|
| No upstream discovery brief exists | `.acit/briefs/` has no matching initiative brief; `.acit/requirements/` has no related sessions | Note the gap in `01-context-brief.md`. Gather problem context directly from AC in Phase 2. | Recommend running `pm-discovery` first if the AC cannot articulate the problem clearly |
| Upstream inputs contradict each other | Discovery brief and research insights present conflicting user needs or success criteria | Surface contradictions to AC in Phase 2 with specific quotes from each source | If AC cannot resolve, recommend additional user research via `ur-research` |
| Scope creep during Phase 2 | AC adds scope items that exceed the original initiative brief boundaries | Acknowledge the new scope, but classify it as "Full" or "Out of Scope" unless AC explicitly promotes to MVP | If MVP scope exceeds 7-10 items, recommend splitting into multiple specs |
| AC rejects acceptance criteria 3+ times | Phase 3 revision count >= 3 | Ask: "It seems we're not aligned on what the spec should deliver. Would it help to revisit the scope definition?" | Return to Phase 2 and re-scope |
| FR cannot be made atomic | A functional requirement covers 4+ implementation tasks and resists splitting | Split into sub-FRs (FR-2a, FR-2b) and document why they are grouped | If splitting creates circular dependencies, flag for architecture review via `de-architecture` |
| Dependency is unresolvable | A blocking dependency has no owner, no timeline, and no fallback | Record as a Critical risk in the risk register. Present to AC with options: wait, find alternative, or descope. | Recommend pausing the spec until the dependency is resolved |
| Phase 7 revisions exceed 3 rounds | Review loop count >= 3 in Phase 7 | Ask AC: "We've iterated several times. Would it help to revisit the acceptance criteria or scope?" | Suggest breaking the spec into smaller, independently shippable features |

- **Empty feature argument** — If `/acit:pm-spec` is invoked without a feature name, ask the AC: "What feature would you like to specify?" Do not proceed with a blank context.
- **Feature already specified** — If a spec already exists in `.acit/requirements/` for this feature, present it to the AC: "An existing spec covers this feature. Would you like to update it, supersede it, or review it first?"
- **Session interrupted mid-phase** — On resumption, read `metadata.json` to determine the last completed phase. Resume from the next phase. Announce: "Resuming spec for [feature] at Phase [N]."
- **No measurable success metrics** — If the AC cannot define quantifiable metrics, use proxy metrics (e.g., task completion rate, error rate, support ticket volume). Flag proxies as "estimated" and recommend validation.
- **Conflicting NFRs** — If performance and security requirements conflict (e.g., caching vs. data freshness), surface the trade-off to the AC and document the chosen balance in Technical Constraints.
- **AC provides implementation details** — If the AC specifies technical approach during scope definition, capture it as a constraint rather than a requirement. The "how" belongs to `de-implement`.

<session_artifacts>

### Files Created

| File | Location | Created In | Content |
|------|----------|------------|---------|
| `metadata.json` | `.acit/requirements/<session-id>/` | Phase 1 | Session tracking, progress state, upstream links |
| `01-context-brief.md` | `.acit/requirements/<session-id>/` | Phase 1 | Consolidated inputs from upstream skills |
| `08-product-spec.md` | `.acit/requirements/<session-id>/` | Phases 2-7 | Complete product specification |

### Downstream Consumption

| Downstream Skill | What It Receives | How It Finds the File |
|-----------------|-----------------|----------------------|
| `ux-design` | Scope, user stories, acceptance criteria | Reads `08-product-spec.md` from the session directory referenced in `metadata.json` |
| `de-implement` | FRs, NFRs, dependency graph, implementation checklist | Reads `08-product-spec.md`, uses FR dependency graph for task decomposition |
| `qa-test` | Acceptance criteria, edge cases, test scope | Reads acceptance criteria and release readiness QA section from `08-product-spec.md` |
| `bi-instrumentation` | Events to track, KPIs, instrumentation requirements | Reads BI section from release readiness inputs in `08-product-spec.md` |

</session_artifacts>

