# InnoVestrum Agent Skills

One plugin for Claude Code and Codex: a few field-tested skills, including [`create-a-repo`](skills/create-a-repo), which writes the InnoVestrum engineering standards into a new repo's own `AGENTS.md`.

The standards are no longer a shared layer that repos reference: each repo carries them, so a cloud session, CI agent or fresh machine sees them with nothing installed. Source copy: [`skills/create-a-repo/standards.md`](skills/create-a-repo/standards.md).

## Install

**Claude Code**

```bash
claude plugin marketplace add InnoVestrum/agent-skills
claude plugin install innovestrum-standards@innovestrum
```

**Codex**

```bash
codex plugin marketplace add InnoVestrum/agent-skills
```

Then `/plugins` → install **innovestrum-standards**. While the transition hook below exists, `/hooks` → review and trust it; an update that changes the hook script needs the trust again.

## Upgrading from the symlink installer

> TODO(v1-migration): delete this section once no machine still carries the `install.sh` / `install.ps1` links.

The old installer linked this repo into each tool's global paths. Remove those links before installing the plugin, or the standards load twice:

```bash
find ~/.agents/skills ~/.claude/commands ~/.claude/CLAUDE.md ~/.codex/AGENTS.md ~/.config/AGENTS.md ~/.config/agents/AGENTS.md ~/.codeium/windsurf/memories/global_rules.md -maxdepth 1 -type l -lname '*agent-skills*' -delete 2>/dev/null
```

Then delete the old clone, `~/.agents/agent-skills` by default. On Windows the same links sit under `%USERPROFILE%`.

## Update

| Tool | Command |
|---|---|
| Claude Code | `claude plugin update innovestrum-standards@innovestrum`, or turn on auto-update for the marketplace in `/plugin` |
| Codex | `codex plugin marketplace upgrade innovestrum` |

## What's inside

**Standards hook (transition).** A hook prints `standards.md` at `SessionStart` and `SubagentStart` for repos that don't carry the standards yet.

> TODO(standards-inline): delete this paragraph with the hook once cruiso, keelboard, keelson and innovestrum-infrastructure carry the standards in their own `AGENTS.md`.

**Skills**

| Skill | Use it when |
|---|---|
| [`create-a-repo`](skills/create-a-repo) | Creating a repo in the InnoVestrum org, or bootstrapping an `AGENTS.md`: the standards written in, plus a baseline for code repos distilled from cruiso and keelboard |
| [`research-an-idea`](skills/research-an-idea) | Researching an idea, market or open question before a decision: brief → parallel cited tracks → red team → synthesis |
| [`github-admin-ops`](skills/github-admin-ops) | A GitHub change needs `gh api` / `gh project` — org teams, branch protection, Projects v2 — and their gotchas |
| [`mark-deferred-work`](skills/mark-deferred-work) | Scope narrows mid-task and the follow-up needs a `TODO` marker with its why and re-visit trigger |
| [`refine-project-memory`](skills/refine-project-memory) | Auditing an agent's project memory: promote what still bites into canonical docs, delete the rest |

## Contributing

- A skill is `skills/<name>/SKILL.md`. Its `description` is the activation trigger; the body holds gaps, gotchas and pointers only (`AGENTS.md` § Documentation & authoring). Leave out what a competent agent already knows: every description costs tokens in every session.
- A standards change edits `skills/create-a-repo/standards.md` and the copy in this repo's `AGENTS.md` in one PR, then each repo that carries them by its own PR.
- `.claude-plugin/plugin.json` has no `version` on purpose, so installs track commits. Add one and every user stays on their cached copy until it changes.
- Keep `standards.md` short: it lands in every repo's `AGENTS.md`, and past 10,000 characters Claude Code hands the model a file path and a preview instead of the rules.
- Codex loads this repo through its Claude-compatible paths (`.claude-plugin/marketplace.json`, `.claude-plugin/plugin.json`), so there is one manifest to maintain, not two.
- Run `claude plugin validate .` before pushing; its "No version specified" warning is the point above, not a defect. To try a change without installing: `claude --plugin-dir .`

## License

[MIT](LICENSE)
