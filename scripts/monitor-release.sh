#!/usr/bin/env bash

set -u

URL="${1:?Website URL required}"

printf 'timestamp,http_status,version,response_time\n'

while true; do
  BODY=$(mktemp)

  RESULT=$(curl -s \
    --connect-timeout 3 \
    --max-time 8 \
    -o "$BODY" \
    -w '%{http_code},%{time_total}' \
    "$URL" 2>/dev/null)

  STATUS="${RESULT%%,*}"
  RESPONSE_TIME="${RESULT#*,}"

  VERSION=$(grep -oE 'Release: [0-9]+\.[0-9]+\.[0-9]+' "$BODY" \
    | head -n 1 \
    | awk '{print $2}')

  printf '%s,%s,%s,%s\n' \
    "$(date -u +%Y-%m-%dT%H:%M:%SZ)" \
    "${STATUS:-000}" \
    "${VERSION:-unknown}" \
    "${RESPONSE_TIME:-0}"

  rm -f "$BODY"

  sleep 2
done
