#!/usr/bin/env bash
set -euo pipefail

source_dir="${1:-.}"
build_dir="${2:-build}"

cmake -S "$source_dir" -B "$build_dir" -DCMAKE_BUILD_TYPE=Release
cmake --build "$build_dir" --parallel
ctest --test-dir "$build_dir" --output-on-failure --no-tests=error
