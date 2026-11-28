# laptop-setup

How two Linux laptops (one at the office, one at home) are kept working as one setup.

| Piece | What it does | Guide |
|---|---|---|
| Syncthing + relay VM | Keeps folders in sync between laptops that are never on the same network | [syncthing-relay.md](syncthing-relay.md) |
| Input Leap (not in use currently) | One keyboard and mouse across both laptops when they sit side by side | [input-leap.md](input-leap.md) |
| Session scripts | `start` / `status` / `stop` for each environment (work VPN, lab, relay UI) | [session-scripts/](session-scripts/) |
| Claude chat sync + drift check | Same Claude Code chats, rules and scripts on both laptops | [../claude-machine-sync/](../claude-machine-sync/) |

One laptop is the **source of truth** for rules, scripts and git config; the other follows it.
