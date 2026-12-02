# sync-spec

This procedure runs only when the user explicitly requests /sync-spec or its managed workflow. Ant Agent is the coordinator. Loading or discussing this reference does not start the procedure.

Sync the provided local specs and plans into GitHub and complete the handoff flow end-to-end for: $ARGUMENTS

Before interpreting workflow metadata terms, use the agentic-flow-terms skill as the canonical glossary for development loop, review loop, loop-breaker, stopper, hard blocker, defer task, communication log, role memory, approval gate, task branch, and production base branch.

Flow:
1. Read all local spec files, plans, or planning inputs provided in `$ARGUMENTS`.
2. For each spec or plan, sync it into GitHub as the correct execution structure.
3. Confirm the canonical Obsidian SPEC is stable, has a normal URL that GitHub can link to, and lists every open decision with owner and blocking status. Record the strategist-to-tech-lead planning handoff in GitHub.
4. Ant delegates tech-lead to create or update the GitHub milestone for the spec only when no planning-blocking decision remains open.
5. Tech-lead creates all required GitHub task issues under that milestone.
6. Ensure each task has the correct title, bounded scope, non-goals, dependencies, acceptance criteria, verification, current responsible role, and `Durable Context` with exact URLs to the canonical SPEC and applicable ARCH, ADR, GOV, and runbook notes.

   Apply `how-to-create-task` when splitting or sequencing: minimize and justify hard dependencies, identify parallel-safe work and external workarounds, and plan final integrated CI rather than CI prerequisites between issues.
7. Assume issue-to-project linking is automatic in this repository workflow. Do not manually link an issue unless auto-linking failed or the user explicitly asks for manual linking.
8. Update task status on the GitHub Project item itself, using the canonical `Workflow State` field. Do not treat issue body text as the source of task status.
9. If the spec already exists in GitHub, reconcile instead of duplicating.
10. If tasks already exist, tech-lead reconciles titles, descriptions, milestone linkage, and project statuses instead of recreating them blindly.
11. Use the repository workflow conventions, GitHub workflow skills, and the GitHub wrapper/scripts where applicable. Invoke centralized helpers directly because they load read the `Project Configuration` table in `AGENTS.md`; pass values explicitly to direct commands. Pass values explicitly to direct commands.
12. Tech-lead owns milestone and execution-issue creation and modification. Ant coordinates the pass; strategist resolves product-facing ambiguity.
13. Use strategist review for product-facing corrections to spec wording or task meaning.
14. Continue until every provided spec or plan has been fully synced into GitHub and its task set is in a handoff-ready state.

Rules:
- This is a handoff process, not just a documentation pass.
- Do not stop at comments or recommendations alone.
- Set a task to `Ready` only when it has all builder-ready fields and exact Durable Context URLs, and no unresolved decision blocks scope, acceptance criteria, architecture, dependency, security, or verification.
- If a task is not ready, set its `Workflow State` to `Backlog`, `Need attentions`, or `Blocked` as appropriate, and record the actionable reason in a GitHub issue comment. Update Obsidian only when the outcome changes durable product, architecture, governance, or runbook knowledge.
- `Workflow State` must be updated on the GitHub Project item, not only described in the issue body.
- If milestone, issue, or board data is missing, use repo GitHub config and workflow tools to infer or create the right structure.
- Do not start implementation.

Required outcome for each provided spec or plan:
1. GitHub milestone exists and is correctly titled.
2. All related task issues exist with proper titles and descriptions.
3. Each issue is linked to the milestone.
4. Each task has the correct `Workflow State` set on the GitHub Project board.
5. At least one next actionable handoff is explicit where execution can proceed.
6. A summary is provided showing:
   - spec or plan synced
   - milestone created or updated
   - tasks created or updated
   - `Workflow State` values updated
   - blockers or backlog items if any
   - next recommended command, usually `do-tasks <issue>` once execution is explicitly requested
