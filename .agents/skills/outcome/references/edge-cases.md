# Edge Cases — outcome

| Scenario | Handling |
|----------|----------|
| Empty or minimal Company Brain | Skip strategic alignment check; warn that outcome is unanchored to strategy |
| AC wants to define multiple outcomes at once | Define one at a time; suggest running `/acit:outcome` sequentially for each |
| Outcome duplicates an existing one in `.acit/outcomes/` | Surface the existing outcome; ask AC: "Revise existing or create new?" |
| AC gives a pure output ("build a landing page") | Guide toward outcome framing: "What change should the landing page produce?" |
| Metric has no current baseline | Recommend establishing baseline first or using a proxy; set discovery milestone |
| Conflicting strategic priorities apply | Present both priorities and the tension to AC; let them resolve which takes precedence |
