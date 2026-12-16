# Diagnose before changing code

Start with the failing action, expected result and first relevant error. Reproduce safely. Separate observations from hypotheses.

1. Trace the failing value from its origin to its consumer. Find the first boundary where the actual value differs from the contract.
2. Test the cheapest explanation that distinguishes likely causes. If local evidence is insufficient, ask for the smallest redacted excerpt that could distinguish the causes.
3. When asked to fix, change the smallest responsible part. Retest the reported case and a neighboring success case. Add a regression test when feasible.

## Useful checks

- TypeScript → compare the inferred value with the declared prop or API type, including nullable fields.
- Java → compare interface, implementation and caller signatures. Check the first relevant cause in the exception chain.
- HTTP → compare method, path, payload type, response status and server event. A 502 alone cannot identify a bad key or exhausted quota.
- Editor → check selection, caret, focus, undo and scroll after the operation. Reload to verify persistence.
- SQL → inspect schema, joins, ownership and matching rows with a read-only query.

Give the confirmed cause or remaining uncertainty, the fix and the check. Stay in the user's current mode.
