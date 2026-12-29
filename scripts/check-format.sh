#!/usr/bin/env bash
# Usage: check-format.sh [root]
# Uses the project's own clang-format config, or the bundled one if it has none.
set -euo pipefail

if ! command -v clang-format >/dev/null 2>&1; then
    echo "error: clang-format is required" >&2
    exit 127
fi

root="${1:-.}"
script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Look for a config from the root upwards, as clang-format itself does.
style="file:$script_dir/../assets/clang-format"
dir="$(cd "$root" && pwd)"
while :; do
    if [[ -f "$dir/.clang-format" || -f "$dir/_clang-format" ]]; then
        style="file"
        break
    fi
    [[ "$dir" == "/" ]] && break
    dir="$(dirname "$dir")"
done

files=()
while IFS= read -r -d '' file; do
    files+=("$file")
done < <(find "$root" -mindepth 1 \
    -type d \( -name .git -o -name build -o -name 'build-*' -o -name 'cmake-build-*' \
        -o -name vendor -o -name third_party -o -name _deps \) -prune \
    -o -type f \( -name '*.c' -o -name '*.h' \) -print0)

if ((${#files[@]} == 0)); then
    echo "No C source/header files found."
    exit 0
fi

echo "Checking ${#files[@]} file(s) with style: $style"
clang-format --style="$style" --dry-run --Werror "${files[@]}"
echo "Formatting check passed."
