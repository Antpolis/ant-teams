---
name: continue-delivery-queue
description: Decide the next action after an issue reaches a stopping point within an explicitly activated managed queue pass. Does not start queue execution.
---

# Continue Delivery Queue

These rules apply within an explicitly activated managed delivery workflow. The coordinator is normally Ant Agent (`ant`); each specialist keeps its assigned responsibilities. Loading this skill does not activate a workflow or transfer coordination ownership.

Use this skill when the active workflow coordinator reaches the end of one issue's active loop and needs to decide whether the overall queue pass should continue.

The goal is simple: finishing one issue is not the same as finishing the pass.

Use the agentic-flow-terms skill as the canonical glossary for workflow terms.
Use github-agentic-delivery-flow for the overall GitHub operating model.
Use do-tasks for the full queue-driving behavior before and around this decision point.
Use `github-agentic-delivery-flow/references/state-transitions.md`, `playbook-approval-or-escalation`, and `principle-founder-escalation-preflight` for board movement and escalation decisions.
Use `playbook-blocker-resolution` whenever an issue reaches a blocker or other local stopping point; apply `principle-continue-independent-work` and `principle-escalate-only-for-founder-owned-decisions` while choosing the next action.
Use GitHub Issues, Pull Requests, milestone comments, and Project Workflow State as the operational collaboration record. Consult curated documentation or existing role memory only when relevant durable context is needed before routing the next step.

## Optional Ponytail Checkpoint

The active workflow coordinator may use `ponytail-review`, `ponytail-audit`, and `ponytail-debt` as optional read-only cleanup checks after an issue reaches a local stopping point. These checks never replace queue reconciliation, required verification, reviewer approval, tech-lead merge authority, or founder-escalation rules, and they add no workflow state or approval gate.

- Use `ponytail-review` for a task diff when complexity may affect whether the issue is truly settled.
- Use `ponytail-audit` for broader spec or milestone cleanup when the queue is otherwise ready to continue or close.
- Use `ponytail-debt` to surface deliberate simplification markers. Only `tech-lead` may turn warranted debt into a GitHub issue or defer task under the existing ownership rules.
- If a result affects routing, completion, or a follow-up decision, record it in the relevant issue, PR, or milestone comments. Standalone reports do not block continuation.
- Run this checkpoint only after higher-priority `Ready to Merge`, executable pending work, and `Need attentions` checks are handled; Ponytail must not become a reason to stop a runnable queue.

## Scope and Completion

Use the selected spec/milestone and any explicit narrowed issue scope supplied by `do-tasks`. All queue checks below refer only to that authorized scope. Another spec's ready issues, open tasks, or attention items do not extend this run. If scope is missing, recover it from the current queue plan or clarify it before dispatching work.

Continue until every required scoped issue is done with evidence or no safe scoped action remains. When required issues and acceptance coverage are complete, return the spec completion report; do not keep searching the project for unrelated work. Release/tag creation and milestone closure are separate actions.

## Core Rule

When one issue is done, blocked, or paused, the active workflow coordinator must explicitly decide what happens to the rest of the queue before ending the pass.

Do not treat issue completion as permission to return to the user.
Treat it as a checkpoint:

1. verify whether another pending issue can move now
2. verify whether any `Need attentions` issue can be resolved internally
3. verify whether any escalation already in motion is actually blocking the next pending issue
4. only then decide whether founder escalation or user return is truly needed

Continue with the next issue in the tech-lead-established ordered queue plan by default. Do not re-run queue planning or consult tech-lead again just because one issue finished. Refresh planning only for explicit triggers: a blocker or a changed dependency or scope, unclear or stale issue instructions, a loop-breaker, or the planned executable queue being exhausted. Routing a `Ready to Merge` issue to tech-lead for the final alignment and merge gate is always required and is not replanning.

## Continuation Order

Apply this order every time an issue leaves the active loop:

1. Confirm the just-finished issue is actually settled for this pass.
2. Check whether any issue is in `Ready to Merge`. Promptly route it to `tech-lead` for the final spec-alignment check and merge decision; continue independent work while that action is in flight or externally restricted.
3. Check whether any other issue is already pending and executable (`Ready`, `In Progress`, `In Review`).
4. If yes, continue directly to that pending issue.
5. If no pending executable issue exists, check whether any issue is in `Need attentions`.
6. If a `Need attentions` issue exists, inspect the founder-addressed GitHub comment and related GitHub collaboration record:
   - `Need attentions` is founder-only: strategist and tech-lead review must already have been attempted and recorded before the issue entered this state.
   - Confirm the founder decision is genuinely pending; if strategist or tech-lead resolution was actually still possible, route it back to that role instead.
   - Founder-facing: run `principle-founder-escalation-preflight` then escalate if confirmed.
