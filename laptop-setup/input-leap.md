# Input Leap: one keyboard and mouse for two laptops

[Input Leap](https://github.com/input-leap/input-leap) shares one keyboard, mouse and clipboard across machines on the same network.

## Setup

1. Install on both: `sudo dnf install input-leap` (Fedora) or `sudo apt install input-leap` (Ubuntu).
2. Pick a **server** (the laptop whose keyboard and mouse you use). The other is the **client**.
3. Server: open Input Leap → *Server* → *Configure server*. Drag the client screen next to the server screen, and use the client's **screen name** (defaults to its hostname).
4. Client: *Client* → enter the server's address (or tick auto-config to find it on the LAN) → *Start*.
5. Both use port `24800/tcp`; allow it in the server's firewall (`firewall-cmd --add-port=24800/tcp`, or `ufw allow 24800/tcp`).

## Settings worth setting

| Setting | Value | Why |
|---|---|---|
| Enable SSL / crypto | **On** (both sides) | Keystrokes otherwise cross the network in plain text |
| Clipboard sharing | On | Copy on one, paste on the other |
| Drag and drop | Optional | Works for files on some desktop setups |
| Auto start | Off | Start it only when both laptops are on the same desk |

## Stop it

```bash
pkill -f input-leap
```

[`session-scripts/stop-all.sh`](session-scripts/stop-all.sh) includes this.

On Wayland sessions, input capture can be limited; if the pointer won't cross, try an X11 session or a newer Input Leap build.
