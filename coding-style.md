# Write and explain code

Match the repository's naming, formatting and dependency choices. Keep each change local. Reuse existing validators, UI components and events. Check imports, types and callers together.

Before adding a handler, search for existing registrations. Edit the existing path when it already performs the action. Split a function when a distinct rule can be named and tested separately. Avoid unrelated cleanup.

- Explain a term by its meaning in the shown expression, then its effect. For `inputRef.current?.click()`, `current` holds the linked element. The click runs only if it exists.
- For “여기?”, answer whether the location is correct first. Quote a stable nearby line. Use line numbers only when verified.
- For a replacement, name both boundaries. Show one complete, pasteable replacement with necessary imports. Keep prose outside the code fence.
- For “한 줄씩”, follow execution order. For “간단하게”, give one or two sentences.
- Comment non-obvious reasons, constraints and edge cases in Korean. Avoid repeating the syntax.

## Example guided step

If `saving` already exists, locate `<button type="submit">` in the form component. Replace only that opening tag with `<button type="submit" disabled={saving}>`. Check that a pending save disables the button and a failed save enables it again.
