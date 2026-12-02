---
name: playbook-development-flow
description: "Use for explicitly authorized managed software development from an approved spec and GitHub issues. Guides issue execution through planning, implementation, review, decisions, blockers, queue continuation, merge, and verified completion. Read its focused references as needed; do not use it to start delivery when the user has not authorized that workflow."
---

# Managed Development Flow

## Goal and scope

Deliver the authorized software-development outcome represented by the selected spec and issue scope, with required implementation, verification, independent review, merge, and integrated acceptance evidence. Do not stop merely because one issue or agent reached a local stopping point.

This playbook applies only after the user explicitly invokes a delivery command or clearly asks to start/resume a named managed development workflow. It does not cover ordinary direct coding, product shaping, spec creation/sync, reconciliation, release closeout, or unrelated assistance.

## Required entry and roles

1. Use `do-tasks` to identify the approved canonical SPEC, milestone, goal/acceptance outcome, and authorized issue scope. Respect any explicitly narrowed request.
2. The orchestrator owns queue-wide goal progress, delegation, continuation, blocker handling, and final integrated completion.
3. Tech-lead establishes ordered issues, real dependencies, technical interpretation, guardrails, and which issues may safely run in parallel. Do not invent or override sequencing.
4. Builder implements; reviewer independently reviews and verifies; tech-lead performs the final alignment and merge gate. Strategist resolves product and scope meaning.
5. Read the relevant references below for mechanics. They are supporting material for this playbook, not separate workflow-selection skills.

## Outcome-driven procedure

1. Confirm the selected goal, scope, acceptance evidence, constraints, and required completion conditions. Compare issue coverage to the spec outcome; route missing task coverage to tech-lead and product ambiguity to strategist.
2. Reconcile live issue/PR state and obtain tech-lead's queue plan before dispatch.
3. Execute each issue using the lifecycle, role ownership, handoff, review, and merge rules in `references/delivery-model.md` and its focused references.
4. Parallelize only when tech-lead confirms independence and no conflicting shared state; use isolated workspaces and one builder owner per issue.
5. At every local stopping point, use `references/queue-continuation.md`: check merge-ready work, existing active work, and the next executable scoped issue. Continue independent work by default.
6. For blockers, approval, rework, deferral, loop-breaker, or escalation decisions, use `references/decision-gates.md`. Investigate safe alternatives and reviewer input where useful; escalate only when a founder-owned decision is evidenced.
7. For PR preparation and review loops, follow `references/pr-review.md`.
8. Reconcile all issue results against integrated spec acceptance. Do not equate an empty Ready queue, all PRs merged, or individual task completion with proof of the whole outcome.

## Completion and valid stopping

Complete only when every required scoped issue has its proper disposition and lifecycle evidence, all required PRs are merged or have an explicitly approved disposition, integrated acceptance/verification is satisfied, and no unresolved scope gap remains. Follow final-CI and repository merge requirements in the relevant references.

If safe scoped work remains, continue. If no safe action remains, record the exact dependency or founder-owned decision, evidence, owner, next check, exit condition, and fallback in the canonical GitHub record; report why internal work is exhausted. Do not silently switch scope or begin another workflow.

## Supporting references

- `references/delivery-model.md` — shared managed-delivery model, role ownership, artifact mapping, and workflow boundaries.
- `references/state-transitions.md` — canonical issue state transitions and evidence.
- `references/queue-continuation.md` — what to do when an issue reaches a local stopping point.
- `references/decision-gates.md` — blocker investigation, approvals, rework, deferral, and escalation.
- `references/pr-review.md` — PR preparation, reviewer responsibilities, and review loop.
- `references/orchestration.md` — detailed spec-queue coordination procedure.
- `references/context-relay.md` — session context and safe role-to-role handoff.
- `references/builder-delivery.md`, `references/reviewer-delivery.md`, `references/tech-lead-delivery.md`, `references/strategist-delivery.md`, `references/specialist-context.md` — role-specific guidance.
- `references/new-spec.md`, `references/sync-spec.md`, `references/sprint-clean.md` — adjacent stages only when explicitly requested; this playbook does not activate those stages.
