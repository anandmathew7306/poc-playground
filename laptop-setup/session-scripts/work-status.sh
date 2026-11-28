#!/bin/bash
forticlient vpn status
if [ -f /tmp/work-proxy.pid ] && kill -0 "$(cat /tmp/work-proxy.pid)" 2>/dev/null; then
    echo "Work proxy tunnel is running (PID: $(cat /tmp/work-proxy.pid))."
else
    echo "Work proxy tunnel is not running."
fi
