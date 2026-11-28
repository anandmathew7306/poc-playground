# Session scripts

Small `start` / `status` / `stop` scripts, one set per environment, kept in `~/.scripts` and run by hand.

| Set | Starts | Stops |
|---|---|---|
| `work-*` | Corporate VPN, a SOCKS tunnel through a jump host, and a git proxy **for one Git host only** | All three, and clears the git proxy |
| `lab-*` | Joins an overlay network (ZeroTier), waits for the route, opens a SOCKS tunnel into the lab | Tunnel, then leaves the overlay |
| `sync-ui-*` | SSH tunnel to the relay VM's Syncthing UI (see [../syncthing-relay.md](../syncthing-relay.md)) | The tunnel |
| `stop-all.sh` | — | Everything above, plus Input Leap |

Fill in the `<PLACEHOLDERS>` at the top of each script. Use SSH keys for jump hosts where you can; if a host only allows passwords, keep the password in a `chmod 600` file (e.g. `~/.ssh/.work_proxy_pass`) and use `sshpass -f`. Never put a password in the script.

Each script stores its tunnel's PID in `/tmp/<name>.pid`, so `status` and `stop` find it.

Keep `export SCRIPTS=~/.scripts` in `~/.bashrc` (used by `stop-all.sh`).

Why scope the git proxy to one host: a global `http.proxy` / `sslVerify false` breaks or weakens every other remote (GitHub etc.). `git config --global http.https://<GIT_HOST>.proxy …` applies only to that host.
