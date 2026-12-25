#!/bin/sh

if [ -z "$NTFY_AGENT_TOPIC" ]; then
  echo "NTFY_AGENT_TOPIC is not set, skipping notification" >&2
  exit 1
fi

curl -sf -X POST -d "Vibe is waiting" "https://ntfy.sh/$NTFY_AGENT_TOPIC" >/dev/null 2>&1 || true
exit 0
