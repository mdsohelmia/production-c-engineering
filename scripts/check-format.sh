#!/usr/bin/env bash
set -euo pipefail

if ! command -v clang-format >/dev/null 2>&1; then
    echo "error: clang-format is required" >&2
    exit 127
fi

root="${1:-.}"
mapfile_cmd=()
while IFS= read -r -d '' file; do
    mapfile_cmd+=("$file")
done < <(find "$root" -type f \( -name '*.c' -o -name '*.h' \) -print0)

if ((${#mapfile_cmd[@]} == 0)); then
    echo "No C source/header files found."
    exit 0
fi

clang-format --dry-run --Werror "${mapfile_cmd[@]}"
echo "Formatting check passed."
