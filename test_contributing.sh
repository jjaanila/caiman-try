#!/usr/bin/env bash
# Checks that CONTRIBUTING.md exists and has the required content.
f="$(dirname "$0")/CONTRIBUTING.md"
fail=0
check() { grep -qi -- "$1" "$f" 2>/dev/null || { echo "FAIL: missing '$1'"; fail=1; }; }
[ -f "$f" ] || { echo "FAIL: CONTRIBUTING.md not found"; exit 1; }
check "Reporting issues"
check "Workflow"
check "Commit style"
check "Matti Meikäläinen"
[ $fail -eq 0 ] && echo "PASS"
exit $fail
