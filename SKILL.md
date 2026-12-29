---
name: production-c-engineering
description: Use when writing, reviewing, refactoring, debugging, testing, or optimizing C code (.c/.h files), including memory leaks, segfaults, use-after-free, buffer overflows, undefined behavior, data races, struct layout, sanitizer failures, and CMake builds for C projects.
license: MIT
compatibility: C17 baseline; adapt to C11, C23, embedded toolchains, operating systems, and project-specific constraints when required.
metadata:
  version: "1.1.0"
  language: "C"
  category: "software-engineering"
---


# Production C Engineering

Produce C that is correct, and show evidence for it. The value of this skill is in the checking: run the code, keep the tests, and report what was not verified.

## Before writing code

- Read the build system, tests, public headers, and nearby code. Project conventions and public interfaces take precedence over this skill.
- Identify the target platforms, compilers, and C standard. Default to C17 if the project does not say.
- Decide who owns each resource, how it shuts down, and what happens on each failure. Where an interface leaves behavior open, choose, and document the choice in the code.

## Verify by task

**Writing or changing code**

1. Build with strict warnings and run the static analyzer.
2. Write tests for boundaries, invalid input, allocation failure, and cleanup, not only the success path.
3. Run them under ASan and UBSan.
4. Leave the tests in the project, wired into its test runner. If it has none, put a test file next to the code and state the command that runs it. Delete only build output and scratch files.

**Parsing untrusted input:** also fuzz it, or compare it with an independent brute-force decoder on random input. Test truncation at every byte.

**Threads:** also run a stress test under TSan, including shutdown under load, concurrent shutdown, and blocked callers.

**Fixing a bug:** reproduce it first, then keep the reproducer as a regression test.

**Reviewing code**

1. Read the code, then compile it and run the analyzer, even when asked not to edit it. Work in a temporary directory.
2. Reproduce each serious finding with a small harness under the matching sanitizer.
3. Report line, severity, impact, and fix for each finding, marked "confirmed" (reproduced) or "from reading".
4. Check zero-length and negative sizes, and error paths, for every allocation and copy.

**Optimizing:** measure a baseline, profile, change one thing, and measure again with the same workload. Report both numbers.

## Scripts

Paths are relative to this skill's directory. Prefer the project's own build, test, and lint commands when they exist.

| When | Run |
|---|---|
| C files without CMake | `bash scripts/check-files.sh [--run] file.c...` |
| CMake project: build and test | `bash scripts/check-build.sh [source_dir] [build_dir]` |
| CMake project: memory errors and undefined behavior | `bash scripts/run-sanitizers.sh [source_dir] [build_dir]` |
| CMake project: data races | `bash scripts/run-sanitizers.sh --thread [source_dir] [build_dir]` |
| Formatting, without modifying files | `bash scripts/check-format.sh [root]` |

- `check-files.sh` runs strict warnings and the clang analyzer. `--run` also links the files into one program and runs it under ASan+UBSan, then TSan. Pass include paths and feature macros through `CFLAGS`.
- The CMake scripts need CMake 3.20+ and fail when no tests are registered.
- Leaks are checked on Linux only. Elsewhere, a pass says nothing about leaks; on macOS, use `leaks --atExit -- ./program`.
- Sanitizers abort on impossible allocation sizes. If a test requests one on purpose, set `allocator_may_return_null=1` in `ASAN_OPTIONS` and `TSAN_OPTIONS`.
- If a project has no lint configuration, offer `assets/clang-format` and `assets/clang-tidy` as `.clang-format` and `.clang-tidy`. Never overwrite existing ones.

## References

Load only what the task needs:

| Topic | File |
|---|---|
| Naming, types, headers | `references/coding-standards.md` |
| Ownership, allocation, arenas, DMA, NUMA | `references/memory-management.md` |
| Padding, cache lines, bitfields, wire formats | `references/struct-optimization.md` |
| Locks, atomics, reclamation, shutdown | `references/concurrency.md` |
| Threat model, input validation, hardening | `references/security.md` |
| Profiling and benchmarks | `references/performance.md` |
| Test types, sanitizers, debugging | `references/testing-debugging.md` |
| CMake, warnings, CI, cross-compilation | `references/build-systems.md` |
| Review checklist | `references/code-review.md` |

## Final report

End with:

- **Changed:** files, and behavior the caller needs to know about.
- **Verified:** the checks that ran and their results, including failures.
- **Not verified:** platforms, compilers, and checks that did not run.
- **Tests:** where they are and how to run them.

Never claim that a build, test, or benchmark passed unless it ran.
