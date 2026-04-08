# Error Recovery — pm-discovery

| Situation | Detection | Response | Escalation |
|-----------|-----------|----------|------------|
| Company Brain is empty or missing | `.acit/company-brain/` directory absent or contains no files | Note the gap, proceed with Phase 2 but flag that strategic alignment is unverified | If AC cannot provide strategic context either, recommend pausing discovery until Company Brain is populated |
| AC cannot answer problem framing questions | AC responds "not sure" or "skip" to 3+ core dimensions | Record unknowns as assumptions, tag them as high-risk unknowns in the brief | Recommend user research (`ur-research`) as a prerequisite before continuing discovery |
| Overlapping initiative found in active outcomes | Outcome slug or problem statement shares >60% keywords with current initiative | Present the overlap to AC and ask whether to merge, differentiate, or proceed | If AC is uncertain, recommend a joint review with the overlapping initiative's owner |
| AC wants to skip to solution design | AC describes features, architecture, or implementation details during Phase 2 | Redirect: "Framing the problem first ensures we solve the right thing. What problem would [proposed solution] address?" | If AC insists after 2 redirects, record the proposed solution as context and continue problem framing around it |
| Brief revisions exceed 3 rounds | Phase 6 review loop count >= 3 | Ask AC: "We have gone through several revision rounds. Would it help to revisit the acceptance criteria?" | Suggest breaking the initiative into smaller, more focused briefs |
| Contradictory inputs from AC | AC gives answers in Phase 2 that conflict with each other or with Company Brain | Surface the contradiction explicitly: "Earlier you said X, but now Y. Which should the brief reflect?" | If unresolvable, record both perspectives and flag for stakeholder alignment |
| Initiative too broad to frame | Problem statement spans 3+ distinct user segments with unrelated pain points | Propose splitting into multiple focused initiatives, each with its own brief | Present the split options to AC for approval before continuing |
