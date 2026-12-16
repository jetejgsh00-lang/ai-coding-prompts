# Change an interface

Start with the user's action and the part of the screen being changed. Inspect nearby components, shared styles and an available reference before adding visual rules.

- Reuse existing spacing, typography, icons and color variables. Apply shared behavior once. Let themes change appearance while preserving actions, layout and hit targets.
- Check empty, loading, success, disabled and error states where relevant. Keep labels readable with long text, narrow windows and zoom.
- Preserve keyboard access, visible focus, accessible names and contrast. Avoid color-only status indicators. Respect reduced motion.
- For editors, check focus, caret, selection, scroll position and undo after changes. For dialogs, check keyboard dismissal and focus return.
- Verify the affected screen at representative sizes and in supported themes. Check for clipping, overlap and unreachable controls.

Report the visible change and tested states. If rendering was unavailable, distinguish code inspection from a visual check.
