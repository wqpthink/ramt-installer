#!/usr/bin/env bash
# Minimal RAMT local API example: find a host by its name in RAMT, connect,
# run one command, print its output, close the session.
# 1. In RAMT: Settings → Local API → copy token.
# 2. Replace TOKEN and HOST_NAME below.
# 3. RAMT must be running. Needs curl and jq.
set -euo pipefail

TOKEN="<YOUR_API_TOKEN>"
BASE="http://127.0.0.1:18765/api/v1"
HOST_NAME="<YOUR_RAMT_CONNECTION_NAME>"
COMMAND="uname -a"

# Every response is {"success": true, "data": ...} or
# {"success": false, "error": {"code": ..., "message": ..., "details": ...}}.
# api METHOD PATH [JSON_BODY] prints "data", or the error and exits.
api() {
  local method=$1 path=$2 body=${3:-} out
  if [ -n "$body" ]; then
    out=$(curl -s -X "$method" -H "Authorization: Bearer $TOKEN" \
      -H "Content-Type: application/json" -d "$body" "$BASE$path") ||
      { echo "Cannot reach $BASE. Is RAMT running?" >&2; exit 1; }
  else
    out=$(curl -s -X "$method" -H "Authorization: Bearer $TOKEN" "$BASE$path") ||
      { echo "Cannot reach $BASE. Is RAMT running?" >&2; exit 1; }
  fi
  if [ "$(printf '%s' "$out" | jq -r '.success' 2>/dev/null)" != "true" ]; then
    echo "$method $path failed: $(printf '%s' "$out" | jq -c '.error' 2>/dev/null || printf '%s' "$out")" >&2
    exit 1
  fi
  printf '%s' "$out" | jq '.data'
}

echo "== Hosts =="
HOSTS=$(api GET /hosts)
printf '%s' "$HOSTS" | jq -r '.[] | "\(.name)\t\(.username)@\(.host):\(.sshPort)"'
HOST_ID=$(printf '%s' "$HOSTS" | jq -r --arg n "$HOST_NAME" '[.[] | select(.name == $n)][0].id // empty')
[ -n "$HOST_ID" ] || { echo "No RAMT connection named \"$HOST_NAME\"" >&2; exit 1; }
echo

echo "== Connect to $HOST_NAME =="
SESSION_ID=$(api POST /sessions "$(jq -n --arg id "$HOST_ID" '{hostId: $id, connect: false}')" | jq -r '.id')
trap 'api DELETE "/sessions/$SESSION_ID" >/dev/null' EXIT
# Waits for the result. RAMT never asks in its window for API connections:
# - HOST_KEY_UNTRUSTED / HOST_KEY_CHANGED: check error.details.hostKey, then send
#   {"trustHostKeys": ["SHA256:..."]} (plus "replaceChangedHostKeys": true for a changed key).
#   Hosts already trusted in the RAMT window need nothing.
# - CREDENTIALS_REQUIRED: no saved password; send
#   {"credentials": [{"hostId": "...", "password": "..."}]} (used once, not stored).
api POST "/sessions/$SESSION_ID/connect" '{}' | jq -r '"status: \(.status)"'
echo

echo "== Run: $COMMAND =="
COMMAND_ID=$(api POST "/sessions/$SESSION_ID/commands" "$(jq -n --arg c "$COMMAND" '{command: $c}')" | jq -r '.id')
while :; do
  RESULT=$(api GET "/commands/$COMMAND_ID")
  [ "$(printf '%s' "$RESULT" | jq -r '.status')" = "running" ] || break
  sleep 1
done
printf '%s' "$RESULT" | jq -r '"status: \(.status), exit code: \(.exitCode)", "--- stdout ---", .stdout, "--- stderr ---", .stderr'

# All endpoints (files, transfers, terminals over WebSocket) are in the
# OpenAPI document: curl -s -H "Authorization: Bearer $TOKEN" "$BASE/openapi.json"
