#!/usr/bin/env bash
# Usage: check-files.sh [--run] file.c...
# Checks C files without a build system: strict warnings, then the clang analyzer.
# --run also links the files into one program (one must define main) and runs it
# with ASan+UBSan, then with TSan.
# CC, CFLAGS and LDLIBS are honored, e.g. CFLAGS="-Iinclude -std=gnu17".
set -euo pipefail

run=0
if [[ "${1:-}" == "--run" ]]; then
    run=1
    shift
fi
if (($# == 0)); then
    echo "usage: check-files.sh [--run] file.c..." >&2
    exit 2
fi

cc="${CC:-cc}"
cflags="${CFLAGS:-}"
ldlibs="${LDLIBS:-}"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

# $cflags and $ldlibs are unquoted on purpose: they hold several arguments.
echo "== warnings"
for file in "$@"; do
    "$cc" -std=c17 -O2 -Wall -Wextra -Wpedantic -Wconversion -Wshadow \
        -Wstrict-prototypes -Wmissing-prototypes -Wformat=2 -Werror \
        $cflags -c "$file" -o "$tmp/check.o"
done

if command -v clang >/dev/null 2>&1; then
    echo "== clang analyzer"
    for file in "$@"; do
        clang --analyze --analyzer-output text -Xclang -analyzer-werror \
            -std=c17 $cflags "$file"
    done
else
    echo "note: clang not found, static analysis skipped" >&2
fi

if ((run)); then
    for sanitizers in address,undefined thread; do
        echo "== run with $sanitizers"
        "$cc" -std=c17 -O1 -g -fno-omit-frame-pointer -pthread \
            -fsanitize="$sanitizers" -fno-sanitize-recover=all \
            $cflags "$@" -o "$tmp/program" $ldlibs
        TSAN_OPTIONS="halt_on_error=1:${TSAN_OPTIONS:-}" "$tmp/program"
    done
else
    echo "note: nothing was executed; use --run with a test program" >&2
fi
echo "Checks passed."
