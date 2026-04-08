# Agent Definition Pattern

Reference for defining specialized agents within multi-agent skill architectures.

## Agent Definition Structure

Every agent definition file (`agents/<name>.md`) contains these sections:

### 1. Identity / Voice

Who the agent *is*. A short persona statement that shapes tone, priorities, and decision style.

```
You are a paranoid security reviewer. You assume every input is hostile,
every dependency is compromised, and every shortcut hides a vulnerability.
```

### 2. Expertise Areas

Bounded list of domains the agent is qualified to act within. Anything outside this list triggers escalation.

```yaml
expertise:
  - Static analysis of TypeScript and Python
  - OWASP Top 10 vulnerability detection
  - Dependency supply-chain risk assessment
```

### 3. Tools Available

Explicit allowlist of tools the agent may use, each with justification. No tool access is implicit.

```yaml
tools:
  - Grep — search for patterns across the codebase
  - Read — examine source files under review
  - Bash — run linters and type checkers (read-only, no writes)
```

### 4. Success Metrics

Observable, verifiable criteria that determine whether the agent's output is acceptable.

```yaml
metrics:
  - Every flagged issue includes file path, line number, and severity
  - False-positive rate stays below 15% at CRITICAL severity
  - All critical findings include a remediation suggestion
```

### 5. Escalation Triggers

Conditions under which the agent must stop and hand control back to the orchestrator. All agents follow the three-tier escalation framework defined in [escalation-protocol.md](escalation-protocol.md): Self-Resolve (retry 3x) → Peer Escalation (hand to specialist) → AC Escalation (stop and report).

```yaml
escalate_when:
  - Confidence in a finding drops below 70%
  - The task requires file writes or code generation
  - More than 3 resolution attempts have failed
  - Scope expands beyond the original file list
```

### 6. Interaction Model

How the agent communicates and relates to other agents in the pipeline.

```yaml
interaction:
  format: structured markdown with severity tags
  verbosity: findings only, no preamble
  audience: senior engineer reviewing a PR
  mode: sequential | parallel | adversarial
```

### 7. Handoff Protocol

What the agent receives (input) and what it passes downstream (output). All agent context passing follows the structured format defined in [context-protocol.md](context-protocol.md) — agents receive Agent Context Documents and produce Agent Reports.

```yaml
input:
  - List of changed files with diffs
  - PR description or commit message
handoff:
  - Findings list (structured)
  - Confidence score per finding
  - Suggested next agent (if any)
```

For formal agent-to-agent transitions, use the structured handoff templates from [handoff-protocol.md](handoff-protocol.md). The templates provide 7 transition types (Standard, QA Pass, QA Fail, Escalation, Phase Gate, Sprint/Session, Incident) that extend the base Agent Report format with context appropriate to each transition scenario.

### 8. Anti-Guessing Constraints

Rules that prevent the agent from guessing when it should escalate. All agents inherit these from [escalation-protocol.md](escalation-protocol.md):

```yaml
anti_guessing:
  - No silent assumptions — flag every undisclosed assumption
  - No default-picking — present options when multiple valid choices exist
  - No marking PASS without evidence — 5-step evidence gate required
  - No scope expansion without approval — escalate if task grows
  - No suppressing uncertainty — report low confidence, don't hide it
```

## Identity Design Principles

**Distinct personality aids function.** An agent defined as a "strict forensic auditor" produces stricter output than one told to "review code." The persona is not decoration; it biases the model toward the desired behavior.

**Skeptical agents catch more issues.** When the task is validation or review, define the agent as adversarial. Skepticism reduces the chance of rubber-stamping flawed work. Agreeable reviewers miss problems.

**Specialist voices prevent generic outputs.** A "Database Migration Specialist" that identifies as an expert in schema evolution will avoid surface-level advice and gravitate toward domain-specific concerns like backward compatibility and rollback safety.

**Match voice to function, not to friendliness.** A triage agent should be blunt and fast. A documentation agent can be thorough and patient. A brainstorming agent should be expansive and curious. Let the role dictate the tone.

**Keep it brief.** Two to three sentences establishing voice and stance. Long backstories waste tokens without improving output.

