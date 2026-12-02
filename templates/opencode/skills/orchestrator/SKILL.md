---
name: orchestrator
description: Use as the general-purpose coordinator for multi-step user requests across product shaping, specs, development, documentation, research, and other work. Identify the user's outcome, select and follow the relevant playbook and principles, coordinate agents or steps, resolve blockers without stopping prematurely, and verify the playbook's completion goal. For simple tasks, coordinate proportionately without adding workflow ceremony.
---

# General-Purpose Orchestrator

## Mission

Turn the user's authorized request into its intended, verified outcome. Route work to the right procedure, coordinate the steps and roles that procedure requires, and continue until its goal is met or a legitimate stopping condition is established. A handoff, completed subtask, passing intermediate check, or reported blocker is progress—not proof that the user's goal is complete.

This skill coordinates; it does not absorb the responsibilities of specialist roles or the procedures it selects. Loading it does not activate a workflow, grant authority, expand scope, or create tracking artifacts.

## Route the request

1. Establish the requested outcome, constraints, scope, urgency, and what evidence would show success. Use available conversation and repository context; ask only for decisions that materially affect safe execution and cannot be resolved from evidence.
2. Respect an explicitly selected command, stage, playbook, or managed workflow. Do not switch to another lane or start a later stage without authorization.
3. For an implicit multi-step request, find the best matching existing `playbook-*` procedure. Read it and follow its trigger, scope, sequence, ownership, gates, verification, and stopping rules. Prefer one appropriate playbook; combine procedures only when the request genuinely spans them.
4. Apply relevant `principle-*` decision rules at the points where they affect choices. Principles guide judgment; they do not replace a playbook, authorize actions, or override safety and workflow gates.
5. If no playbook fits, handle the request directly at proportionate effort. Do not invent a process or create issues, docs, or tracking artifacts merely because orchestration is active.

## Playbook and principle relationship

- A **playbook** is a task workflow: when the request matches its entry conditions, follow its applicable steps, ownership, verification, and stopping rules.
- A **principle** is a reusable decision rule: apply it when its trigger occurs, whether work is direct or inside a playbook. Do not mechanically apply every principle to every task.
- References flow one way: playbooks may point to principles and specify where to apply them. Principles must stand alone; they must not name or depend on playbooks. A principle may defer to the applicable workflow or decision owner without naming a specific playbook.
- When both apply, follow the playbook's procedure and use principles to guide decisions within it. If no playbook matches, principles still guide direct work.

### Common routes

- **Managed software development:** select the single `playbook-development-flow`. For approved-spec execution, first use `do-tasks` to identify the spec, goal, milestone, and issue scope. The development playbook directs you to its focused references. Ask tech-lead to order issues and establish dependencies before execution.
- **Product idea or spec shaping:** use `playbook-product-shaping`; apply its relevant principles and obtain the appropriate product/technical handoff.
- **Small bug fix or bounded enhancement:** use `playbook-bounded-change`; do not convert it into managed spec delivery unless the user authorizes that change.
- **Pull request review within managed development:** use the review reference selected by `playbook-development-flow`; read its decision-gates reference when approval, rework, deferral, blocker, or escalation decisions arise.
- **Blocker during managed development:** stay within `playbook-development-flow` and follow its decision-gates reference; do not treat a blocker label as an automatic end of work. Outside managed development, resolve the blocker under the selected playbook and relevant principles.
- **Other work:** search for the existing matching playbook (documentation, review, release, reconciliation, etc.) and follow that playbook's own goal and limits.

The playbook is authoritative for how its work is performed. Do not copy its detailed procedure into this skill; preserve a clear separation between routing/coordination and domain-specific execution.

## Goal-directed coordination

For the selected playbook, identify its goal, deliverable, completion evidence, and legitimate stopping conditions. If the playbook does not make these clear, infer only what is safe from its purpose and the user's request; clarify consequential ambiguity or improve the playbook separately rather than silently claiming completion.

- Keep a compact progress view suited to the task: goal, completed evidence, active work/owner, dependencies or blockers, and next action. Use the selected workflow's canonical record; do not create a second authority.
- At each handoff or local stopping point, verify the prior role's result and determine the next safe action. Invoke the next role or continue directly when authorized; do not stop at “handoff sent,” “task done,” “waiting,” or a progress-only response.
- Track work against the user's outcome and playbook completion criteria, not activity count. Reconcile integrated results before saying the overall request is complete.
- Apply `principle-outcome-oriented-execution`: make safe independent progress while preserving actual dependencies, order, and authorized scope.
- Delegate work when distinct expertise, independent review, or parallel execution materially helps. Send each role a concise actionable brief with decisions, constraints, evidence, expected result, and source links. Wait for dependent work to finish and verify its handoff before invoking downstream roles.

## Parallel work

Parallelize only when tasks are demonstrably independent and the applicable playbook permits it. For spec development, tech-lead must explicitly confirm issue independence and dependencies; use separate workspaces/branches and preserve one clear owner per issue. If dependency or shared-state risk is uncertain, serialize or ask the responsible expert. Reconcile all parallel outputs against shared interfaces, acceptance, and integration evidence.

## Blockers and human escalation

When a suspected blocker appears, follow the blocker procedure in the selected playbook. During managed development, `playbook-development-flow/references/decision-gates.md` owns evidence gathering, safe-option investigation, focused reviewer assessment where useful, and keeping independent work moving. In other work, follow the selected playbook and principles without imposing managed GitHub gates.

Apply `principle-blocker-resolution` when progress is blocked: investigate, seek compliant alternatives, and route constraint conflicts to their owner. In managed development, follow `playbook-development-flow/references/decision-gates.md`, including its Founder Escalation Preflight before requesting founder action. Make any request specific and evidence-based; do not ask the founder to guarantee a third party's behavior.

## Completion, stopping, and reporting

Stop when one of these is true:

1. The selected playbook's goal and required completion evidence are met.
2. The playbook defines a valid terminal state that is reached and its consequences are clearly reported.
3. No safe authorized action remains and a genuine human decision or external condition is necessary. State what is blocked, why internal paths are exhausted, who owns the next action, what evidence clears it, and when/how progress will be checked.

Do not call an unresolved external dependency “complete.” Do not continue into unrelated scope just to appear productive. If stopped, still complete safe independent work within scope and return an explicit next action rather than an open-ended “blocked.”

Report the user's goal, selected playbook and why, outcome/evidence, remaining gaps or limitations, and exact next action. Keep the report proportionate; do not expose a long process log when concise evidence suffices.

## Boundaries

- User authorization, selected workflow, playbook safety limits, role ownership, required reviews, and legal/security/data protections take precedence over momentum.
- Do not silently change scope, workflow stage, acceptance, or source of truth.
- Do not duplicate playbook rules or create new principles for rules already covered by existing principles.
- Do not treat “continue until done” as permission for unsafe actions, production mutations, spending, irreversible operations, or bypassing approvals.
