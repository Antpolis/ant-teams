---
name: init-project
description: "Initialize or re-initialize a repository's agent guidance and central documentation routing using this skill and available file/repository tools only. Explicitly invoke with /init-project; do not require or call an external initialization script."
argument-hint: Optionally specify a focus area, e.g. build commands, architecture, or conventions
disable-model-invocation: true
---

# Init Project

Bootstrap the current repository for agentic delivery work using this skill and
available file/repository tools. Do not call, require, or recreate an external
initialization script. Use native file tools for normal edits. Treat any
retired project configuration file as plain text; never execute or source it.

If the user passed a focus argument, prioritize that area during inspection and
tailoring. Do not start any other task in the argument.

## Workflow

### 1. Discuss intent before editing

Establish what the repository is for and confirm GitHub project configuration with
the founder. Use founder input and repository evidence; do not invent project facts
or remote IDs.

### 2. Inspect repository evidence

Explore the codebase for what makes an agent immediately productive here:

- build, test, and run commands (from manifests, CI, scripts — only what you actually find)
- architecture: source roots, component boundaries, deployment surface
- agent skill conventions, including how `playbook-*` workflows differ from `principle-*` decision rules
- project-specific conventions that differ from common practice
- known pitfalls or environment quirks
- existing documentation to link, not duplicate (`README.md`, `docs/**`,
  `CONTRIBUTING.md`, architecture or ADR notes)

Use repository browsing and file-reading tools. Treat existing config and docs as
text to inspect, not shell code to source or execute.

### 3. Migrate project configuration into `AGENTS.md`

`AGENTS.md` is the sole project configuration source. New initialization writes
configuration there; re-initialization migrates existing values from the retired
project configuration file and removes it only after the migration is written
and verified. Never create a replacement env file.

If a retired project configuration file exists, read it as plain text. Extract
only literal `ANT_TEAM_*` assignments; never source or execute the file.
Preserve verified values during migration. If the existing `AGENTS.md`
configuration table has a conflicting value, retain the existing AGENTS.md
value, report the conflict, and leave the old file for founder resolution.

In the `AGENTS.md` draft, add or update a `## Project Configuration` section with
a Markdown table containing every applicable key and its verified value:

| Key | Value |
| --- | --- |
| `ANT_TEAM_GITHUB_OWNER` | verified value or `Not configured` |
| `ANT_TEAM_GITHUB_OWNER_TYPE` | verified value or `Not configured` |
| `ANT_TEAM_GITHUB_REPO` | verified value or `Not configured` |
| `ANT_TEAM_GITHUB_PROJECT_NUMBER` | verified value or `Not configured` |
| `ANT_TEAM_GITHUB_PROJECT_ID` | verified value or `Not configured` |
| `ANT_TEAM_GITHUB_WORKFLOW_STATE_FIELD_ID` | verified value or `Not configured` |
| `ANT_TEAM_GITHUB_WORKFLOW_STATE_OPTION_OPEN_ID` | verified value or `Not configured` |
| `ANT_TEAM_GITHUB_WORKFLOW_STATE_OPTION_BACKLOG_ID` | verified value or `Not configured` |
| `ANT_TEAM_GITHUB_WORKFLOW_STATE_OPTION_NEED_ATTENTIONS_ID` | verified value or `Not configured` |
| `ANT_TEAM_GITHUB_WORKFLOW_STATE_OPTION_READY_ID` | verified value or `Not configured` |
| `ANT_TEAM_GITHUB_WORKFLOW_STATE_OPTION_IN_PROGRESS_ID` | verified value or `Not configured` |
| `ANT_TEAM_GITHUB_WORKFLOW_STATE_OPTION_IN_REVIEW_ID` | verified value or `Not configured` |
| `ANT_TEAM_GITHUB_WORKFLOW_STATE_OPTION_READY_TO_MERGE_ID` | verified value or `Not configured` |
| `ANT_TEAM_GITHUB_WORKFLOW_STATE_OPTION_BLOCKED_ID` | verified value or `Not configured` |
| `ANT_TEAM_GITHUB_WORKFLOW_STATE_OPTION_DONE_ID` | verified value or `Not configured` |
| `ANT_TEAM_WORKTREE_ROOT` | verified value or `Not configured` |
| `ANT_TEAM_DOCS_VAULT_PATH` | verified value or `Not configured` |
| `ANT_TEAM_DOCS_PROJECT_NAME` | verified value or `Not configured` |
| `ANT_TEAM_DOCS_REPOSITORY` | verified value or `Not configured` |
| `ANT_TEAM_DOCS_PROJECT_PATH` | verified value or `Not configured` |

- Keep variable names and values as plain text in the table; helpers parse this
  table as data, never execute it as shell code.
- Preserve verified values from the old config file and existing `AGENTS.md`.
  Mark unknown values `Not configured`; do not invent IDs or use plausible-looking
  fake values.
