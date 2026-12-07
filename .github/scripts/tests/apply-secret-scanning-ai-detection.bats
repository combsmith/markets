#!/usr/bin/env bats
# Tests for apply-secret-scanning-ai-detection.sh — static content
# assertions, no live API calls.

SCRIPT="$(cd "$(dirname "$BATS_TEST_FILENAME")/.." && pwd)/apply-secret-scanning-ai-detection.sh"

@test "script exists and is executable" {
  [ -f "$SCRIPT" ]
  [ -x "$SCRIPT" ]
}

@test "script uses set -euo pipefail" {
  grep -q 'set -euo pipefail' "$SCRIPT"
}

@test "script targets combsmith/markets repo" {
  grep -q 'combsmith/markets' "$SCRIPT"
}

@test "script PATCHes secret_scanning_ai_detection to enabled" {
  grep -q 'gh api -X PATCH' "$SCRIPT"
  grep -q 'secret_scanning_ai_detection' "$SCRIPT"
  grep -qE 'secret_scanning_ai_detection.*status.*=enabled' "$SCRIPT"
}

@test "script requires GH_TOKEN" {
  grep -q 'GH_TOKEN' "$SCRIPT"
}
