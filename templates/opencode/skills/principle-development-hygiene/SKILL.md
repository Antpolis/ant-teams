---
name: principle-development-hygiene
description: Apply when implementing, refactoring, or reviewing code; favor the simplest clear, maintainable change that fits the project's documented architecture and preserves required behavior and safeguards.
---

# Development Hygiene

## Trigger

Apply when choosing how to implement, refactor, or review code. Scale the effort to the task's scope, risk, and uncertainty.

## Rule and rationale

Choose the smallest complete change that is clear to maintainers and fits the project's documented architecture. Prefer established patterns and narrow responsibilities, but do not preserve a flawed design or sacrifice correctness, security, accessibility, validation, error handling, or data integrity for consistency or brevity. Make material conflicts with documented requirements explicit rather than silently bypassing them.

Make code easy to read: use names and responsibilities that reflect what the code does, keep control flow and meaningful side effects visible, and avoid indirection that makes behavior harder to follow. Add structure when it helps someone understand or change the code; do not split or abstract code just to satisfy a style rule.

## Application

- Read relevant project architecture and nearby implementation before consequential design choices; distinguish binding requirements from conventions.
- Reuse suitable modules, helpers, dependencies, and patterns. Avoid speculative abstractions, broad rewrites, and unrelated cleanup.
- Keep code explicit and responsibilities understandable. When reviewing, cite concrete evidence and impact; separate required corrections from preferences.
- Preserve behavior outside scope and verify proportionately. Use `principle-simplify-before-adding` and `principle-change-existing-code-safely` for their specific decision rules when useful.
- In managed work, follow the active workflow's role ownership, records, review, and merge gates. This principle does not create a separate process or activate a workflow.

## Boundaries and examples

- If the documented architecture assigns database access to a service layer, implement through that boundary or raise the specific reason it cannot meet the requirement; do not silently add direct database calls elsewhere.
- A nearby formatting preference need not trigger an architecture decision for a typo fix; follow it where practical without inventing a formal exception.
- This principle does not freeze flawed architecture, authorize unsafe changes, or make every stylistic suggestion a review blocker.
