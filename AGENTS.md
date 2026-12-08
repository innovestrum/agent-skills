# AGENTS.md — rules for AI agents working on agent-skills

The InnoVestrum plugin for Claude Code and Codex: shared skills, and the source copy of the engineering standards that every InnoVestrum repo pastes into its own `AGENTS.md` ([`create-a-repo`](skills/create-a-repo/SKILL.md)). If a rule here conflicts with anything else, this file wins.

- A skill is `skills/<name>/SKILL.md`. Its `description` is the activation trigger and costs tokens in every session; the body holds gaps, gotchas and pointers only.
- The standards' source is [`skills/create-a-repo/standards.md`](skills/create-a-repo/standards.md). A change to it updates the section below in the same PR, then reaches each repo by its own PR.
- `.claude-plugin/plugin.json` has no `version` on purpose, so installs track commits.
- Run `claude plugin validate .` before pushing; its "No version specified" warning is the point above, not a defect.

## Engineering standards

InnoVestrum's standards, the floor for every change. They are written into this file and apply as written here; nothing outside the repo adds to them. The repo's own rules follow them.

### Code quality
- Follow clean-code, DRY, SOLID, KISS, YAGNI, and GRASP practices
- Keep cyclomatic complexity, cognitive complexity, coupling, and depth of inheritance low
- Use code comments only to explain something non-obvious or tricky

### Architecture
- Prefer OOP with inheritance, composition, and polymorphism
- Apply dependency injection and inversion of control
- Design a project structure that is extensible but not overengineered
- Prefer modern libraries and frameworks

### Process
- Always ask before hardcoding a value to fix a bug or issue
- Keep README.md updated as the project evolves
- Tag every temporary doc passage or code workaround with `TODO(ref):` and its removal trigger — the TODO and what it guards must be removable in one cut when the trigger fires
- Before every push, run the linters and formatters that fail in seconds, on the changed files with CI's flags and config; heavy builds, test suites and renders stay in CI
- Send every fix known in a round (CI red, review findings, critic items) in one push, never one push per fix

### Cloud & infrastructure
- Follow 12-factor app and cloud-native principles
- Prefer Alpine-based images for containers

### Documentation & authoring
- Applies to skills, slash commands, AGENTS.md, READMEs, ADRs, project briefings
- Write only **gaps** (what's missing where the agent would expect it), **gotchas** (silent failures, paywalls, exit-code lies, auto-behaviors), and **pointers** (use X here, not Y)
- Cut anything a competent agent already knows: generic CLI/API syntax, flag enums, obvious patterns, restated rules from this file
- Read like a senior engineer's terse handover note, not a tutorial; aim short and re-cut after drafting

### Diagrams in Markdown
- **Default to Mermaid** in fenced ` ```mermaid ` blocks — renders natively on GitHub and adapts to dark themes.
- Use **PlantUML only for UML class / abstraction-layer views** Mermaid can't represent.
- **Never `skinparam backgroundColor transparent`** — invisible on dark themes. Use an explicit light fill + dark text colour.
- Hardcode fills only when colour carries meaning; pick values that survive both themes.
- **Style for readability, not decoration.** Apply a consistent palette across a doc set, give related diagrams the same look, and reserve colour for semantic groups (clusters, stages, terminals, decisions) — not every node.
