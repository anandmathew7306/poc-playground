# claude-machine-sync

Keep Claude Code (and the tooling around it) the same on two Linux laptops.

## What syncs how

| What | How |
|---|---|
| Chats and memory (`~/.claude/projects`) | A Syncthing folder at the same path on both machines; `/resume` then lists chats from either. Use one machine per chat at a time. |
| Rules, hooks, settings, scripts, git config | Not synced (they hold credentials or machine-specific bits). One machine is the source of truth; `drift-check.sh` shows what differs. |

## drift-check.sh

Writes SHA-256 checksums (never contents) of the tracked files to `MANIFEST_DIR/<hostname>.txt` and compares them with the other machine's manifest.

```bash
./drift-check.sh ~/path/to/synced/manifests            # write + compare
./drift-check.sh ~/path/to/synced/manifests --compare  # compare only
```

Keep `MANIFEST_DIR` in a folder that syncs between the machines. Edit the `targets` list for your own setup. Some differences are expected (editor theme, OS-specific network setup).
