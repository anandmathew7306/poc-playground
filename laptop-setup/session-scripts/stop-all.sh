#!/bin/bash
# Stop every environment.
SCRIPTS="${SCRIPTS:-$HOME/.scripts}"
echo "--- Lab ---";  "$SCRIPTS/lab-stop.sh"
echo "--- Work ---"; "$SCRIPTS/work-stop.sh"
echo "--- Sync ---"; "$SCRIPTS/sync-ui-stop.sh"
echo "--- Input Leap ---"
pkill -f input-leap 2>/dev/null && echo "Input Leap stopped." || echo "Input Leap was not running."
