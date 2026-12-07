# Edge Cases — run

| Scenario | Handling |
|----------|----------|
| AC says "just build" with no prior stages | Present per-step skip confirmation: list every bypassed step with step ID, skill name, and outcome impact. Each step gets individual YES/SKIP — not one blanket confirmation. |
| Idea is too vague for outcome definition | Run EP.1a Scope Disambiguation first (see [intake-contract.md](../../shared-references/intake-contract.md) for archetype question packs). If still vague after disambiguation, run Stage 0 Research, then ask 2-3 more clarifying questions before invoking outcome. |
| Request uses broad verbs ("refactor", "improve", "redesign", "modernize") without specifics | EP.1a Scope Disambiguation is mandatory — detect ambiguity signals, resolve archetype, ask archetype-aware questions, then classify. Do NOT default to Targeted Task for broad requests. A "refactor the site" could be a CSS tweak or a full rebuild; disambiguation determines which. |
| Request is user-facing or public-web but skips UX/SEO/content discussion | Before presenting the execution plan, ensure explicit discussion of UX expectations, content/copy ownership, SEO intent, and measurement. If the AC has not addressed these, surface them as part of EP.1a or as blocking ambiguities before EP.2. |
| All features complete but staging deploy fails | Loop to de-debug with deployment error context; do not advance to Gate 3 |
| AC wants to add features mid-Stage-4 (GTM) | Pause GTM, return to Stage 3 Build loop for new features, then resume GTM |
| Previous project exists with same idea | Surface existing project via resume protocol; ask AC: "Resume existing or start fresh?" |
| Company Brain is empty or missing | XS/S change that stays in engineering (de, qa, ops, sec) with nothing business-facing: warn, log the warning in the decisions log and continue. Anything else: it is a gate — invoke `/acit:context` before continuing. See [workspace-init.md](workspace-init.md), step P.3. |
