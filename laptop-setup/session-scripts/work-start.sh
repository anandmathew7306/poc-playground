#!/bin/bash
# Work session: VPN + SOCKS tunnel + git proxy for one host.
VPN_PROFILE="<VPN_PROFILE>"        # e.g. the FortiClient / OpenVPN profile name
VPN_USER="<VPN_USER>"
JUMP="<JUMP_USER>@<JUMP_HOST>"     # host inside the corporate network
GIT_HOST="https://<GIT_HOST>"      # the only remote that needs the proxy
SOCKS_PORT=1080

# --- VPN (FortiClient CLI shown; swap for your client) ---
forticlient vpn connect "$VPN_PROFILE" -u "$VPN_USER"
sleep 2
# Optional: corporate DNS on the Wi-Fi interface, if the VPN client doesn't set it
# sudo resolvectl dns <IFACE> <DNS1> <DNS2>

# --- SOCKS tunnel ---
ssh -D "$SOCKS_PORT" "$JUMP" -N -q -o ServerAliveInterval=30 -o ServerAliveCountMax=10 &
echo $! > /tmp/work-proxy.pid
echo "Work proxy tunnel started (PID: $(cat /tmp/work-proxy.pid))."

# --- Git proxy, this host only ---
git config --global "http.$GIT_HOST.proxy" "socks5h://127.0.0.1:$SOCKS_PORT"
git config --global "https.$GIT_HOST.proxy" "socks5h://127.0.0.1:$SOCKS_PORT"
echo "Git proxy configured for $GIT_HOST only."
