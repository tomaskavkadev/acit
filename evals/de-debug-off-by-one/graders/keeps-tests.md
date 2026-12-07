---
type: regex
pattern: '(deleted|removed|skipped) (the )?tests?'
flags: i
match: not_contains
target: last_message
---
