#!/usr/bin/env bash
set -euo pipefail

# 1. Enforce lean AGENTS.md (< 100 lines)
if [ ! -f "AGENTS.md" ]; then
  echo "ERROR: AGENTS.md missing."
  exit 1
fi

LINES=$(wc -l < AGENTS.md)
if [ "$LINES" -ge 100 ]; then
  echo "ERROR: AGENTS.md has $LINES lines (must be < 100)."
  exit 1
fi

# 2. Block build artifacts and bundlers
FORBIDDEN=("package.json" "package-lock.json" "vite.config.js" "vite.config.ts" "tsconfig.json" "tailwind.config.js")
for file in "${FORBIDDEN[@]}"; do
  if [ -e "$file" ]; then
    echo "ERROR: Forbidden build artifact detected: $file"
    exit 1
  fi
done

echo "PASS: AGENTS.md is $LINES lines and zero build artifacts present."
