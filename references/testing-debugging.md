# Testing and Debugging

## Test layers

Use appropriate combinations of:
- Unit tests.
- Integration tests.
- API and contract tests.
- Boundary and negative tests.
- Failure-injection tests.
- Concurrency tests.
- Regression tests.
- Fuzz tests.
- Performance and soak tests.

## Important test cases

Include empty input, invalid input, maximum supported values, arithmetic boundaries, allocation failure, partial initialization, repeated lifecycle operations, resource cleanup, and shutdown during activity.

## Sanitizers and analysis

Use when supported:
- AddressSanitizer.
- UndefinedBehaviorSanitizer.
- ThreadSanitizer.
- MemorySanitizer where available.
- Static analyzers.
- Fuzzers.
- Valgrind or equivalent dynamic tools.

Sanitizer compatibility varies; separate builds may be required.

## Debugging procedure

1. Reproduce the defect.
2. Capture exact inputs, logs, build, and environment.
3. Reduce to a minimal reproducer.
4. Identify the root cause.
5. Inspect ownership, bounds, arithmetic, and synchronization.
6. Implement a targeted fix.
7. Add a regression test.
8. Run relevant tests and analysis.
9. Document cause, impact, and residual risk.

Do not conceal defects with ignored errors, arbitrary sleeps, or unbounded retries.
