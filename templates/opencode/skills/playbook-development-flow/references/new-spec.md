# new-spec

This procedure runs only when the user explicitly requests /new-spec or its managed workflow. Ant Agent is the coordinator. Loading or discussing this reference does not start the procedure.

Run the full collaborative spec-shaping and GitHub planning flow for: $ARGUMENTS

Before interpreting workflow metadata terms, use the agentic-flow-terms skill as the canonical glossary for development loop, review loop, loop-breaker, stopper, hard blocker, defer task, communication log, role memory, approval gate, task branch, and production base branch.

Role ownership — non-negotiable:
- Strategist owns the business sections of the spec and must produce them in enough depth that any future business question can be answered from the spec alone without re-interviewing the founder.
- Tech-lead owns the technical sections of the spec, the GitHub milestone, and every execution issue. No other role creates or modifies milestones or issues in normal flow.
- Ant Agent drives the loop, relays each completed upstream result under `context-relay.md`, and verifies each gate before the flow advances.

Flow:
1. Ant Agent creates or reuses the root conversation's single local session-context note under `$ANT_TEAM_DOCS_PROJECT_PATH/session-context/ctx-<uuid-v4>.md` before the first delegation, following `context-relay.md`. Record the founder brief there, maintain it through corrections and agent findings, and pass its exact ID/path plus relevant summary to every delegate. No issue or milestone is required for this context continuity. Ant Agent drives the full shaping loop from start to stop. Do not treat the founder's first prompt as a complete spec.
2. Start with understanding, not solution creation. Strategist reads the existing project folder and relevant repository/GitHub context, then summarizes the current state, founder problem, desired outcome, assumptions, and open questions. Do not propose an MVP, spec, milestone, or issue set yet.
3. Run centralized GitHub and worktree helpers directly; they read the Project Configuration table in `AGENTS.md`. If it is absent, pass needed values from the `Project Configuration` table in `AGENTS.md` as command environment variables or helper arguments. Read the project README, SPEC, ARCHITECTURE, and MEMORY files when present, then inspect relevant code, issues, PRs, and project state. Search by topic, feature name, domain terms, paths, module names, and synonyms. Do not rely on document numbering or event-file links.
4. Strategist discusses the understanding with the founder. Ask focused clarification questions. Challenge assumptions only after the current problem and desired outcome are clear. Do not create an MVP proposal prematurely.
5. After the founder confirms the problem framing, Ant reads strategist’s completed findings and sends tech-lead the confirmed problem/outcome, scope/non-goals, success criteria, product constraints, rationale, founder corrections, and unresolved questions with exact available sources. Do not assume shared history or require a SPEC that has not been written yet. Tech-lead pressure-tests the proposed direction before the spec is finalized: feasibility, architecture fit, integration points, sequencing, operational burden, technical tradeoffs, and risk. Tech-lead must identify gaps, not rubber-stamp the draft.

   During shaping, strategist and tech-lead should identify independently deliverable slices and minimize genuine hard dependencies without compromising safety or acceptance. Distinguish team-controlled prerequisites from external uncertainty and identify plausible workarounds. Plan focused verification per slice and full CI on the final integrated commit, not a CI prerequisite between tasks; follow `how-to-create-task` for dependency and CI planning.
6. Keep routine shaping discussion in the active GitHub issue or founder conversation. Consolidate only durable changes into the project-folder SPEC or ARCHITECTURE. Use the communication log only for exceptional decisions, blockers, or loop-breakers.
7. Ant relays technical findings and proposed product tradeoffs back to strategist when they affect the framing, then synthesizes the reconciled result back to the founder with:
   - problem statement and business value
   - recommended MVP scope and explicit non-goals
   - success metrics
   - notable product and technical tradeoffs
   - key gaps or unanswered questions
   - the suggested implementation direction
