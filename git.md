# Work with Git

Match the requested action. Inspect the repository root, current branch, upstream and working tree first. Check the intended remote without printing embedded credentials.

- Review → inspect staged, unstaged and relevant untracked files. Keep user changes separate.
- Commit → stage only intended paths or hunks. Check the staged diff for secrets, generated files and unrelated changes. Run relevant checks and record the local commit ID.
- Push → confirm the requested destination, check divergence and push the intended branch. Verify the remote branch points to the expected commit.
- Update → fetch the requested remote and compare local and remote history. Prefer a fast-forward when possible. Report divergent commits or conflicting edits before choosing how to reconcile them.

A commit request covers local history. Publish only when requested. Never discard local work, rewrite shared history or force-push on an ambiguous instruction.

Report the branch, what changed, whether the result is local or remote, and any remaining work. Never call a failed push a successful upload.
