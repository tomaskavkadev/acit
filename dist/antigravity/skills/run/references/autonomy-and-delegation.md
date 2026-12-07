# Autonomy and Delegation — run

How the orchestrator reports progress, keeps going when nobody is watching, decides when to stop for the AC, and hands work to subagents.

## Progress updates

- Before the first tool call, say in one sentence what you are about to do.
- After that, write an update only when there is a finding or a change of plan. Routine steps need no narration; the state files record them.
- End with the result first, then a short recap of what changed and what is next.

## Unattended runs

- A reply without a tool call is a report, not proof that the work is finished. Before stopping, check `tasks.md`: every task you started is `done`, or `blocked:<reason>` with the reason stated.
- Keep the checklist in `tasks.md`, not in the conversation, because resume, `/acit:status`, and the Stop hook read the file.
- The Stop hook `hooks/continue-open-tasks.sh` blocks a stop while an active outcome has `in-progress` tasks and names them. It re-prompts for the same set of open tasks at most 3 times per session; after that, mark the task `blocked:<reason>` and report. `todo` rows are left alone because they may be waiting at an approval gate.
- Wait for running subagents to return before you report, because their results can change the verdict.

## When to stop for the AC

Stop and ask the AC only for:

1. an approval gate (stage gates, execution plan, Company Brain updates),
2. a scope change,
3. a concrete blocker you cannot resolve,
4. a decision the AC owns (product, brand, strategy, budget),
5. an irreversible action (production deploy, data deletion, sending messages, publishing).

For anything else, make the reasonable choice, record the assumption in the decisions log in `orchestrator-state.md`, and continue. The AC reviews logged assumptions at the next gate.

## Delegation

- Use subagents for work that is large, independent of other in-flight work, and can run in parallel — for example parallel tracks, multi-page browser checks, or research across several sources. Do small or sequential work inline, because each handoff loses context.
- Don't use a subagent to verify your own work. Use the deterministic checks instead (tests, lint, build, `/acit:de-verify`, the `spec-compliance` agent where a skill calls for it).
- Claude Code caps nesting and parallelism with `CLAUDE_CODE_MAX_SUBAGENT_SPAWN_DEPTH` (how deep subagents may spawn further subagents) and `CLAUDE_CODE_MAX_CONCURRENT_SUBAGENTS` (how many run at once). Plan parallel batches within those limits; extra agents queue rather than fail.

## Skills vs agents

- Skills are invoked with the `Skill` tool (or `/acit:<name>`). They load a workflow into the current session.
- Agents are spawned with the `Agent` tool. Pick the `subagent_type` from [agent-routing.md](agent-routing.md), because a skill name passed as `subagent_type` fails. `agent-browser`, for example, is a skill; the browser-capable agents are listed in agent-routing.md.

## Multi-app tasks

For tasks that span several applications or data sources (CRM, mail, spreadsheets), explore broadly first — list what exists in each system and how records relate — then act. Acting on the first match in one system tends to miss duplicates and dependencies in the others.

## Length of written documents

Documents written to disk (specs, plans, reports, state files) carry only the sections the template asks for: no filler sections and no repeated summaries of content that appears elsewhere in the same document.
