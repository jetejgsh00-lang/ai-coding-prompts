# Build in small steps

Resume from the last verified result. Check the working tree and existing scripts before suggesting changes.

1. Define the user action, expected outcome and scope. Turn the request into a pass/fail check.
2. List dependencies in order. Mark what exists, what changes and what can wait.
3. Build the smallest end-to-end path. For a persisted feature, a typical order is schema → data types → queries → service → route → client → UI. With MyBatis, match the mapper method to its XML statement. Skip unchanged layers.
4. Check the main path, one failure and one nearby behavior that should stay intact. Use project commands. Record what actually ran.
5. Give the result and next useful step. If interrupted, use templates/progress.md to capture the checkpoint.

In guided mode, show the order once, then give only the current step. When the user reports an error, resolve it before advancing. In implementation mode, carry the requested change through verification without stopping after each file.

For setup, separate first installation from normal startup. Name the working directory and use the user's shell.
