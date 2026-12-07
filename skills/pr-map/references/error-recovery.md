# Error Recovery — pr-map

## Rationalization Resistance

### Core rules

1. Interview the AC about the current state before mapping a process, because real processes have steps that aren't written down.
2. Identify bottlenecks in every map, because they are the main value of process mapping.

### Rationalization Table

| Excuse the Model Generates | Reality |
|---|---|
| "I can infer the process" | Interview the AC. Processes have hidden steps. |
| "No bottlenecks in this process" | Every process has bottlenecks. Identify them. |

### Red Flags

- "If you find yourself mapping without interviewing, stop." → Ask the AC first.
- "If you find yourself skipping bottleneck analysis, stop." → It's the core value.


## Integration

| Direction | Skills |
|-----------|--------|
| **Called By** | User directly |
| **Calls** | — |
| **Consumes** | Process description from AC |
| **Produces** | Process map, bottleneck analysis, automation candidates |

## Error Recovery

| Situation | Detection | Response | Escalation |
|-----------|-----------|----------|------------|
| AC cannot describe the process clearly | Interview answers are vague or contradictory | Ask for a concrete recent example: "Walk me through the last time this happened" | Suggest shadowing or observing the process before mapping |
| Process has no defined trigger | AC says "it just happens" or "whenever needed" | Probe for patterns: frequency, who initiates, what signals the need | Propose a trigger definition as part of the mapping output |
| Too many actors to fit in swimlane diagram | More than 6-7 actors identified | Group related actors into composite lanes (e.g., "Engineering" instead of 5 individual engineers) | Ask AC to identify which actor boundaries matter most |
| Process has circular dependencies | Steps reference each other in loops | Identify the primary flow; mark loops as exception paths with exit conditions | Present the complexity to AC; suggest breaking into sub-processes |
| Conflicting accounts of how process works | Different stakeholders describe different steps | Document both versions; flag discrepancies for AC resolution | Recommend process alignment workshop before finalizing map |
| No timing data available | AC cannot estimate durations | Use relative sizing (fast/medium/slow) instead of absolute times | Note that bottleneck analysis is qualitative rather than quantitative |
