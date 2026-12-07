# Error Recovery — fn-billing

## Error Recovery

| Situation | Detection | Response | Escalation |
|-----------|-----------|----------|------------|
| No fn-model data available | Financial model files not found | Proceed with AC-provided inputs; note that projections lack model backing | Ask AC to run fn-model first for better results |
| Missing client information | Party details not in company brain | Use placeholder brackets `[CLIENT NAME]` | Ask AC to provide client details |
| No contract terms found | lc-contract outputs not available | Ask AC for payment terms and deliverables | Proceed with standard Net 30 terms, flagged as assumed |
| Pricing conflicts with fn-model | Proposed pricing contradicts unit economics | Flag the conflict; show LTV:CAC impact of proposed pricing | AC resolves; present both options with tradeoffs |
| Cash flow data insufficient | Too few data points for meaningful forecast | Produce forecast with wide confidence ranges; note data limitations | Recommend tracking actuals for 3+ months before forecasting |
| Task type ambiguous | Cannot determine which phases to run | Ask AC to clarify: invoice, pricing, cashflow, collections, or full | Default to full workflow if AC says "everything" |
