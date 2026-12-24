#!/usr/bin/env bash
# console-incremental-watch hook script
# Polls an incremental changes endpoint, compares the latest activity id
# against a saved watermark, and wakes the model only when new content appears.
# No model call and no quota use while nothing changes.
set -euo pipefail
source "$HATCH_HOOK_RUNTIME"

STATE_FILE="$HATCH_HOOK_STATE_DIR/watermark.txt"
LAST_ID=0
if [ -f "$STATE_FILE" ]; then
  LAST_ID="$(cat "$STATE_FILE" 2>/dev/null || echo 0)"
fi
case "$LAST_ID" in
  ''|*[!0-9]*) LAST_ID=0 ;;
esac

URL="${CONSOLE_CHANGES_URL:-}"
if [ -z "$URL" ]; then
  log "no_endpoint" '{"reason":"CONSOLE_CHANGES_URL not set"}'
  silent "no incremental endpoint configured" '{}'
  exit 0
fi

RESP="$(curl --fail --silent --show-error --max-time 10 "$URL" 2>/dev/null || true)"
if [ -z "$RESP" ]; then
  log "fetch_failed" '{"url_configured":true}'
  silent "changes fetch inconclusive" '{}'
  exit 0
fi

LATEST_ID="$(printf '%s' "$RESP" | jq -r '.latest_id // .updates[0].id // .data.updates[0].id // empty' 2>/dev/null || true)"
case "$LATEST_ID" in
  ''|*[!0-9]*)
    log "parse_failed" '{"reason":"no latest id in response"}'
    silent "changes response unparsable" '{}'
    exit 0
    ;;
esac

if [ "$LATEST_ID" -le "$LAST_ID" ]; then
  silent "no new activity" "{\"latest_id\":$LATEST_ID,\"watermark\":$LAST_ID}"
  exit 0
fi

if [ "${HATCH_HOOK_DRY_RUN:-0}" != "1" ]; then
  printf '%s' "$LATEST_ID" > "$STATE_FILE"
fi
log "new_activity" "{\"latest_id\":$LATEST_ID,\"watermark\":$LAST_ID}"
wake "new console activity" "{\"latest_id\":$LATEST_ID,\"previous_watermark\":$LAST_ID}"
