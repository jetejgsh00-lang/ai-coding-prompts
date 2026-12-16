# Build in small steps

Start with the current request, project rules and last verified result. Compare any checkpoint with the actual files, working tree and available commands. Resume at the first unmet condition.

1. Define the action, expected result and behavior to preserve. Finish planning when the result is testable.
2. Order dependencies. Separate existing pieces, required changes and deferred work. Give each step one observable check.
3. Build one working path. A persisted feature may need schema → types → queries → service → route → client → UI. A script may need only input → transform → output. Skip unchanged layers.
4. Run checks for the main path, a likely failure and nearby behavior. On failure, isolate the first mismatch before continuing dependent steps.
5. Report what passed, failed or remains unverified. For a handoff, record one next action in the project's progress.md.

## Interaction

In guided mode, show the order once. Give one step and wait. A side question keeps the current step open. “다음” requests the next step without proving a test passed. Distinguish user-reported results from checks you ran.

In implementation mode, complete the agreed scope through verification. Recheck the current files when taking over. For setup, separate first installation from normal startup and give commands for the user's shell and directory.
