#!/bin/sh
set -eu
root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
cd "$root"

# Leaf invariant: tide only knows std/result.
if grep -R -E "import (vessel|stratus|siphon|breeze)" src >/dev/null 2>&1; then
  echo "FAIL: tide/src must not depend on vessel, stratus, siphon or breeze"
  exit 1
fi

# Tests live in run-tests.sh, a separate CI job (test stage):
#   ./ci/check.sh && ./run-tests.sh
