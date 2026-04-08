# Evidence Gathering Strategies — de-debug

### Evidence Gathering Strategies

Use these techniques in order of increasing cost. Stop when you have enough evidence to form hypotheses.

#### 2a. Stack Trace Analysis

- Read the full stack trace — identify the originating frame (not just the top)
- Trace the call chain backward to find where the invariant breaks
- Check for swallowed exceptions or generic error handlers that hide the real cause

#### 2b. State Inspection

- Read the relevant source files around the failure point
- Use Serena (`find_symbol`, `find_referencing_symbols`, `get_symbols_overview`) to understand the code structure
- Inspect variable values, function signatures, and type contracts
- Check recent changes to the failing area: `git log --oneline -20 -- <file>`

#### 2c. Log and Output Analysis

- If logging exists, read the logs around the failure timestamp
- If no logging exists, note where strategic log statements would help (but do NOT add them yet)
- Compare successful vs. failed execution paths

#### 2d. Git Bisect (when applicable)

If the bug is a regression (it worked before):
1. Identify a known-good commit: `git log --oneline -30`
2. Run bisect: `git bisect start HEAD <good-commit>`
3. Use the minimal reproduction as the test command
4. Identify the introducing commit
5. Analyze the diff of that commit for the root cause

Skip bisect if:
- The feature is new (no known-good state)
- The reproduction is too slow or unreliable for automated bisect
- The failure is clearly localized to one function

#### 2e. Dependency and Integration Check

- Check if the failure involves an external dependency (version mismatch, API change)
- Inspect configuration files, environment variables, and build artifacts
- Verify that the test environment matches expectations

