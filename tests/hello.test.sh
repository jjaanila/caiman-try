#!/usr/bin/env bash
# Checks that hello.html has a title, one heading and one sentence saying hello.
set -u
cd "$(dirname "$0")/.."
f=hello.html
fail() { echo "FAIL: $1"; exit 1; }
[ -f "$f" ] || fail "$f does not exist"
grep -q '<title>[^<]\+</title>' "$f" || fail "no title"
[ "$(grep -o '<h1>' "$f" | wc -l)" -eq 1 ] || fail "expected exactly one <h1>"
[ "$(grep -o '<p>' "$f" | wc -l)" -eq 1 ] || fail "expected exactly one <p>"
grep -q '<p>hello</p>' "$f" || fail "paragraph does not say hello"
echo "PASS"