8. Get explicit founder confirmation or correction before proposing or writing the spec. If material ambiguity remains, keep collaborating. Do not draft prematurely.
9. Allocate a numeric-only SPEC identifier with `"$ANT_TEAM_SCRIPTS/gh_project_helper.sh" spec-next`. Use exactly the returned `SPEC-###` identifier in the milestone title, GitHub milestone, and subsequent spec document. Strategist writes the business sections of the spec. Tech-lead writes the technical sections. Use `documentation-standard` SPEC type.

   GATE — the spec is not implementation-ready and the flow must not advance to step 10 unless every section below is present and complete:

   Business sections (strategist-owned):
   - Problem statement: what problem this solves, for whom, and why it matters now
   - Business value: measurable or observable outcome for the founder or users if this succeeds
   - Success metrics: specific, observable, time-bounded where possible
   - Goals: what this spec is trying to achieve
   - Non-goals: what is explicitly out of scope and why
   - Stakeholders: who is affected, who must approve, who is the primary user
   - Constraints: time, budget, team size, dependencies, non-negotiable limits

   Technical sections (tech-lead-owned — each must be present or explicitly marked "not applicable" with a reason):
   - Functional requirements: what the system must do, written as specific behavioural statements
   - Technical requirements: performance, scalability, reliability, SLA/SLO targets
   - Data model changes: new or modified tables, fields, indexes, constraints, migrations, seed data
   - API changes: new or modified endpoints, request/response contracts, breaking changes, versioning
   - Security considerations: auth changes, data sensitivity, threat model notes, secrets handling
   - Integration points: external or internal services, queues, webhooks — contract and failure behaviour for each
   - Observability requirements: logging expectations, metrics to emit, alerting thresholds, tracing needs
   - Error handling: user-facing error surfaces, retry or fallback behaviour, failure modes
   - Testing strategy: what must be tested, who writes the tests, coverage expectations
   - Architecture notes: relevant decisions or guardrails from the central Obsidian project folder; any new ADR or ARCH doc needed
   - Acceptance criteria: conditions that prove the spec is fully delivered; each criterion must later be traceable to at least one issue
   - Rollout and rollback plan: phasing, feature flags, migration steps, rollback procedure, and who is responsible
   - Open decisions: each decision's owner, whether it blocks planning, and why any non-blocking decision may wait

   Record the strategist-to-tech-lead planning handoff as a GitHub issue or milestone comment with the canonical SPEC URL, decision status, evidence, and exact next action. Do not continue while a planning-blocking decision remains open.

10. Tech-lead creates the GitHub milestone and all execution issues using the `how-to-create-task` skill.

    GATE — no issue may be moved to `Ready` until all of the following are confirmed:
    - Milestone exists with description using the `how-to-create-task` milestone template
    - Every issue follows the `how-to-create-task` issue template including Why, `Durable Context`, Tech-Lead Guardrails, Definition of Done, and Sequence Position
    - Every issue's Durable Context has exact normal URLs to the canonical SPEC and each applicable ARCH, ADR, GOV, and runbook; non-applicable references have a reason
    - No unresolved decision blocks an issue's scope, acceptance criteria, architecture, dependency, security, or verification
    - Tech-lead has worked through the Required Task Types checklist — every type either has an issue or an explicit exclusion recorded in the milestone
    - Documentation tasks point to the central Obsidian project folder, and testing/QA execution tasks exist unless explicitly excluded with written justification
    - Tech-lead has sequenced all issues and recorded the full sequence in the milestone
    - Every spec acceptance criterion is covered by at least one issue
    - Every functional, technical, data model, API, security, observability, and error handling requirement from the spec is addressed by at least one issue
    - Strategist has confirmed the issue set maps to the spec's business value and acceptance criteria

    If any check fails, create the missing issues or record the gap in the milestone before marking anything Ready.

11. Move confirmed executable issues to `Ready`. Leave non-executable work in `Backlog` or `Blocked` with the exact reason recorded in the GitHub issue or milestone.
12. Confirm at least one builder-ready issue exists. If not, record why in GitHub and tell the founder exactly what is missing before stopping.
13. Recommend `do-tasks` only after GitHub is updated and at least one builder-ready issue exists.

Expected behavior:
- use `new-spec` as the single founder-facing command for idea shaping, spec finalization, and GitHub task setup
- strategist owns business sections; must be complete enough to answer future business questions without re-interviewing the founder
- tech-lead owns technical sections, the GitHub milestone, and every execution issue — no other role creates or modifies these in normal flow
- the spec quality gate in step 9 and the issue gate in step 10 are hard stops, not suggestions; the flow does not advance past either gate until both are fully satisfied
- founder collaboration is part of the normal flow, not an escalation
- do not write the final spec until gaps, tradeoffs, and a recommended direction have been surfaced back to the founder
- never treat “create an MVP” as sufficient understanding of an existing project
- use `documentation-standard` SPEC type for the spec document
- use `how-to-create-task` for all milestone and issue creation

Do not start implementation unless the founder explicitly switches into execution.
