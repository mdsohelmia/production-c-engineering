# Build Systems and Toolchains

## Reproducibility

Document compiler versions, build dependencies, configuration options, and supported platforms. Pin dependencies where practical and appropriate.

## CMake

Use modern target-based CMake:
- Declare project language and minimum version.
- Prefer `target_*` commands over global flags.
- Express include paths and dependencies on targets.
- Separate Debug, Release, and sanitizer configurations.
- Export or install public headers intentionally.
- Avoid leaking private compile options to consumers.

## Warnings

A useful GCC/Clang starting point:

    -Wall -Wextra -Wpedantic -Wconversion -Wshadow
    -Wstrict-prototypes -Wmissing-prototypes -Wformat=2

Check compiler support. Avoid blanket warning suppressions. Enable `-Werror` in CI only after the baseline is clean and toolchain versions are controlled.

## Sanitizer builds

Create separate sanitizer configurations where needed. Do not combine incompatible sanitizers blindly. Preserve symbols and useful debug information.

## CI

A practical pipeline:
1. Configure.
2. Build.
3. Run unit tests.
4. Run static analysis and formatting checks.
5. Run sanitizer tests where supported.
6. Package artifacts.
7. Publish test and build results.

## Cross-compilation

Specify target triple, sysroot, toolchain file, dependency versions, and target ABI. Never assume host headers or libraries are suitable for the target.
