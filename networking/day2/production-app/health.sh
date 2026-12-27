#!/usr/bin/env bash
set -u

if [ "$#" -ne 1 ]; then
  echo "Usage: $0 <port>" >&2
  exit 2
fi

PORT="$1"
HOST="127.0.0.1"
LOG_FILE="health.log"
TIMESTAMP="$(date '+%Y-%m-%d %H:%M:%S %Z')"

if ! [[ "$PORT" =~ ^[0-9]+$ ]] || [ "$PORT" -lt 1 ] || [ "$PORT" -gt 65535 ]; then
  echo "Error: Invalid port '$PORT' (must be 1-65535)." >&2
  exit 2
fi

is_port_open() {
  if command -v nc >/dev/null 2>&1; then
    nc -z -w 2 "$HOST" "$PORT" >/dev/null 2>&1
    return $?
  fi
  # Fallback using Bash built-in TCP redirection
  (echo >/dev/tcp/"$HOST"/"$PORT") >/dev/null 2>&1
}

if is_port_open; then
  STATUS="SERVICE UP"
  EXIT_CODE=0
else
  STATUS="SERVICE DOWN"
  EXIT_CODE=1
fi

echo "$STATUS"
printf '%s | %s:%s | %s\n' "$TIMESTAMP" "$HOST" "$PORT" "$STATUS" >> "$LOG_FILE"

exit "$EXIT_CODE"
