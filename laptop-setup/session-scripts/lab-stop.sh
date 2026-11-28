#!/bin/bash
ZT_NETWORK="<ZEROTIER_NETWORK_ID>"
if [ -f /tmp/lab-proxy.pid ] && kill -0 "$(cat /tmp/lab-proxy.pid)" 2>/dev/null; then
    kill "$(cat /tmp/lab-proxy.pid)" && rm -f /tmp/lab-proxy.pid
    echo "Lab proxy tunnel stopped."
else
    echo "Lab proxy tunnel is not running."
fi
sudo zerotier-cli leave "$ZT_NETWORK" && echo "Overlay network left."