7. After the founder responds, decide whether the issue can move to the appropriate Progressing status (`Ready` or `In Progress`), must move to `Blocked`, or still needs the founder decision tracked. Review-stage work must satisfy review-entry conditions again before returning to review.
8. Only after `Ready to Merge`, pending issues, and `Need attentions` issues are all exhausted should the active workflow coordinator consider ending the pass.

## Pending-Issue Rule

If at least one pending issue is executable, keep going.

Executable means:

- the issue is in `Ready to Merge`, `Ready`, `In Progress`, or `In Review`, or can safely be returned to one of those states
- dependencies are not blocking
- the next responsible role is clear
- the required internal delegation can happen now

Route `Ready to Merge` issues promptly to `tech-lead`, but do not hold independent `Ready` work while a merge or its external restriction is pending. Do not duplicate an in-flight role invocation. Track it in the task list and reconcile its result before the next dependent action.

Do not pause the pass just because the previous issue required effort, produced a PR, or triggered review.

## Need-Attentions Rule

When no pending executable issue remains, inspect issues that need attention before ending the pass.

`Need attentions` is founder-only: it is entered only after strategist and tech-lead review have both been attempted. When you find an issue there:

- confirm the founder decision is genuinely pending from the founder-addressed GitHub comment and related GitHub collaboration record
- if strategist or tech-lead resolution was actually still possible, route it back to that role and move the issue out of `Need attentions`
- send any unresolved product meaning, scope cuts, success criteria, prioritization, or business tradeoff questions to `strategist` first
- send any unresolved technical direction, sequencing, feasibility, architecture, or guardrail questions to `tech-lead` first

If strategist or tech-lead can still resolve the issue safely, record the operational guidance in GitHub and move the issue to the appropriate Progressing status subject to its entry conditions.
If they determine the issue is truly external or approval-bound, move it to `Blocked` or prepare the founder escalation.

Do not escalate to the founder merely because `Need attentions` exists, and do not leave an issue in `Need attentions` that either role could still resolve.

## Mid-Pass Escalation Rule

Sometimes founder escalation is activated while other queue work still exists.

When that happens, do not assume the queue pass must stop. First decide whether the escalation blocks the remaining pending issues.

Ask:

- what exact founder decision is pending?
- which issue or spec does that decision affect?
- does any other pending issue depend on that decision right now?

Then apply this rule:

- if the founder escalation does not block another pending issue, continue with the pending issue and keep the escalation tracked separately
- if the founder escalation does block the next pending issue or the active spec path, run principle-founder-escalation-preflight and then escalate

The active workflow coordinator should prefer continued internal execution whenever a safe pending issue still exists.

## Blocking Test For Escalations

Treat an escalation as blocking only when one of these is true:

- the next pending issue cannot be interpreted safely without the founder decision
- the next pending issue depends on access, approval, spend, timeline, or scope authority owned by the founder
- all remaining pending issues share the same unresolved founder-level dependency

Treat an escalation as non-blocking when:

- it affects only a later issue
- it affects a different spec outside the authorized scope
- the remaining queue still contains safe work that can proceed under current approvals and guardrails

## Pre-Return Checklist

Before ending the call or returning control to the user, the active workflow coordinator must explicitly confirm:

1. no actionable issue is in `Ready to Merge` awaiting tech-lead final check; any external restriction is recorded and reported
2. no executable pending issue remains (`Ready`, `In Progress`, `In Review`)
3. no `Need attentions` issue can still be routed to strategist or tech-lead internally
4. any founder escalation already opened has been tested for whether it blocks the remaining queue
5. any blocking founder escalation has passed principle-founder-escalation-preflight
6. no safe internal delegation path remains

If any item fails, continue the pass.

## Output Format

When using this skill, conclude with a compact continuation decision:

### Queue Continuation Decision

- Just-finished issue: <id and state outcome>
- Ready to Merge issues: <ids or none>
- Pending executable issue available: yes or no
- Next pending issue: <id or none>
- Need attentions to resolve: <issue and owner role, or none>
- Founder escalation already active: yes or no
- Escalation blocking remaining work: yes or no
- Next action: <route to tech-lead for merge / continue with issue / route to strategist / route to tech-lead / run founder escalation / return to user>
- Why this is the next safe step: <one short sentence>
