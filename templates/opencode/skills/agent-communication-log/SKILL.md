---
name: agent-communication-log
description: Use only for exceptional architecture decisions, blockers, loop-breakers, founder escalations, or other durable collaboration records that cannot be kept in GitHub and project-folder docs. Routine task communication stays in GitHub.
---

# Agent Communication Log

Use this skill only when routine GitHub issue/PR communication and project-folder documentation are insufficient.

## Canonical record boundary

Obsidian stores curated durable knowledge: specs, architecture references, ADRs, governance, runbooks, and exceptional decisions or lessons that remain useful beyond a task. It is not the routine collaboration record.

The Collaboration Record is the GitHub issue, linked pull request, and GitHub Project `Workflow State`. GitHub issue and PR comments carry routine discussion, handoffs, status, blockers, review findings, approvals, and closure.

GitHub Issues and PRs are the active collaboration record for:

- task discussion, ownership, and decisions;
- status, blockers, handoffs, and escalations;
- implementation evidence, review findings, and approval;
- closure, merge state, and workflow state.

The existing project folder is the curated durable knowledge base. Add or consolidate only durable context into its established spec, architecture, ADR, governance, runbook, or memory documentation. The one scoped exception is the local `session-context/` tier (GOV-001): the orchestrator-assigned per-root-session note carries in-flight cross-agent context for that session only; it is local working context, not a durable document and not a routine communication record.

## Exceptional records

Create or update an Obsidian document only when the final result is durable knowledge, such as:

- an architecture conflict or ADR-worthy decision;
- a founder product, priority, budget, security, or risk decision that guides future work;
- a reusable runtime prerequisite, verification method, integration constraint, or recurring failure pattern;
- a change to a spec, runbook, architecture reference, or governance policy;
- a reusable cross-project lesson or accepted tradeoff.

A loop-breaker, founder escalation, or hard blocker remains actionable in GitHub; document it in Obsidian only when its resolved outcome meets this durable-knowledge threshold. Do not create an event file for every delegation, handoff, review loop, ordinary status update, or no-op memory update.

## Location

When a direct documentation command needs the configured project path, read `ANT_TEAM_DOCS_PROJECT_PATH` from the `Project Configuration` table in `AGENTS.md`, then pass it as a command environment variable. Do not create an env file to expand it. Store qualifying durable documentation in the existing project folder using its established naming and template conventions. Do not create a per-task communication-event mirror or Obsidian issue vault; the scoped exception is the orchestrator-assigned local `$ANT_TEAM_DOCS_PROJECT_PATH/session-context/<session_id>.md` note (GOV-001), which is a session-scoped context tier, never committed to the durable documentation repo, and never authoritative for Workflow State, PR approval, merge, task ownership, blockers, or closure.


## Routine GitHub handoff format

Routine handoffs do not create Obsidian event files. For issue-backed managed work, record one concise GitHub issue or PR comment at each meaningful role boundary or state change. For ad hoc assistance with no issue/PR, do not create GitHub artifacts solely to record a delegation; the runtime brief and returned response carry that coordination, with the root session note preserving cross-agent context when applicable.

```md
## Delegation — <source> → <target>

**State:** <Workflow State or Not applicable — ad hoc>
**GitHub issue:** <URL or none — ad hoc work>
**PR:** <URL or none>
**Session context:** $ANT_TEAM_DOCS_PROJECT_PATH/session-context/<session_id>.md  (session_id: <session_id>; orchestrator omits this line only when no session note exists)
**Task outcome:** <one sentence>
**Why this role:** <decision or action owned by target>

**Authoritative context:**
- SPEC: <URL or none>
- ARCH / ADR / GOV / runbook: <exact applicable URLs or Not applicable — reason>
- GitHub evidence: <direct links to relevant issue comments, PR threads, checks, or none>
- Ad hoc source: <user request/conversation decision or Not applicable>

**Upstream context:** <source role, actionable findings, accepted decisions and rationale, exact handoff link>
**User direction:** <relevant confirmations or corrections, or none>
**Open questions:** <decision, owner, blocking status, or none>
**Constraints / open risk:** <none or specific risk>
**Expected action:** <exact action and owner>
**Expected record:** <issue comment, PR description/review thread, state change, durable-doc update if required, or runtime response — ad hoc>
```

Use the issue for task-level ownership, scope, blockers, decision clarifications, and state changes. Use the PR description for the builder-to-reviewer implementation handoff and PR comments/review threads for code-specific review and rework.

Send the target a detailed-but-concise, communication-specific runtime brief using `playbook-development-flow/references/context-relay.md`. Relay upstream findings, accepted decisions and rationale, relevant founder confirmations/corrections, unresolved questions, and execution constraints alongside exact source and handoff links. For reviewer, tech-lead, or founder findings, link the exact comment/thread and state its implication; identify superseded guidance. Link full documents rather than copying transcripts, but do not omit the actionable summary. For issue-backed work, GitHub is the durable operational record and Ant must also deliver the relevant context in the actual invocation. For ad hoc work, the user request and relevant conversation decisions are the task context; do not fabricate a GitHub handoff or create an issue only to support delegation.
For the strategist-to-tech-lead planning handoff, record the canonical SPEC URL, whether the SPEC is ready for planning, any open decision with its owner and blocking status, evidence, and the exact next action. For the tech-lead-to-builder handoff, the issue's `Durable Context` section is the canonical documentation handoff; do not duplicate the linked documents in comments.

## Role memory

Role memory is event-triggered, not task-triggered. Add a concise entry only when an event produces a reusable lesson, recurring constraint, or cross-task tradeoff. Do not create `No new durable memory` or other no-op entries; task-local details remain in the Collaboration Record.
