#!/bin/bash
# Tunnel to the relay VM's Syncthing web UI → http://localhost:8385
VM="<VM_USER>@<VM_IP>"
ssh -L 8385:localhost:8384 "$VM" -N -q -o ServerAliveInterval=30 -o ServerAliveCountMax=10 -o ConnectTimeout=10 &
echo $! > /tmp/sync-ui.pid
echo "Relay UI tunnel started (PID: $(cat /tmp/sync-ui.pid)). Open http://localhost:8385"
echo "If the page doesn't load: your public IP may not be allowed for SSH on the VM."
