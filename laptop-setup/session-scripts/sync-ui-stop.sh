#!/bin/bash
if [ -f /tmp/sync-ui.pid ]; then
    kill "$(cat /tmp/sync-ui.pid)" 2>/dev/null; rm -f /tmp/sync-ui.pid
    echo "Relay UI tunnel stopped."
else
    echo "No relay UI tunnel running."
fi
