# Debugging Methodology

## Table of Contents

1. [Scientific Debugging Framework](#scientific-debugging-framework)
2. [Reproduction Strategies](#reproduction-strategies)
3. [Observation Techniques](#observation-techniques)
4. [Hypothesis Formation](#hypothesis-formation)
5. [Logging Strategies](#logging-strategies)
6. [Git Bisect Approach](#git-bisect-approach)
7. [Common Bug Patterns](#common-bug-patterns)
8. [Advanced Debugging Patterns](#advanced-debugging-patterns)
9. [Browser Debugging](#browser-debugging)

---

## Scientific Debugging Framework

Debugging is an experiment, not a guessing game. Follow the scientific method:

1. **Observe** — what exactly happens? Collect raw data, not interpretations.
2. **Hypothesize** — what could cause this? Rank by probability.
3. **Predict** — if hypothesis H is true, what specific result should experiment E produce?
4. **Experiment** — run the smallest test that confirms or refutes H.
5. **Conclude** — does the evidence support H? If not, revise and repeat.

### Key Discipline

- Change ONE variable at a time. Multi-variable changes make results uninterpretable.
- Record every experiment and result. Memory is unreliable during long debug sessions.
- Prefer removing code over adding code to isolate issues. Deletion is reversible; additions compound.
- Trust the evidence, not your intuition. The code does exactly what it says, not what you think it should.

---

## Reproduction Strategies

### Reliable Reproduction

A bug you cannot reproduce is a bug you cannot confidently fix.

| Strategy | When to Use |
|----------|-------------|
| Exact replay | Copy the exact command, input, and environment |
| Minimal case | Strip input to the smallest case that still fails |
| Boundary probing | Test at exact boundaries (0, 1, max, max+1) |
| State seeding | Pre-set caches, databases, or files to the failing state |
| Timing manipulation | Add delays or remove parallelism for race conditions |

### Intermittent Failures

For bugs that only appear sometimes:

1. Run the reproduction N times, record pass/fail ratio
2. Look for shared state between runs (global variables, file system, caches)
3. Check for time-dependent logic (timeouts, Date.now(), TTLs)
4. Check for ordering assumptions in async code
5. Try running with `--runInBand` or equivalent to serialize execution

### Environment-Specific Failures

If the bug only appears in one environment:

1. Diff the environments: OS, runtime versions, dependencies, config
2. Check for platform-specific behavior (path separators, line endings, case sensitivity)
3. Check environment variables and configuration files
4. Verify dependency versions match (lockfile comparison)

---

## Observation Techniques

### Stack Trace Reading

Read stack traces bottom-to-top (originating call first):

1. Find the **originating frame** — where did the call chain start?
2. Find the **failure frame** — where did the error actually throw?
3. Walk backward from failure to originating — where does the contract break?
4. Look for framework frames (ignore) vs. application frames (investigate)

### State Inspection Checklist

When inspecting code at the failure point:

- What are the input values? Are any unexpected (null, empty, wrong type)?
- What preconditions does the function assume? Are they all met?
- What side effects does the function produce? Could they corrupt state for later calls?
- Is the function pure or does it depend on external state (globals, closures, I/O)?
- Are there error paths that silently swallow or transform the real error?

### Diff-Based Observation

When comparing working vs. broken states:

```bash
# Compare current branch to last-known-good
git diff <good-commit> -- <path>

# View what changed in the failing file recently
git log --oneline -20 -- <file>
git log -p -1 <suspect-commit> -- <file>
```

---

## Hypothesis Formation

### Ranking Criteria

Rank hypotheses by:

1. **Evidence strength** — how much observed evidence supports this theory?
2. **Simplicity** — simpler explanations are more likely (Occam's razor)
3. **Proximity** — bugs near recent changes are more likely than bugs in stable code
4. **Frequency** — common bug patterns (see catalog below) are more likely than exotic ones

### Hypothesis Quality Checklist

A good hypothesis:
- Explains ALL observed symptoms, not just some
- Is testable with a specific, small experiment
- Points to a specific code location
- Predicts what the experiment result will be if the hypothesis is correct

A bad hypothesis:
- "Something is wrong with X" (too vague)
- "It might be A, B, C, or D" (too many variables)
- "The system is broken" (not testable)

---

## Logging Strategies

### Strategic Log Placement

When you need more information than the existing logs provide:

| Placement | Purpose |
|-----------|---------|
| Function entry/exit | Trace the call path and confirm execution order |
| Branch points | Identify which code path was taken |
| Before/after state mutation | Track when and how state changes |
| Error boundaries | Capture the original error before it gets wrapped |
| Integration boundaries | Log payloads at API/module boundaries |

### Temporary Debug Logging Rules

1. Use a distinctive prefix (e.g., `[DEBUG-ISSUE]`) so logs are easy to find and remove
2. Log actual values, not just "reached here" messages
3. Include context: function name, key variable values, timestamps
4. Remove ALL debug logging before committing the fix
5. If the logging reveals a permanent observability gap, create a separate task for proper instrumentation

### Log Analysis

When reading existing logs:
- Search for the error message or its substring
- Look at entries in the 1-5 seconds before the error
- Compare timestamps to identify unexpected delays or ordering
- Check for repeated patterns (retry loops, reconnection attempts)

---

## Git Bisect Approach

### When to Bisect

Use bisect when:
- The bug is a regression (it used to work)
- You can identify a known-good commit
- The reproduction is fast and automatable
- The bug is deterministic

### Manual Bisect

```bash
# Start bisect
git bisect start HEAD <known-good-commit>

# Test current commit
<run reproduction>

# Mark result
git bisect good  # if reproduction passes (no bug)
git bisect bad   # if reproduction fails (bug present)

# Repeat until bisect identifies the introducing commit
# When done:
git bisect reset
```

### Automated Bisect

```bash
# Fully automated with a test script
git bisect start HEAD <known-good-commit>
git bisect run <test-script>
git bisect reset
```

The test script must exit 0 for good (no bug) and non-zero for bad (bug present).

### Analyzing the Introducing Commit

Once bisect identifies the commit:

1. Read the full diff: `git show <commit>`
2. Understand the intent of the change from the commit message
3. Identify which specific line or change introduced the bug
4. Check if the bug is in the change itself or in an interaction with existing code

---

## Common Bug Patterns

### Data Flow Bugs

| Pattern | Symptoms | Root Cause | Fix Strategy |
|---------|----------|------------|--------------|
| **Null/undefined access** | TypeError, "cannot read property of" | Missing null check on optional value | Add null guard or use optional chaining |
| **Type coercion** | Wrong branch taken, unexpected comparisons | Loose equality or implicit conversion | Use strict equality, add type assertions |
| **Stale closure** | Works once, wrong value on repeat | Closure captures variable reference, not value | Capture value at creation time, use ref |
| **Shallow copy mutation** | Modifying copy changes original | Object spread or assign only copies top level | Use deep clone or immutable patterns |
| **String vs number** | Sorting fails, comparisons wrong | Numeric string compared as string | Parse to number before comparison |

### Control Flow Bugs

| Pattern | Symptoms | Root Cause | Fix Strategy |
|---------|----------|------------|--------------|
| **Off-by-one** | Missing first/last element, extra iteration | Wrong boundary in loop or slice | Check < vs <=, start/end indices |
| **Missing break** | Falls through to wrong case | Switch without break or early return | Add break/return, prefer if-else |
| **Early return** | Function exits before side effects | Return in branch before important logic | Restructure control flow |
| **Exception swallowing** | Silent failure, wrong state | Empty catch block or generic handler | Log or rethrow, narrow catch scope |

### Concurrency Bugs

| Pattern | Symptoms | Root Cause | Fix Strategy |
|---------|----------|------------|--------------|
| **Race condition** | Intermittent failure, order-dependent | Two async operations sharing mutable state | Add mutex, serialize access, or use atomic operations |
| **Deadlock** | Hang, timeout | Circular lock dependency | Order lock acquisition consistently |
| **Lost update** | Data seems to revert | Read-modify-write without atomicity | Use transactions or compare-and-swap |
| **Callback ordering** | Events arrive in wrong order | Assumption about async completion order | Use explicit sequencing (await, queue) |

### Integration Bugs

| Pattern | Symptoms | Root Cause | Fix Strategy |
|---------|----------|------------|--------------|
| **Version mismatch** | New API not found, type errors | Dependency upgraded with breaking changes | Pin version or update call sites |
| **Config drift** | Works locally, fails in CI | Environment-specific configuration | Centralize config, add validation |
| **Schema mismatch** | Parsing fails, missing fields | API response changed, migration not run | Validate schemas at boundaries |
| **Path issues** | File not found, wrong directory | Relative vs absolute paths, OS differences | Use path.resolve, normalize separators |

### State Management Bugs

| Pattern | Symptoms | Root Cause | Fix Strategy |
|---------|----------|------------|--------------|
| **Global mutation** | Spooky action at a distance | Shared mutable global state | Isolate state, use dependency injection |
| **Cache invalidation** | Stale data served | Cache not cleared on update | Add invalidation logic or TTL |
| **Memory leak** | Increasing memory, eventual OOM | Event listeners not removed, growing collections | Clean up on dispose, use WeakRef |
| **Initialization order** | Undefined at startup | Module dependency on uninitialized peer | Lazy initialization or explicit boot sequence |

---

## Advanced Debugging Patterns

### Memory Leak Patterns

| Symptom | Investigation | Common Cause |
|---------|--------------|-------------|
| Growing memory over time | Heap snapshots at intervals; compare retained objects | Event listeners not removed, closures holding references, unbounded caches |
| OOM crashes | Check for unbounded arrays/maps, missing pagination in data loading | Accumulating data without cleanup, missing weak references |
| Slow GC pauses | Profile GC behavior; check for large object graphs | Circular references, finalization-heavy objects |

### Async/Concurrent Debugging

| Symptom | Investigation | Common Cause |
|---------|--------------|-------------|
| Intermittent failures | Run 10x with different timing; add operation ordering logs | Race condition: shared mutable state without synchronization |
| Deadlock | Thread/task dump; look for circular wait patterns | Lock ordering violation, async/await in lock scope |
| Data corruption | Add assertions at data boundaries; check for concurrent writes | Missing mutex/lock on shared data structure |
| Promise rejection unhandled | Grep for `.then()` without `.catch()`; check async error boundaries | Missing error handler in promise chain |

### Network Debugging

| Symptom | Investigation | Common Cause |
|---------|--------------|-------------|
| Timeout errors | Check DNS resolution, firewall rules, connection pool exhaustion | Pool exhausted, DNS TTL issues, firewall blocking |
| Intermittent connectivity | Log connection lifecycle; check keep-alive settings | Connection recycling, load balancer draining |
| Slow responses | Trace request through each hop; check N+1 queries | Missing database indexes, N+1 queries, no connection pooling |

---

## Browser Debugging

When debugging browser-based issues, use `agent-browser` CLI:

```bash
# Interactive debugging with visible browser
agent-browser --headed open <url>

# Check JavaScript console for errors
agent-browser console

# Check page errors (network failures, JS exceptions)
agent-browser errors

# Performance tracing
agent-browser trace start
# ... reproduce the issue ...
agent-browser trace stop

# Network request inspection
agent-browser network requests --filter api

# Screenshot for evidence
agent-browser screenshot --full
```

Use browser debugging when:
- Bug involves rendered UI behavior
- JavaScript errors in console
- Network request failures visible in browser
- CSS/layout issues that need visual inspection

Never reference Playwright, Puppeteer, Cypress, or Selenium. Always use `agent-browser` CLI.

---

## Worked Example

A hypothesis-test cycle for a "form submission returns 500 error" bug, showing 3 hypotheses (2 refuted, 1 confirmed), evidence for each, and the fix with regression test.

### Bug Report

**Symptom:** Submitting the contact form at `/contact` returns a 500 Internal Server Error. The form was working as of commit `a3f2c1d` (2026-03-10). It broke sometime between then and now (`HEAD` = `e7b9d4a`, 2026-03-14). The error occurs on every submission attempt, not intermittent.

### Phase 1: Observation

**Raw data collected:**
- Browser console: `POST /api/contact 500 (Internal Server Error)` — response body: `{"error":"Internal Server Error"}`
- Server logs (last 5 entries for `/api/contact`):
  ```
  2026-03-14T10:22:01Z ERROR [api/contact] Unhandled error: Cannot read properties of undefined (reading 'create')
  2026-03-14T10:22:01Z ERROR [api/contact]   at handler (src/app/api/contact/route.ts:18)
  2026-03-14T10:22:01Z ERROR [api/contact]   at processTicksAndRejections (node:internal/process/task_queues:95:5)
  ```
- Stack trace points to `route.ts:18` — the line that calls `prisma.contactSubmission.create()`
- The error is `Cannot read properties of undefined (reading 'create')` — meaning `prisma.contactSubmission` is `undefined`

### Phase 2: Hypotheses (Ranked)

**H1: The Prisma schema was changed and `contactSubmission` model was removed or renamed**
- Evidence strength: HIGH — the error says `contactSubmission` is undefined on the Prisma client
- Simplicity: HIGH — direct explanation
- Proximity: Check recent commits that touched `prisma/schema.prisma`
- Prediction: If H1 is correct, `git diff a3f2c1d..HEAD -- prisma/schema.prisma` will show the `ContactSubmission` model removed or renamed

**H2: The Prisma client was not regenerated after a schema change**
- Evidence strength: MEDIUM — could cause the client to be out of sync with the schema
- Simplicity: HIGH — common developer mistake
- Prediction: If H2 is correct, the schema still contains `ContactSubmission` but `node_modules/.prisma/client/index.js` does not have the model

**H3: The database migration failed and the `contact_submissions` table does not exist**
- Evidence strength: LOW — would likely produce a different error (database error, not `undefined`)
- Simplicity: MEDIUM
- Prediction: If H3 is correct, running `npx prisma migrate status` will show pending or failed migrations

### Phase 3: Experiments

**Experiment 1 (tests H1):**
```bash
git diff a3f2c1d..HEAD -- prisma/schema.prisma
```
Result:
```diff
 model User {
   id        String   @id @default(cuid())
   ...
 }

-model ContactSubmission {
-  id        String   @id @default(cuid())
-  name      String
-  email     String
-  message   String
-  createdAt DateTime @default(now())
-}
+model ContactMessage {
+  id        String   @id @default(cuid())
+  name      String
+  email     String
+  message   String
+  subject   String?
+  createdAt DateTime @default(now())
+}
```

**Finding:** The model was renamed from `ContactSubmission` to `ContactMessage` in commit `c4d8e2f` ("refactor: rename ContactSubmission to ContactMessage, add subject field"). But the API route at `src/app/api/contact/route.ts` still references `prisma.contactSubmission.create()`.

**H1 verdict: CONFIRMED** — the model was renamed but the API route was not updated.

**Experiment 2 (tests H2 — run anyway for completeness):**
```bash
npx prisma generate
```
Result: Client regenerated. `prisma.contactMessage` is now available but `prisma.contactSubmission` still does not exist (correct behavior — model was renamed).

**H2 verdict: REFUTED** — the client was regenerated (the build step runs `prisma generate`). The issue is the code referencing the old model name, not a stale client.

**Experiment 3 (tests H3):**
```bash
npx prisma migrate status
```
Result:
```
Database schema is up to date.
All migrations applied.
```

**H3 verdict: REFUTED** — all migrations are applied. The `contact_messages` table exists.

### Phase 4: Root Cause

**Root cause:** Commit `c4d8e2f` renamed the Prisma model from `ContactSubmission` to `ContactMessage` and ran the migration, but did not update the API route handler at `src/app/api/contact/route.ts:18` which still calls `prisma.contactSubmission.create()`. The rename was a shotgun surgery that missed one call site.

**5 Whys:**
1. Why did the form 500? -> `prisma.contactSubmission` is undefined
2. Why is it undefined? -> The model was renamed to `ContactMessage`
3. Why wasn't the route updated? -> The rename commit only updated the schema and migration, not all code references
4. Why weren't all references caught? -> No TypeScript compilation check was run after the rename (would have caught the type error)
5. Root cause: Missing type-check step after Prisma schema rename

### Fix

```typescript
// src/app/api/contact/route.ts:18
// Before:
const submission = await prisma.contactSubmission.create({
  data: { name, email, message },
});

// After:
const submission = await prisma.contactMessage.create({
  data: { name, email, message, subject: subject ?? null },
});
```

### Verification (5-step evidence gate)

1. **Identify:** `pnpm tsc --noEmit` (type check) + `pnpm vitest run src/app/api/contact/` (tests)
2. **Run:** Both commands
3. **Read output:**
   ```
   tsc: no errors
   vitest: 3 tests passed (submit contact form, validate required fields, handle duplicate submissions)
   ```
4. **Verify:** Type check passes (no more undefined access), all 3 existing tests pass
5. **Claim:** Fix verified — `contactMessage` is now correctly referenced

### Regression Test

Added to prevent recurrence:

```typescript
// src/app/api/contact/__tests__/route.test.ts
it('creates a ContactMessage record in the database', async () => {
  const response = await POST(new Request('http://localhost/api/contact', {
    method: 'POST',
    body: JSON.stringify({ name: 'Test', email: 'test@example.com', message: 'Hello' }),
  }));

  expect(response.status).toBe(201);
  const messages = await prisma.contactMessage.findMany();
  expect(messages).toHaveLength(1);
  expect(messages[0].name).toBe('Test');
});
```

### Action Item

Add `pnpm tsc --noEmit` to the pre-commit hook to catch type errors from schema renames before they reach production. Created task T-FIX-1 in `20-task-plan.md`.
