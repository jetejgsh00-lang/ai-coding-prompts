# Refactor without changing behavior

1. State the problem in the current code and the behavior to preserve. Include public signatures, output, side effects and error handling.
2. Locate direct callers and related tests. Capture the current behavior with a focused check before moving code.
3. Make one coherent change. Extract a function when it owns a clear rule. Merge repeated code only when both uses should change together.
4. Update references and run the same checks. Compare the diff with the original scope. Keep unrelated formatting, dependency upgrades and feature changes separate.
5. Before removing apparently unused code, check registration, configuration, reflection and generated references.

Example: Extract price validation shared by create and edit only after confirming both accept the same boundaries. Keep their different permissions at the call sites.

Report what became simpler, what stayed compatible and how you checked. Flag any behavior change for a separate decision.
