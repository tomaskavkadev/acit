# Edge Cases — qa-test

## Edge Cases

### Empty Input / No Feature Code
- If the specified feature has no implemented code yet, abort with a clear message: "No implementation found for `<feature>`. Run `de-implement` first."
- If the feature spec exists but has no acceptance criteria, escalate to AC: "Spec `07-requirements.md` has no ACs defined. Cannot generate test scenarios without acceptance criteria."

### Conflicting Context
- If the spec and implementation disagree (e.g., spec says "email required" but implementation allows empty email), test against the spec and report the deviation as a FAIL with a note: "Implementation deviates from spec."
- If multiple spec versions exist, use the one in the active session directory. If ambiguous, ask the AC which version to test against.

### Partial Completion
- If the implementation is only partially complete (some FRs implemented, others not), test what exists and mark unimplemented scenarios as BLOCKED with reason: "Feature not yet implemented."
- If browser tests pass but code-level tests fail (or vice versa), report both results — do not let one override the other.

### No Web UI Present
- If the feature is pure backend/CLI/API, skip all browser-based testing. Do not attempt to start a dev server. Focus on code-level, API, and integration tests.

### Pre-existing Test Failures
- If the existing test suite has failures unrelated to the feature under test, document them separately under "Pre-existing Failures" and exclude them from the release recommendation. Only feature-related test results affect the Ship/Fix/Block verdict.
