#!/usr/bin/env bash
set -euo pipefail

source_dir="${1:-.}"
build_dir="${2:-build-asan-ubsan}"

cmake -S "$source_dir" -B "$build_dir" \
    -DCMAKE_BUILD_TYPE=Debug \
    -DCMAKE_C_FLAGS="-O1 -g -fno-omit-frame-pointer -fsanitize=address,undefined" \
    -DCMAKE_EXE_LINKER_FLAGS="-fsanitize=address,undefined"

cmake --build "$build_dir" --parallel

# LeakSanitizer aborts every test on macOS with Apple Clang, so enable it on Linux only.
asan_options="strict_string_checks=1"
if [[ "$(uname -s)" == "Linux" ]]; then
    asan_options="detect_leaks=1:$asan_options"
else
    echo "note: leak detection is not enabled on this platform" >&2
fi

ASAN_OPTIONS="$asan_options" \
UBSAN_OPTIONS="print_stacktrace=1:halt_on_error=1" \
ctest --test-dir "$build_dir" --output-on-failure --no-tests=error
