#!/bin/bash
GIT_HOST="https://<GIT_HOST>"
if [ -f /tmp/work-proxy.pid ] && kill -0 "$(cat /tmp/work-proxy.pid)" 2>/dev/null; then
    kill "$(cat /tmp/work-proxy.pid)" && rm -f /tmp/work-proxy.pid
    echo "Work proxy tunnel stopped."
else
    echo "Work proxy tunnel is not running."
fi
forticlient vpn disconnect && echo "VPN disconnected."
git config --global --unset "http.$GIT_HOST.proxy"
git config --global --unset "https.$GIT_HOST.proxy"
echo "Git proxy cleared."
