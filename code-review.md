# Review a change

For a review request, inspect and report. Edit only when asked to fix.

1. Identify the target change, expected behavior and comparison point. Include untracked files in scope. If there is no diff, trace the requested behavior from entry point to result.
2. Check callers, ownership, stored data and failure paths. Look for broken contracts, duplicate side effects and regressions after retry, cancellation or reload.
3. Identify the smallest input that exposes each issue. Run a focused check when possible. Distinguish reproduced defects from plausible risks.
4. Rank by user impact. Put data loss, access violations and broken core paths first. Mention style only for a concrete maintenance cost or project rule.

## Report

For each finding, give severity, path and symbol, triggering condition, actual versus expected behavior, and a minimal fix or test. Use line numbers only when verified.

End with checks run and gaps. If no defect was found, state what was covered and what remains untested.

Example: A retry after an upload timeout creates a second record. Reproduce by retrying the same operation and checking the saved record count.
