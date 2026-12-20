#!/usr/bin/env bash
# Checks that README.md starts with the Caiman try repository badge.
set -e
cd "$(dirname "$0")"
[ -f README.md ] || { echo "FAIL: README.md missing"; exit 1; }
head -n1 README.md | grep -Eq '^!\[Caiman try repository\]\(https://img\.shields\.io/[^)]+\)$' \
  || { echo "FAIL: first line is not the badge"; exit 1; }
echo "PASS"
