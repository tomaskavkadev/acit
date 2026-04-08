# Evidence Gate

### Output

A structured results table:

| TC-ID | Scenario | Result | Evidence | Notes |
|-------|----------|--------|----------|-------|
| TC-001 | Valid login | PASS | `npm test -- auth.test.ts` exit 0, JWT returned in response body | — |
| TC-002 | Empty email | FAIL | No validation error shown, form submits with 500 error | Missing client-side validation |

---

## Phase 6: Non-Functional Testing
