# C Coding Standards

## Baseline

Use ISO C17 unless the project requires another standard. Follow the repository's established conventions when consistent and documented.

## Naming

- Functions and variables: `snake_case`.
- Macros and constants: `UPPER_SNAKE_CASE`.
- Types: follow project conventions consistently.
- Names should express meaning, units, ownership, or state where useful.

## Formatting

- Use four spaces unless repository tooling specifies otherwise.
- Keep formatting deterministic through `.clang-format`.
- Use braces consistently, including single-statement control flow.
- Avoid excessively long functions and deeply nested conditionals.
- Keep declarations close to use while respecting project style.

## Types

- Use `stdint.h` types when exact width matters.
- Use `size_t` for object sizes and array indexing.
- Use `ptrdiff_t` for pointer differences.
- Use `bool` for boolean state.
- Avoid implicit signed/unsigned conversions.
- Validate narrowing conversions.
- Do not assume `long` has the same width across platforms.

## Interfaces

- Keep public headers self-contained.
- Include only required headers.
- Use include guards or `#pragma once` according to project policy.
- Document ownership, nullability, valid ranges, errors, and thread safety.
- Avoid exposing private structure layout in public APIs unless necessary.
- Use opaque types when ABI stability or encapsulation matters.

## Compiler diagnostics

Recommended starting warnings for GCC/Clang:

    -Wall -Wextra -Wpedantic -Wconversion -Wshadow
    -Wstrict-prototypes -Wmissing-prototypes -Wformat=2

Treat warnings as defects to understand, not noise to suppress. Use narrow, documented suppressions only when necessary.

## CERT C

Review applicable SEI CERT C rules, especially integer handling, arrays, strings, memory, concurrency, and input validation. Applicability depends on platform and project constraints.
