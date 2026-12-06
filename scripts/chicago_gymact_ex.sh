#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PORT="${GYMACT_CHICAGO_PORT:-8765}"
BASE_URL="http://127.0.0.1:${PORT}"
LOG_FILE="${TMPDIR:-/tmp}/gymact-ex-chicago-server.log"

for tool in uv mix curl; do
  if ! command -v "$tool" >/dev/null 2>&1; then
    echo "BLOCKED: required tool '$tool' not on PATH" >&2
    exit 3
  fi
done

cd "$ROOT"
# This repository does not currently commit uv.lock. Resolve the declared
# pyproject environment rather than falsely claiming a frozen lock replay.
uv sync

cd "$ROOT/beam/gymact_ex"
mix deps.get

cd "$ROOT"
GYMACT_CHICAGO_PORT="$PORT" uv run python scripts/chicago_gymact_ex_server.py >"$LOG_FILE" 2>&1 &
SERVER_PID=$!

cleanup() {
  kill "$SERVER_PID" >/dev/null 2>&1 || true
  wait "$SERVER_PID" >/dev/null 2>&1 || true
}
trap cleanup EXIT

READY=0
DEADLINE=$(( $(date +%s) + 15 ))
while [[ "$(date +%s)" -lt "$DEADLINE" ]]; do
  if curl --fail --silent "$BASE_URL/health" >/dev/null; then
    READY=1
    break
  fi
  # SLEEP-CLASS: POLL-STEP (deadline-bounded readiness poll)
  sleep 0.25
done

if [[ "$READY" != "1" ]]; then
  echo "BLOCKED: real GymAct FastAPI server did not become healthy" >&2
  cat "$LOG_FILE" >&2 || true
  exit 3
fi

cd "$ROOT/beam/gymact_ex"
TEST_OUT="$(mktemp "${TMPDIR:-/tmp}/gymact-ex-mix-test.XXXXXX")"
MIX_RC=0
GYMACT_CHICAGO=1 GYMACT_BASE_URL="$BASE_URL" mix test >"$TEST_OUT" 2>&1 || MIX_RC=$?
cat "$TEST_OUT"

if [[ "$MIX_RC" != "0" ]]; then
  echo "FAILED: mix test exited $MIX_RC" >&2
  exit 1
fi

SUMMARY="$(grep -E '^[0-9]+ (doctests?, )?[0-9]* ?(properties, )?[0-9]* ?tests?, [0-9]+ failures?' "$TEST_OUT" | tail -n 1 || true)"
if [[ -z "$SUMMARY" ]]; then
  SUMMARY="$(grep -E '[0-9]+ tests?, [0-9]+ failures?' "$TEST_OUT" | tail -n 1 || true)"
fi
if [[ -z "$SUMMARY" ]]; then
  SUMMARY="$(grep -E '[0-9]+ doctests?, [0-9]+ failures?' "$TEST_OUT" | tail -n 1 || true)"
fi
if [[ -z "$SUMMARY" ]]; then
  echo "FAILED: no 'N tests, F failures' summary found in mix test output" >&2
  exit 1
fi

N_TESTS="$(printf '%s' "$SUMMARY" | sed -nE 's/.*(^|[^0-9])([0-9]+) tests?, [0-9]+ failures?.*/\2/p')"
N_DOCTESTS="$(printf '%s' "$SUMMARY" | sed -nE 's/.*(^|[^0-9])([0-9]+) doctests?,.*/\2/p')"
N_DOCTESTS="${N_DOCTESTS:-0}"
N_FAIL="$(printf '%s' "$SUMMARY" | sed -nE 's/.*[^0-9]([0-9]+) failures?.*/\1/p')"
N_SKIP="$(printf '%s' "$SUMMARY" | sed -nE 's/.*[^0-9]([0-9]+) (skipped|excluded).*/\1/p')"
N_TESTS="${N_TESTS:-0}"
N_FAIL="${N_FAIL:-0}"
N_SKIP="${N_SKIP:-0}"

if [[ "$N_FAIL" != "0" ]]; then
  echo "FAILED: $SUMMARY" >&2
  exit 1
fi
if [[ "$N_SKIP" != "0" ]]; then
  echo "LOUD_SKIP: $N_SKIP test(s) skipped/excluded ($SUMMARY); prerequisite: GYMACT_CHICAGO=1 and a live GymAct FastAPI server at $BASE_URL must satisfy every tagged test" >&2
  exit 3
fi
if [[ $(( N_TESTS + N_DOCTESTS )) -eq 0 ]]; then
  echo "FAILED: zero tests executed ($SUMMARY)" >&2
  exit 1
fi

echo "ALIVE: GymActEx crossed the real FastAPI/GymAct/MemoryProvider boundary"
