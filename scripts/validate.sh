#!/usr/bin/env bash
set -euo pipefail

ENVS=("dev" "stg" "prd")
PASS=0
FAIL=0

for env in "${ENVS[@]}"; do
  echo "=== Validating overlays/${env} ==="
  if kustomize build "overlays/${env}" > /dev/null 2>&1; then
    echo "PASS: overlays/${env}"
    ((PASS++))
  else
    echo "FAIL: overlays/${env}"
    kustomize build "overlays/${env}"
    ((FAIL++))
  fi
  echo ""
done

echo "=== Results: ${PASS} passed, ${FAIL} failed ==="
[ "${FAIL}" -eq 0 ] || exit 1
