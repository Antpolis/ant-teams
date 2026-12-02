# Delivery Decisions Playbook

These rules are a supporting reference for `playbook-development-flow`, used within an explicitly activated managed development workflow. The orchestrator owns coordination; specialists keep their assigned responsibilities.

Use this reference whenever managed development encounters a suspected blocker or needs to decide whether work can move forward, return for rework, be deferred, be blocked, approved, or escalated.

This skill defines the approval model for the multi-agent delivery loop. It helps prevent premature completion, unclear review ownership, and endless rework without decision.

Apply `principle-review-by-impact` when evaluating findings, `principle-break-unproductive-loops` when progress stalls, and `principle-defer-only-when-safe` when considering a deferral. Apply `principle-outcome-oriented-execution` to keep safe independent work moving, `principle-blocker-resolution` when investigating blockers, and `principle-concise-actionable-communication` to blocker/escalation messages. These principles guide judgment; the gates and records below remain in force.

## Investigate A Suspected Blocker

Before treating a reported obstacle as a stopper or founder escalation:

1. Tie it to the affected task and acceptance condition. Record what failed or is unavailable, environment, impact, and evidence; separate facts from assumptions.
2. Check the task/spec, repository guidance, GitHub history, and prior handoffs. Route technical uncertainty to tech-lead and product/scope ambiguity to strategist.
3. Explore proportionate safe alternatives: test-mode services, mocks, fixtures, seeded test accounts, controlled test clocks/data, narrower verification, or an external dependency. Record feasibility, risk, owner, and what evidence would prove success. Do not mutate production data or bypass controls to simulate tests.
4. Ask reviewer for focused independent investigation when useful to determine whether the acceptance condition is genuinely blocked, whether a safe substitute is adequate, or what verification would resolve uncertainty. This investigation does not waive the normal review gate.
5. Apply `principle-outcome-oriented-execution`: inspect the ordered queue and continue the next independently executable in-scope task. If none can proceed, state the concrete dependency or gate preventing each candidate.
6. Record the blocker, attempted and untested options, owner, next check, and exit condition in the canonical GitHub record. Distinguish internal investigation, external dependency, and founder decision; use workflow states only according to `state-transitions`.

If evidence or access is unavailable, assign the smallest safe investigation with an owner and next decision/check point rather than inventing a workaround or prematurely escalating.

## Approval Gates

Treat these as the minimum workflow approvals:

1. Product direction approved by founder
2. Technical direction approved by tech-lead
3. Implementation reviewed by reviewer — no blocking correctness, security, scope, documented architecture, or material maintenance findings remain; simplicity, separation, and placement assessed with evidence
4. Lightweight smoke verification accepted by reviewer
5. Reviewer posts an explicit approval comment on the PR stating the issue is clear with no blockers, then moves the issue to `Ready to Merge`

The builder does not self-approve final readiness. The issue does not move to `Done` until the PR is merged; `Ready to Merge` is the state between reviewer approval and confirmed merge.

## Rework Loop Rules

- A reviewer finding sends the issue back to builder.
- Rework should stay within approved scope unless the founder or tech-lead expands it.
- Repeated findings of the same kind are a signal that the spec, task, or guardrails are weak.
- If the loop stops producing meaningful progress, escalate instead of forcing more churn.
- Track each review-development loop in PR comments or review threads; summarize material state changes in the GitHub issue.
- Do not exceed 8 review-development loops before forcing an escalation decision.

## Escalation Restraint Rules

- Exhaust the next safe internal role delegation before escalating to the founder.
- Do not escalate just because the current role is uncertain; route to `strategist` for product ambiguity or `tech-lead` for technical ambiguity first.
- Do not escalate a question that is already answerable from the spec, issue, PR, repository docs, or role memory.
- Do not escalate merely to ask the founder to restate something that can be summarized as a concrete decision request by the agents.
- If escalation is still needed, make it narrow: ask for the smallest decision that unblocks progress.

## Escalation Payload Rules

Every escalation note must include:

- current state and owning role
- what was attempted internally
- what evidence was checked
- why internal delegation is no longer sufficient
- the exact decision needed
- the next step after that decision

## Loop Breaker Rules

When review loops reach 8 attempts, or the same architecture problem keeps repeating, treat it as a loop-breaker condition.

The approving role handling the loop-breaker decision should review:

- spec
- GitHub issue
- PR review discussion
- GitHub collaboration record
- architect memory
- relevant ADR, GOV, and ARCH docs
- current code direction

Record the loop-breaker decision and reasoning in the PR conversation, with a concise GitHub issue-comment summary so the next role can continue without chat context. Link Obsidian only if an exceptional decision requires a durable ADR, GOV, architecture, or runbook update.

Possible loop-breaker decisions:

- return to development with clarified guardrails
- create blocker for human input
- create defer task
- require spec, issue, or doc update
- approve with constraints

## Escalate To Strategist

Use when:

- the user value is unclear
- the issue should be split or scope-cut
- acceptance criteria do not represent the intended product outcome
- an issue needs product, scope, or success-criteria clarification before it can safely continue (resolve in GitHub issue comments; do not move it to `Need attentions`, which is founder-only)

