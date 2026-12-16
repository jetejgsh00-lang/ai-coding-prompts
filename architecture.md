# Design a feature

Start with one user action and its visible result. Map the existing path through UI, state, API, storage and external services. Skip layers the action never touches.

1. Name the source of truth and who may read or change it.
2. Define the smallest contract. Give one input, one successful result and one failure the UI must handle.
3. Reuse existing modules. List each changed file and its responsibility. Add an abstraction only for a concrete boundary or repeated behavior.
4. Build one complete path first. Defer independent features and cosmetic variants.
5. If two designs are viable, compare the same criteria for both. Include migration cost, failure recovery and maintenance. Recommend one.

## Example

For a note editor with a desktop widget, first save one note and reopen it under the same account. Decide whether local storage or the server owns the latest version before adding sync. Define what happens when two devices edit offline.

Return the data flow, build order, first check and one unresolved decision if needed. Use templates/structure.md for a requested written plan.
