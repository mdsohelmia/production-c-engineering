# Production C Engineering Skill

Universal, reusable Agent Skill for production-grade C engineering.

## Contents

- `SKILL.md`: primary instructions and task routing.
- `references/`: focused engineering guidance loaded as needed.
- `scripts/`: optional helpers for formatting, CMake builds, sanitizers, and checking single files.
- `assets/`: starter clang-format and clang-tidy configurations.

## Install

Copy the `production-c-engineering` directory into the skills directory supported by your agent.

The skill requires no specific application framework or hardware platform. Adapt compiler flags and scripts to the target environment.

## Validate

If `skills-ref` is installed:

    skills-ref validate ./production-c-engineering

The scripts are optional and assume Bash, CMake, CTest, and relevant tools are installed. Review them before use.

## Notes

- C17 is the default baseline.
- Project conventions and target constraints take precedence where appropriate.
- The scripts are starting points, not universal build-system requirements.
- This skill does not claim that running its checks guarantees defect-free software.
