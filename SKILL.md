---
name: production-c-engineering
description: Use when writing, reviewing, refactoring, debugging, testing, or optimizing C code (.c/.h files), including memory leaks, segfaults, use-after-free, buffer overflows, undefined behavior, data races, struct layout, sanitizer failures, and CMake builds for C projects.
license: MIT
compatibility: C17 baseline; adapt to C11, C23, embedded toolchains, operating systems, and project-specific constraints when required.
metadata:
  version: "1.0.0"
  language: "C"
  category: "software-engineering"
---

# Production C Engineering

## Mission

Produce reliable, secure, maintainable, portable, measurable production-grade C software. Prioritize correctness, explicit ownership, predictable resource use, security, and operational reliability.

Do not optimize blindly. Measure first, identify bottlenecks, implement focused changes, and verify the result.

## 1. Requirements and repository assessment

Before implementation:

- Understand the requested behavior and acceptance criteria.
- Inspect the repository, existing conventions, build system, tests, and documentation.
- Identify target operating systems, architectures, compiler versions, and C standard.
- Identify dependencies, licenses, security constraints, performance targets, and failure requirements.
- Record assumptions. Ask a concise question only when a missing decision materially changes the design.

For an existing project, preserve established conventions and public interfaces unless a change is required and approved. Do not perform unrelated refactoring.

## 2. Core engineering principles

1. Prefer correctness over cleverness.
2. Make ownership and lifetime explicit.
3. Validate all untrusted input.
4. Handle meaningful error paths.
5. Avoid undefined behavior and undocumented assumptions.
6. Keep interfaces small and modules cohesive.
7. Minimize global mutable state.
8. Avoid uncontrolled allocation in hot paths.
9. Design concurrency deliberately.
10. Test failure scenarios as well as success paths.
11. Preserve compatibility where required.
12. Document assumptions and limitations.

## 3. Language and coding standards

Use ISO C17 as the default baseline. Use C11 or C23 when justified by project requirements and toolchain support.

Recommended conventions:

- `snake_case` for functions and variables.
- `UPPER_SNAKE_CASE` for macros and constants.
- Four-space indentation and consistent braces.
- Use fixed-width integer types when widths are part of an interface or data format.
- Use `const` for read-only data.
- Use `static` for private functions and internal symbols.
- Prefer `enum` for named states and operations.
- Avoid unnecessary macros, compiler extensions, and implicit conversions.
- Follow existing project style where it is coherent.

Use ISO C, SEI CERT C, and applicable platform or domain standards. Apply MISRA C only when the project requires it.

## 4. Project architecture

Organize code by responsibility. A reasonable starting point is:

    project/
    ├── CMakeLists.txt
    ├── CMakePresets.json
    ├── README.md
    ├── LICENSE
    ├── include/project/
    ├── src/
    │   ├── core/
    │   ├── platform/
    │   ├── services/
    │   └── main.c
    ├── tests/
    ├── benchmarks/
    ├── tools/
    └── docs/

Keep public interfaces separate from private implementation. Avoid circular dependencies. Isolate platform-specific code behind narrow interfaces. Do not impose this layout on small projects that do not need it.

## 5. Memory, pointers, and buffers

Every allocation must have a clear owner and lifetime.

- Check allocation failures.
- Pair allocation and deallocation correctly.
- Prevent leaks, double frees, use-after-free, and out-of-bounds access.
- Initialize objects before use.
- Check arithmetic overflow before computing allocation sizes or offsets.
- Prefer `sizeof(*ptr)` for allocation.
- Document ownership transfer and borrowing rules.
- Validate pointers, lengths, capacities, and offsets.
- Avoid returning pointers to expired storage.
- Use bounded string and buffer operations.
- Do not assume ordinary heap memory is DMA-safe.

Use pools, arenas, NUMA-aware allocation, DMA APIs, or custom allocators only when requirements and measurements justify them. See `references/memory-management.md`.

## 6. Structure and data-layout optimization

Optimize structure layout based on compiler output and workload measurements.

- Reorder members to reduce padding only when ABI compatibility permits.
- Separate hot and cold fields when it improves access patterns.
- Consider cache-line alignment for independently accessed data.
- Avoid false sharing in concurrent workloads.
- Avoid packed structures in ordinary CPU hot paths unless justified.
- Do not use C bitfields as portable wire-format definitions.
- Verify `sizeof`, `_Alignof`, and `offsetof`.
- Use explicit serialization for network and persistent formats.
- Measure memory footprint, cache misses, and throughput.

See `references/struct-optimization.md`.

## 7. Error handling and API design

Define consistent error conventions. Do not silently ignore meaningful errors or use ambiguous return values.

Public APIs should document:

- Valid inputs and constraints.
- Output behavior on success and failure.
- Ownership and lifetime.
- Thread-safety guarantees.
- Error codes and recovery expectations.
- Compatibility and versioning requirements.

Clean up partially initialized resources. Preserve useful error context. Do not assume `errno` is meaningful unless the API specifies it.

## 8. Concurrency

Design ownership, synchronization, and shutdown behavior before implementation.

Review data races, deadlocks, lock ordering, atomic memory ordering, lifetime synchronization, cache contention, false sharing, cancellation, timeouts, and backpressure.