When escalating to `strategist`, prefer a concrete question such as scope cut, success criteria fix, acceptance rewrite, or product tradeoff choice instead of a generic "please review." Strategist records the resolution, evidence, and next action in the GitHub issue, and updates the Obsidian SPEC only when it changes durable product intent.

## Escalate To Tech-Lead

Use when:

- architecture guidance is missing or conflicting
- the implementation path is riskier than expected
- the reviewer keeps finding the same structural problem
- the task needs to be re-sequenced or decomposed
- 8 review loops have been reached and a technical decision is required
- an issue needs technical clarification or guardrail correction before it can safely continue (resolve in GitHub issue comments; do not move it to `Need attentions`, which is founder-only)

When escalating to `tech-lead`, include the current implementation direction, reviewer findings if any, and the smallest technical decision needed to continue safely. Tech-lead records the resolution, guardrail, and next action in the GitHub issue, and updates ARCH, ADR, GOV, or runbook documentation only when the outcome is durable.

## Founder Escalation Preflight

Run this preflight immediately before requesting founder action for a managed-development blocker. It does not gate ordinary founder collaboration during shaping or planning.

1. Re-read the triggering issue/task and linked PR or spec, relevant durable project docs, GitHub discussion/handoffs, and relevant role memory.
2. Record the internal steps already tried. Identify whether the blocker is within team control, external, or undetermined; distinguish observed evidence from assumptions.
3. Investigate safe options and workarounds, including feasibility, risks, ownership, scope impact, and verification. Do not claim an untested option works or suggest production mutation to simulate test conditions.
4. Check for a safe remaining role action. Obtain tech-lead input on technical feasibility/workarounds and strategist input on product impact/scope. Ask reviewer for focused investigation when useful. Record results; do not claim a consultation that did not happen.
5. Confirm the founder has authority and practical ability to perform the requested action. Do not ask the founder to guarantee a third-party outcome.
6. Prepare an unblock plan with ordered actions and owners, dependencies, exit evidence, progress check, and fallback or next decision point.
7. Record the evidence and exact founder request in the canonical GitHub issue/PR record.

If a safe internal step remains, take or assign it instead of escalating. If the resolution is unknown, request a bounded investigation and name its owner and next decision point.

## Escalate To Founder

Use when:

- tradeoffs affect product direction
- time, cost, or quality goals conflict
- access, permission, or destructive action requires explicit human approval
- a blocker cannot be resolved safely by agents alone

Complete the [Founder Escalation Preflight](#founder-escalation-preflight) before escalating from managed delivery.
Apply `principle-blocker-resolution`: a blocker category such as missing credentials or access does not alone prove the founder must act. The orchestrator must confirm no safe role invocation or compliant alternative remains. A strategist-originated request must be a genuine product, scope, prioritization, or business decision.
Do not escalate if the answer is recoverable from repository evidence or another safe internal delegation step remains.
Do not treat this as a gate on normal founder collaboration during shaping or planning.

## Defer Instead Of Thrash

Create a defer decision when:

- the current task can ship safely without the deferred improvement
- the remaining issue is real but not worth blocking the current value
- the follow-up condition and risk are clearly recorded

Prefer defer over repeated low-yield review loops when the remaining gap is understood, bounded, and safe to separate from the current deliverable.

## Required Blocker Note

Every blocker should say:

- what is blocked
- why it is blocked
- who must decide or act
- what the smallest unblocking step is
- what options were attempted or remain unverified
- the evidence or condition that will clear the blocker
- who owns the next action and when it will be checked

## Need Attentions Rule

`Need attentions` is a founder-only decision state. An issue may enter it only after strategist and tech-lead review have both been attempted and neither role can resolve the question internally.

Before moving an issue to `Need attentions`:

- confirm strategist review was attempted and could not resolve the question
- confirm tech-lead review was attempted and could not resolve the question
- confirm the remaining question is a real founder decision: product direction, prioritization, approval, credentials, or a tradeoff agents cannot safely make
- record the full reasoning and what was already attempted in a founder-addressed GitHub issue comment; link relevant PR discussion when applicable
- complete the Founder Escalation Preflight above to confirm internal paths are exhausted
- leave the comment with the exact decision needed and the smallest unblocking answer

After the founder decision is recorded:

- move the issue to the appropriate Progressing status (`Ready` or `In Progress`) subject to its entry conditions; review-stage work must satisfy review entry conditions again before returning to review
- move the issue to `Blocked` instead when the founder decision depends on an external condition outside anyone's control

Internal strategist or tech-lead questions must not use `Need attentions`. Resolve them in GitHub issue comments while the issue stays in its current state, and return it to `Ready` once the next executable step is clear.

## Usage Guidance

- Use this skill when deciding whether work is approved, rework, blocked, deferred, or escalated.
- Use this skill when defining approval gates in prompts, issue templates, or workflow docs.
- Use this reference with `playbook-development-flow/references/state-transitions.md` so approval decisions map cleanly to board movement.
