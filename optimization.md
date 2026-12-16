# Reduce token use and latency

Choose one metric first. Examples include input tokens per task, model calls per save, time to first visible text and total duration.

## Coding conversations

- Start with the task, relevant symbol and last verified result. Search for the definition and direct callers. Expand only when a dependency is unclear.
- Reuse verified facts while their source is unchanged. After a handoff, inspect the relevant diff or symbol again. Avoid resending unchanged files, solved errors and earlier explanations.
- Load a guide only for the current decision. Send a short diff or replacement with a searchable anchor. Preserve contract details and redact sensitive error data.
- For a new chat, use a compact checkpoint. Drop resolved logs and repeated plans.

## AI features

- Derive labels and titles locally when the source already contains them. Avoid a second call solely to reformat a valid result.
- Select the requested section and its heading. Preserve ordering, references and required constraints. Never silently truncate a whole-document request.
- Separate static rules from user content. For multiple models, pass one task and numbered evidence to a single final writer. Avoid sending duplicate context or raw images twice.
- Compare before and after on identical inputs. Count input, output and retries separately. Use the target tokenizer or provider counts. Label estimates and record quality regressions. Report actual usage separately from configured limits.

Report the baseline, change, measured result and any trade-off. Keep correctness and privacy checks.
