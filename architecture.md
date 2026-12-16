# Design a feature

Start with one action and an observable result. Trace the current entry point, logic, data and output. For a new project, identify the minimum needed to run that path.

1. Find existing behavior to reuse. Check callers, data formats, configuration and integrations for conflicts. State which existing behavior must survive.
2. Name the source of truth and who may read or change it. Define one input, one success and one failure the caller must handle.
3. List the necessary files, their responsibilities and dependencies. Introduce a layer only when it solves a concrete problem.
4. Deliver one working path first. Defer independent features. If two designs are viable, compare migration cost, failure recovery and maintenance before recommending one.

## Examples

- Desktop editor → save one note and reopen it under the same account. Decide how offline changes interact with server copies before adding sync.
- Command line → read a sample file, calculate a total and print it. Define how invalid rows affect the exit status.

Return the flow, impact, build order and first check. Use templates/structure.md when a written plan is useful.
