# Edge Cases — pm-spec

- **Empty feature argument** — If `/acit:pm-spec` is invoked without a feature name, ask the AC: "What feature would you like to specify?" Do not proceed with a blank context.
- **Feature already specified** — If a spec already exists in `.acit/requirements/` for this feature, present it to the AC: "An existing spec covers this feature. Would you like to update it, supersede it, or review it first?"
- **Session interrupted mid-phase** — On resumption, read `metadata.json` to determine the last completed phase. Resume from the next phase. Announce: "Resuming spec for [feature] at Phase [N]."
- **No measurable success metrics** — If the AC cannot define quantifiable metrics, use proxy metrics (e.g., task completion rate, error rate, support ticket volume). Flag proxies as "estimated" and recommend validation.
- **Conflicting NFRs** — If performance and security requirements conflict (e.g., caching vs. data freshness), surface the trade-off to the AC and document the chosen balance in Technical Constraints.
- **AC provides implementation details** — If the AC specifies technical approach during scope definition, capture it as a constraint rather than a requirement. The "how" belongs to `de-implement`.
