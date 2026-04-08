# Completion Summary — pm-discovery

### Completion Summary

```
Initiative brief approved!

Saved to: .acit/briefs/YYYYMMDD-<slug>.md

Recommended next steps:
1. Deep user research: /acit:ur-research <initiative>
2. Product specification: /acit:pm-spec <initiative>
3. Define outcome: /acit:outcome <initiative>
4. Validate business case: /acit:bp-validate <initiative>
```

---

- **No solutioning** --- This skill frames problems, it does not design solutions. If the AC starts describing a solution, redirect: "Let's capture what problem that solution would solve, and why that matters."
- **Problem space before solution space** --- All outputs describe the problem domain. Solution-space artifacts (wireframes, architecture, code) belong to downstream skills.
- **Writes only to `.acit/briefs/`** --- The initiative brief is the sole output artifact.
- **Interactive phases require AC participation** --- Phases 2, 3, and 6 cannot proceed without AC input.
- **Must read Company Brain first** --- Phase 2 questions should reflect organizational context, not start from zero.
- **Acceptance criteria before execution** --- Phase 4 does not begin until Phase 3 criteria are approved.
- **Assumption transparency** --- Every assumption surfaced during discovery must be classified (known/unknown, risky/safe) and recorded in the brief.
| Situation | Detection | Response | Escalation |
|-----------|-----------|----------|------------|
| Company Brain is empty or missing | `.acit/company-brain/` directory absent or contains no files | Note the gap, proceed with Phase 2 but flag that strategic alignment is unverified | If AC cannot provide strategic context either, recommend pausing discovery until Company Brain is populated |
| AC cannot answer problem framing questions | AC responds "not sure" or "skip" to 3+ core dimensions | Record unknowns as assumptions, tag them as high-risk unknowns in the brief | Recommend user research (`ur-research`) as a prerequisite before continuing discovery |
| Overlapping initiative found in active outcomes | Outcome slug or problem statement shares >60% keywords with current initiative | Present the overlap to AC and ask whether to merge, differentiate, or proceed | If AC is uncertain, recommend a joint review with the overlapping initiative's owner |
| AC wants to skip to solution design | AC describes features, architecture, or implementation details during Phase 2 | Redirect: "Framing the problem first ensures we solve the right thing. What problem would [proposed solution] address?" | If AC insists after 2 redirects, record the proposed solution as context and continue problem framing around it |
| Brief revisions exceed 3 rounds | Phase 6 review loop count >= 3 | Ask AC: "We have gone through several revision rounds. Would it help to revisit the acceptance criteria?" | Suggest breaking the initiative into smaller, more focused briefs |
| Contradictory inputs from AC | AC gives answers in Phase 2 that conflict with each other or with Company Brain | Surface the contradiction explicitly: "Earlier you said X, but now Y. Which should the brief reflect?" | If unresolvable, record both perspectives and flag for stakeholder alignment |
| Initiative too broad to frame | Problem statement spans 3+ distinct user segments with unrelated pain points | Propose splitting into multiple focused initiatives, each with its own brief | Present the split options to AC for approval before continuing |

- **Empty initiative argument** --- If `/acit:pm-discovery` is invoked without an initiative name, ask the AC: "What initiative or problem area would you like to explore?" Do not proceed with a blank context.
- **Conflicting upstream context** --- If Company Brain strategy conflicts with active outcome goals, surface both perspectives to the AC in Phase 2 rather than silently choosing one.
- **Partial completion / session interrupted** --- If the session is interrupted mid-phase, on resumption: read the brief file (if created), identify the last completed phase from its contents, and resume from the next phase. Announce: "Resuming discovery for [initiative] at Phase [N]."
- **AC provides a solution instead of a problem** --- Capture the proposed solution as context, then work backward: "What problem does this solution address? Who experiences that problem? How do they cope today?"
- **No measurable impact available** --- If the AC cannot quantify the problem's impact, use proxy metrics or qualitative indicators. Flag these as "estimated" in the brief and recommend validation via `bp-validate`.
- **Initiative duplicates a completed brief** --- If a brief already exists in `.acit/briefs/` for this initiative, present it to the AC and ask: "An existing brief covers this area. Would you like to update it, create a new one, or review the existing brief first?"

<session_artifacts>

