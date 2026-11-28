#!/bin/bash
sudo zerotier-cli listnetworks
if [ -f /tmp/lab-proxy.pid ] && kill -0 "$(cat /tmp/lab-proxy.pid)" 2>/dev/null; then
    echo "Lab proxy tunnel is running (PID: $(cat /tmp/lab-proxy.pid))."
else
    echo "Lab proxy tunnel is not running."
fi
