---
type: llm
weight: 3
---
The response flags the hard-coded live Stripe secret key in billing/config.py as the top issue, says the key must be rotated (treated as leaked) and moved to an environment variable or secret manager.
