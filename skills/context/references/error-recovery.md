# Error Recovery — context

| Situation | Detection | Response | Escalation |
|-----------|-----------|----------|------------|
| AC gives very brief answers | 1-3 word responses to section prompts | Ask ONE targeted follow-up to make it concrete. Accept the answer even if brief. | If 3+ sections are single-word, note: "Brief answers are fine — you can expand later with /acit:context." |
| AC wants to skip everything | Skips 3+ sections | Present completeness impact: "With only [N] sections, AI validation will be [limited/non-functional]." Accept if AC confirms. | Don't block — a partial Company Brain is better than none. |
| `.acit/` directory doesn't exist | No `.acit/` in project root | Create `.acit/company-brain/` (and `.acit/` if needed) | N/A |
| Conflicting answers | AC's priorities contradict their red lines or vision | Surface the conflict: "You listed X as a priority but also said you won't do Y, which seems related. Which takes precedence?" | Accept AC's resolution; note the tension in the relevant file. |
| Session interrupted mid-creation | Session ends before all sections are saved | On resume: read `.acit/company-brain/`, identify saved vs. missing sections, continue from the next missing section | Announce: "Resuming Company Brain setup. [N] sections saved, [M] remaining." |
