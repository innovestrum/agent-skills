---
name: create-a-repo
description: Activate when creating a repository in the InnoVestrum GitHub org, or when an InnoVestrum repo has no AGENTS.md or one that still points at shared standards instead of carrying them.
---

# create-a-repo

Every InnoVestrum repo carries the engineering standards **inside its own `AGENTS.md`**. Nothing outside the repo adds to them: no plugin hook, no link to another repo. A cloud session, a CI agent or a fresh machine sees only the repo, so a standard that lives elsewhere silently doesn't apply.

Sources in this folder:
- [`standards.md`](standards.md): the InnoVestrum engineering standards. Every repo, code or not.
- [`tech-repo.md`](tech-repo.md): the baseline `AGENTS.md` for a code repo, distilled from cruiso and keelboard.

## 1. Create

- Ask the owner: name, one-line purpose, public or private, stack. Private by default.
- `gh api orgs/innovestrum/repos -F private=true -f name=… -f description=… -F allow_merge_commit=false -F allow_rebase_merge=false -F delete_branch_on_merge=true`, then `PATCH repos/innovestrum/<name>` with `squash_merge_commit_title=PR_TITLE` and `squash_merge_commit_message=PR_BODY`, so the conventional PR title is what lands on `main`.
- Labels the harness uses: `needs-user`, `needs-triage`, `large-change`, `priority:now|next|later`. Branch protection, teams and Projects: [`github-admin-ops`](../github-admin-ops/SKILL.md).

## 2. Seed in one PR

- `AGENTS.md`: for a code repo, [`tech-repo.md`](tech-repo.md) with every `<placeholder>` filled and empty sections cut, then [`standards.md`](standards.md) pasted **verbatim** as its own section. For a docs or research repo: a short header (what the repo is, what wins on conflict) plus `standards.md`.
- `CLAUDE.md` containing one line, `@AGENTS.md`: Claude Code reads `CLAUDE.md`, Codex and the rest read `AGENTS.md`.
- `README.md` with a quickstart that runs, `LICENSE`, `.gitignore` (with `.claude/worktrees/`), `docs/decisions/0000-template.md`.
- CI with the seconds-fast format and lint job and the `pr-check` job from day one: gates added later find a backlog of violations.

## Gotchas

- **Paste, don't link.** A line like "global rules apply (see agent-skills)" is the failure this skill exists to stop. Adapt an idiom to the language where it doesn't fit (Rust: traits and generics for "inheritance and polymorphism"), never drop a rule.
- **Standards change here first,** in `standards.md`, then by a PR in each repo that carries them. Search the org for a distinctive line (`search/code` with `org:innovestrum`) to find every copy; a repo left behind is drift, not an exception.
- **Keep `AGENTS.md` under ~10,000 characters**: past that, Claude Code shows the model a path and a preview instead of the rules. Move a long project section to a skill or doc and leave the pointer.
- **Branch protection is paywalled on private repos** under the free plan, so "a red job blocks the merge" holds only through review. Say so in `AGENTS.md`; don't promise a block that doesn't exist.
- **Required checks accept names that have never reported.** Add one only after its workflow has run on `main`.