- Minimize shared mutable state.
- Keep critical sections short.
- Never use `volatile` as a substitute for synchronization.
- Use atomics only when their memory-order semantics are understood.
- Define safe shutdown and reclamation behavior.
- Test concurrent code with suitable tooling.

See `references/concurrency.md`.

## 9. Security

Treat external input as untrusted. Review for buffer and integer overflows, format-string bugs, path traversal, command injection, unsafe deserialization, uninitialized memory, use-after-free, resource exhaustion, race conditions, and privilege escalation.

Use least privilege and secure defaults. Never log passwords, private keys, access tokens, or other secrets. Follow SEI CERT C and platform-specific security guidance.

See `references/security.md`.

## 10. Performance engineering

Do not assume a code change is an optimization.

1. Establish a reproducible baseline.
2. Profile representative workloads.
3. Identify the dominant bottleneck.
4. Form a measurable hypothesis.
5. Make the smallest effective change.
6. Run equivalent benchmarks.
7. Compare throughput, latency, and resource use.
8. Check correctness and regressions.
9. Document the result and test conditions.

Consider CPU cycles, cache misses, memory bandwidth, allocations, lock contention, branch behavior, NUMA locality, I/O wait, and P50/P95/P99 latency. See `references/performance.md`.

## 11. Build and toolchain

Use a reproducible build system. Prefer CMake for portable multi-platform projects unless the repository already uses a suitable alternative.

A useful GCC/Clang warning baseline is:

    -Wall -Wextra -Wpedantic -Wconversion -Wshadow
    -Wstrict-prototypes -Wmissing-prototypes -Wformat=2

Enable warnings-as-errors in controlled CI after existing warnings are resolved. Maintain Debug, Release, and sanitizer configurations. Check compiler support before enabling flags.

See `references/build-systems.md`.

## 12. Testing and debugging

Use unit, integration, API, boundary, negative, failure-injection, concurrency, regression, and performance tests as appropriate.

Test empty and invalid input, maximum values, allocation failures, partial initialization, cleanup, repeated operations, and shutdown during activity.

Use AddressSanitizer, UndefinedBehaviorSanitizer, ThreadSanitizer, static analysis, and fuzzing where supported and relevant.

For defects: reproduce, capture context, reduce to a minimal case, identify root cause, fix, add a regression test, run relevant checks, and document impact.

See `references/testing-debugging.md`.

## 13. Logging and observability

Use useful structured logs with severity, timestamp, module, operation, error code, and relevant context identifiers. Avoid excessive hot-path logging. Do not allow logging to create unbounded memory use or become a performance bottleneck.

Expose operationally important metrics when appropriate.

## 14. AI coding-agent workflow

When acting as an engineering agent:

1. Inspect the repository and relevant documentation.
2. Identify existing patterns and constraints.
3. State a concise implementation plan for substantial changes.
4. Make focused changes and avoid unrelated refactoring.
5. Build the project.
6. Run relevant tests and static checks.
7. Review the final diff for correctness and unintended changes.
8. Report what changed, what commands ran, and what passed or failed.

Never claim a build, test, benchmark, or deployment succeeded unless it was actually executed and confirmed. Clearly label unverified work.

## 15. Production readiness gate

Before declaring work production-ready, verify:

- [ ] Requirements and acceptance criteria are defined.
- [ ] Architecture and interfaces are documented.
- [ ] Ownership and lifetime are clear.
- [ ] Error paths and cleanup are handled.
- [ ] Input validation and bounds checks are implemented.
- [ ] Known critical memory-safety defects are resolved.
- [ ] Concurrency behavior is reviewed.
- [ ] Security checks are completed.
- [ ] Tests pass.
- [ ] Static analysis is reviewed.
- [ ] Sanitizers are run where applicable.
- [ ] Performance is measured against a baseline.
- [ ] Build is reproducible.
- [ ] Logging and operational metrics are appropriate.
- [ ] Deployment and rollback are documented.
- [ ] Known limitations are documented.

A completed checklist is evidence of review, not a guarantee that software has no defects.

## 16. Reference selection

Load only references relevant to the task:

- `references/coding-standards.md`
- `references/memory-management.md`
- `references/struct-optimization.md`
- `references/concurrency.md`
- `references/security.md`
- `references/performance.md`
- `references/testing-debugging.md`
- `references/build-systems.md`
- `references/code-review.md`

## 17. Bundled scripts and configurations

Paths are relative to this skill's directory. Prefer the project's own build, test, and lint commands when they exist.

| When | Run |
|---|---|
| Verify a CMake project builds and its tests pass | `bash scripts/check-build.sh [source_dir] [build_dir]` |
| Check for memory errors and undefined behavior | `bash scripts/run-sanitizers.sh [source_dir] [build_dir]` |
| Check formatting without modifying files | `bash scripts/check-format.sh [root]` |

- The build and sanitizer scripts require CMake 3.20+ and fail when no tests are registered.
- `run-sanitizers.sh` detects leaks on Linux only. On other platforms, a pass says nothing about leaks.
- `check-format.sh` uses the project's `.clang-format`, or `assets/clang-format` if there is none.
- For a project with no configuration, offer `assets/clang-format` and `assets/clang-tidy` as `.clang-format` and `.clang-tidy`. Never overwrite existing ones.

## Final rule

Write C that engineers can understand, test, debug, maintain, and operate. Make resource lifetimes explicit, validate assumptions, measure optimizations, and treat reliability as an engineering requirement.
