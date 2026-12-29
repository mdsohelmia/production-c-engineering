#!/usr/bin/env bash
# Usage: run-sanitizers.sh [--thread] [source_dir] [build_dir]
# Builds a CMake project and runs its tests with ASan+UBSan, or TSan with --thread.
# Extra ASAN_OPTIONS/UBSAN_OPTIONS/TSAN_OPTIONS from the environment are kept.
set -euo pipefail

sanitizers="address,undefined"
default_build_dir="build-asan-ubsan"
if [[ "${1:-}" == "--thread" ]]; then
    sanitizers="thread"
    default_build_dir="build-tsan"
    shift
fi
source_dir="${1:-.}"
build_dir="${2:-$default_build_dir}"

cmake -S "$source_dir" -B "$build_dir" \
    -DCMAKE_BUILD_TYPE=Debug \
    -DCMAKE_C_FLAGS="-O1 -g -fno-omit-frame-pointer -fsanitize=$sanitizers" \
    -DCMAKE_EXE_LINKER_FLAGS="-fsanitize=$sanitizers"

cmake --build "$build_dir" --parallel

# LeakSanitizer aborts every test on macOS with Apple Clang, so enable it on Linux only.
asan_options="strict_string_checks=1"
if [[ "$(uname -s)" == "Linux" ]]; then
    asan_options="detect_leaks=1:$asan_options"
elif [[ "$sanitizers" != "thread" ]]; then
    echo "note: leak detection is not enabled on this platform" >&2
fi

ASAN_OPTIONS="$asan_options:${ASAN_OPTIONS:-}" \
UBSAN_OPTIONS="print_stacktrace=1:halt_on_error=1:${UBSAN_OPTIONS:-}" \
TSAN_OPTIONS="halt_on_error=1:${TSAN_OPTIONS:-}" \
ctest --test-dir "$build_dir" --output-on-failure --no-tests=error