- Unless a founder-confirmed concrete path exists, resolve
  `ANT_TEAM_DOCS_PROJECT_PATH` as
  `<ANT_TEAM_DOCS_VAULT_PATH>/02-Architecture-Landscape/projects/<ANT_TEAM_DOCS_PROJECT_NAME>`.
- Ask the founder to verify GitHub owner, project number and IDs, worktree root,
  and documentation paths before writing uncertain values. Show the resolved
  documentation path.
- Do not include secrets. Centralized helpers read this table directly. Pass values
  explicitly to direct commands that need them.
- State in `AGENTS.md` that this table is the canonical project configuration
  and that the former env-file configuration is retired.
- Read back the section and verify every value against its source, unresolved
  placeholders, and that no secrets were added.
- After the `AGENTS.md` write succeeds, confirm every migrated key/value appears
  in its table, then delete the retired config file. If the write, verification,
  or founder approval fails, retain the old file and report migration as pending.

### 4. Draft and tailor `AGENTS.md` from evidence

Every factual claim you add or change must trace to repository evidence inspected in
step 2 or explicit founder input. Do not invent tooling, commands, or architecture
claims. If evidence for a section is absent, omit the unsupported claim and tell the
founder what remains unknown.

- **Preserve**: existing founder content stays unless it is demonstrably outdated.
- **Update**: correct outdated sections; remove duplication.
- **Link, don't embed**: link to existing documentation instead of copying it.
- **Concise and actionable**: every line should guide behavior; sections without
  content stay absent.
- **Explain skill use when applicable**: when this repository provides both
  `playbook-*` and `principle-*` skills, document that playbooks are workflows to
  follow when their task and entry conditions match, while principles are rules to
  apply when their trigger occurs during a workflow or direct work. State that
  playbooks may reference principles, but principles must not depend on or reference
  playbooks. Include this only when supported by the repository's canonical skill
  guidance; link to that guidance if it exists rather than duplicating extensive detail.
- **Use explicit definitions and descriptions**: state each skill type's purpose,
  trigger, and expected agent behavior in plain language:
  - A **playbook** describes an ordered workflow for a kind of task. Its description
    must say when to use it; when selected, follow its applicable steps, ownership,
    required gates, verification, and stopping conditions.
  - A **principle** describes a reusable decision rule for a situation that can occur
    during different tasks. Its description must say when it applies; when triggered,
    apply that rule at the relevant decision point without treating it as a complete
    workflow or blanket checklist.
  - Keep the dependency direction explicit: playbooks may reference applicable
    principles; principles must stand alone and must not name or depend on playbooks.
    Principles may defer to the applicable workflow, role, or decision owner without
    naming a playbook.
  Do not leave descriptions at vague labels such as “guidance” or “best practices.”
  Preserve the repository's canonical wording where available, and do not invent
  project-specific skill types or rules.

If both skill types exist, include this exact section unless equivalent guidance
already exists; update existing guidance rather than duplicating it:

```md
## Using Agent Skills

- **Playbooks (`playbook-*`) are workflows.** When a request matches a playbook's stated trigger, follow its applicable steps, ownership, required gates, verification, and stopping conditions.
- **Principles (`principle-*`) are decision rules.** Apply a principle when its stated trigger occurs, whether working directly or following a playbook. Apply only relevant principles; they are not task workflows or blanket checklists.
- **References flow one way:** playbooks may reference applicable principles; principles must stand alone and must not reference or depend on playbooks. A principle may defer to the applicable workflow, role, or decision owner without naming a playbook.
- If no playbook matches, handle the request directly and apply relevant principles.
```

Inspect whether `AGENTS.md` already exists:

- Preserve existing founder content unless it is demonstrably outdated.
- If absent, draft a concise baseline based only on inspected evidence. Add repository
  identity, project understanding, structure/architecture, verified commands,
  documentation routing, and the `Project Configuration` table only where supported.
- Treat adding the verified config table and migrating an existing legacy env file as
  a required focused migration, even when the rest of an existing AGENTS.md is preserved.
- Never delete or overwrite the legacy `agent.md`.
- Draft before writing. Use available file tools to make focused edits; do not use
  shell scripts or shell redirection to write files.

### 5. Confirm before substantial changes

Present the proposed `AGENTS.md` changes as a concrete draft (added/edited sections,
what is preserved, what is linked) and get founder confirmation before any substantial
overwrite or merge. If confirmation is declined, leave `AGENTS.md` unchanged and
report the declined change as an open item; never force the write.

### 6. Delegate durable vault documentation

After founder confirmation, invoke `project-initialization` to create or update the
durable Obsidian baseline (project overview, architecture baseline, document index)
from repository evidence. This skill never writes vault architecture docs itself;
create SPEC, ADR, and GOV notes only when their content is known.

## Re-runs

On re-run, inspect the current files first. If a retired project config file
remains, migrate its values into `AGENTS.md` before deleting it. Preserve the
configuration table and unrelated `AGENTS.md` content, and make no changes when
the migration is already complete. Continue with evidence gathering and tailoring
for the areas the founder wants improved.
