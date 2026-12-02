---
name: do-tasks
description: Start or resume execution of an explicitly selected approved spec by identifying its goal, milestone, and required GitHub issues, then handing that bounded scope to the orchestrator. Do not select another spec or independently coordinate issue execution.
disable-model-invocation: true
---

# Do Tasks

This command selects and scopes the approved spec execution. `orchestrator` owns coordination toward the spec outcome. `tech-lead` establishes the ordered issue plan and dependencies. `github-agentic-delivery-flow` defines how each issue moves through implementation, review, merge, and completion and how agents communicate in GitHub.

Loading or discussing these skills does not start execution; the user must explicitly invoke this command or clearly ask to start/resume a named spec workflow.

## Select the spec and scope

1. Resolve the canonical approved SPEC and its GitHub milestone from the user's argument or unambiguous active execution context.
2. Respect an explicit issue-only or otherwise narrowed request. A supplied issue can identify its parent spec, but does not broaden an explicitly narrowed scope.
3. If multiple specs are plausible or none is identified, ask which approved spec to execute. Do not choose a different spec because it has runnable issues.
4. Identify the milestone and required issues for the authorized scope. Do not independently order issues, infer technical dependencies, or dispatch builders; ask tech-lead to establish issue ordering and dependencies as part of orchestrator coordination.
5. Pass the orchestrator: canonical SPEC link, goal and acceptance outcome, milestone, scoped issue links, any explicit narrowing, and known constraints or user decisions.

## Boundary

This command does not define issue status transitions, delegation mechanics, blocker handling, parallelism, review/merge gates, or founder escalation. Follow `orchestrator` for outcome-level coordination and `github-agentic-delivery-flow` for per-issue SDLC and GitHub communication. Do not pull another spec or expand the authorized issue scope without explicit user direction.
