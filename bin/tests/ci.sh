#!/usr/bin/env bash
# bin/tests/ci.sh -- run every test in bin/tests
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
for t in "$here"/*.sh; do
  [ "$t" = "$here/ci.sh" ] || bash "$t"
done
