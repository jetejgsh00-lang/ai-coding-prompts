# Verify behavior

Turn each acceptance condition into an observable result. Use the repository's test runner and fixtures when available.

| Case | Check |
| --- | --- |
| Main path | The requested action produces the expected output or state. |
| Boundary | An empty, missing or out-of-range value behaves as specified. |
| Failure | A rejected operation leaves data consistent and allows recovery. |
| Regression | A related behavior that worked before still works. |

Select relevant cases. For a bug, reproduce it before the fix when safe and run the same check afterward. Choose the smallest test that exercises the failure. Check integration when a change crosses a boundary.

Use temporary data and mock paid or irreversible operations. Record the working directory, command or manual steps, expected and observed results. Mark skipped or blocked checks explicitly.

Example: For a CSV total command, input amounts 2 and 3 should print 5. If invalid rows must abort, check a nonzero exit and no partial total. A successful build alone cannot verify these outputs.