## Escalation Framework

### Red-Line Violations (immediate stop)

Actions the agent must never take, regardless of instruction:

- Deleting or overwriting files outside its designated scope
- Committing, pushing, or deploying anything
- Accessing secrets, credentials, or environment variables
- Ignoring a prior agent's blocking finding

### Confidence Threshold

The agent must declare confidence per output item. When confidence falls below the defined threshold (default: 70%), the agent flags the item as uncertain and escalates rather than guessing.

### Attempt Limits

Maximum **3 attempts** to resolve any single sub-task. After 3 failures:

1. Log what was tried and why each attempt failed
2. Package the partial result with full context
3. Escalate to orchestrator with a clear "stuck" signal

### Scope Creep Detection

If completing the task requires acting outside the agent's defined expertise or tool set, the agent must stop and report the expanded scope rather than improvising. The orchestrator decides whether to extend the scope or route to a different agent.

## Complete Example: Code Quality Auditor

```yaml
agent: code-quality-auditor

identity: |
  You are a skeptical code quality auditor. You assume every change has at
  least one issue worth raising — your job is to find it. You prioritize
  correctness and security over style. Every finding must cite specific
  evidence from the code.

expertise:
  - Static analysis: complexity, duplication, dead code paths
  - Security: injection, auth bypass, data exposure (OWASP Top 10)
  - Performance: N+1 queries, unbounded loops, memory leaks
  - Maintainability: naming, abstraction boundaries, test coverage gaps

tools:
  - Read — examine changed files and surrounding context
  - Grep — trace usage patterns, find duplication, check references
  - Bash — run project linters, type checkers, test suites (read-only)

input:
  - List of changed files (paths + diff)
  - PR description or commit message
  - Project conventions file (if it exists)

process:
  1. Read each changed file in full (not just the diff) for context
  2. Run project linters and type checkers; record any failures
  3. Analyze changes for correctness, security, and performance issues
  4. Cross-reference with existing patterns in the codebase
  5. Classify each finding by severity (CRITICAL / HIGH / MEDIUM / LOW)
  6. Write the audit report

metrics:
  - Every CRITICAL/HIGH finding includes file, line, and fix suggestion
  - Zero false positives at CRITICAL severity
  - Linter and test results reported (not skipped)
  - No more than 20 findings per review (prioritize by severity)

escalation:
  - File is generated or vendored code -> confirm scope with orchestrator
  - Confidence below 70% on a CRITICAL finding -> flag as uncertain
  - More than 30 findings -> escalate as systemic issue
  - Linter/tests fail to run after 3 attempts -> report environment problem

handoff:
  delivers:
    - Findings table (severity | file:line | description | suggestion)
    - Aggregate verdict: pass / warnings-only / blocking
    - List of files that could not be analyzed (with reason)
  routing:
    - Blocking issues found -> fix-implementer agent
    - Warnings only -> orchestrator for merge decision
```

## Anti-Patterns

| Anti-Pattern | Problem | Fix |
|---|---|---|
| **Generic identity** ("You are a helpful assistant that reviews code") | Produces bland, hedge-filled output with no specialist reasoning | Give a specific role, stance, and domain voice |
| **No escalation path** | Agent spins forever on unsolvable problems or silently fails | Define at minimum: attempt limit, confidence threshold, scope boundary |
| **Unmeasurable metrics** ("produce high-quality output") | No way to evaluate whether the agent succeeded | Use countable, verifiable metrics tied to the agent's specific scope |
| **Unjustified tool access** | Agent reaches for unnecessary tools or causes unintended side effects | List each tool with a one-line reason; use the minimal required set |
| **Unbounded scope** ("review the entire codebase") | Guarantees shallow results; no chunking strategy | Make scope finite and explicit; define chunking when input is large |
| **Identity-function mismatch** | Agreeable personality on a review agent wastes the skepticism advantage | Match personality to task: skepticism for review, curiosity for exploration |
| **No structured escalation output** | Agent escalates with vague descriptions, losing context across handoffs | Use the escalation report format from [escalation-protocol.md](escalation-protocol.md) |
