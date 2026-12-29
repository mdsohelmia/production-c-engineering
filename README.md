# Production C Engineering Skill

[![skills.sh](https://skills.sh/b/mdsohelmia/production-c-engineering)](https://skills.sh/mdsohelmia/production-c-engineering)

Universal, reusable Agent Skill for production-grade C engineering.

## Contents

- `SKILL.md`: primary instructions and task routing.
- `references/`: focused engineering guidance loaded as needed.
- `scripts/`: optional helpers for formatting, CMake builds, sanitizers, and checking single files.
- `assets/`: starter clang-format and clang-tidy configurations.

## Install

### Quick install

With Node.js installed, this works for Claude Code, Cursor, Codex, and other supported agents:

```bash
npx skills add mdsohelmia/production-c-engineering
```

To update it later, run `npx skills update`.

### Claude Code with git

For all your projects:

```bash
git clone https://github.com/mdsohelmia/production-c-engineering.git ~/.claude/skills/production-c-engineering
```

For one project only, run this from the project's root:

```bash
git clone https://github.com/mdsohelmia/production-c-engineering.git .claude/skills/production-c-engineering
```

If the skill does not appear, restart Claude Code.

### Other agents

Clone the repository into the skills directory your agent supports. Keep the folder name `production-c-engineering`.

### Use

The skill loads automatically when you work on C code. In Claude Code, you can also run it directly:

```text
/production-c-engineering review src/parser.c
```

### Update a git install

```bash
git -C ~/.claude/skills/production-c-engineering pull
```

### Uninstall a git install

```bash
rm -rf ~/.claude/skills/production-c-engineering
```

### Script requirements

The scripts are optional. They need Bash and a C compiler, plus:

| Script | Also needs |
|---|---|
| `check-files.sh` | Clang for static analysis (skipped if missing) |
| `check-build.sh`, `run-sanitizers.sh` | CMake 3.20+ with CTest |
| `check-format.sh` | `clang-format` 14+ (no compiler needed) |

They have been tested on macOS, but not yet on Linux.

## Validate

If `skills-ref` is installed:

    skills-ref validate ./production-c-engineering

## Notes

- C17 is the default baseline.
- Project conventions and target constraints take precedence where appropriate.
- The scripts are starting points, not universal build-system requirements.
- This skill does not claim that running its checks guarantees defect-free software.
