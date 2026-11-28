#!/bin/bash
# Lab session: overlay network + SOCKS tunnel into the lab.
ZT_NETWORK="<ZEROTIER_NETWORK_ID>"
LAB_GW="<LAB_HOST_IP>"              # a host reachable over the overlay
JUMP="<LAB_USER>@<LAB_HOST_IP>"
SOCKS_PORT=1081

sudo zerotier-cli join "$ZT_NETWORK"
echo "Waiting for the overlay route to $LAB_GW..."
for i in {1..15}; do
    ping -c1 -W1 "$LAB_GW" &>/dev/null && { echo "Overlay route is up."; break; }
    sleep 1
done

setsid ssh -D "$SOCKS_PORT" "$JUMP" -N -o ServerAliveInterval=30 -o ServerAliveCountMax=10 \
    -o ConnectTimeout=5 > /tmp/lab-proxy.log 2>&1 &
echo $! > /tmp/lab-proxy.pid
sleep 2
if kill -0 "$(cat /tmp/lab-proxy.pid)" 2>/dev/null; then
    echo "Lab proxy tunnel started (PID: $(cat /tmp/lab-proxy.pid)). Use socks5h://127.0.0.1:$SOCKS_PORT"
else
    echo "Lab proxy tunnel FAILED:"; cat /tmp/lab-proxy.log
fi
