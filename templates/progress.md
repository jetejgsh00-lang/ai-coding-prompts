# [Project] checkpoint

Keep one current checkpoint. Use relative paths and redact private data. Replace outdated details instead of appending chat history.

- Goal [observable outcome and behavior to preserve]
- Mode [guide or implement, including any temporary handoff]
- Position [current step, file and searchable code anchor]
- Baseline [branch and short commit if available, uncommitted changes]
- Completed [last finished change]
- Verified [who checked, command or action, result]
- Unverified [pending check, blocker or exact error without secrets]
- Next [one action and its expected result]

## Resume prompt

Read Mode, Position and Next above. Compare the checkpoint with the actual code and local changes. Skip completed work, resolve mismatches and resume at the first unfinished step. If files are unavailable, request only the relevant excerpt. Reply in Korean.
