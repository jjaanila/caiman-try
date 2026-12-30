#!/usr/bin/env bash
# Checks that hello.txt holds the one line "Hello from the cell".
set -u
cd "$(dirname "$0")/.."
f=hello.txt
fail() { echo "FAIL: $1"; exit 1; }
[ -f "$f" ] || fail "$f does not exist"
[ "$(wc -l < "$f")" -eq 1 ] || fail "expected exactly one line"
[ "$(cat "$f")" = "Hello from the cell" ] || fail "wrong content"
echo "PASS"
