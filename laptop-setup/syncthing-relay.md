# Syncthing through a relay VM

Two laptops that are rarely online at the same time, on different networks. A small always-on cloud VM sits in the middle, so changes reach the other laptop whenever it comes online.

```
laptop-A  <->  relay VM  <->  laptop-B
```

The laptops don't share folders directly; every share goes through the VM.

## Setup

1. Install Syncthing on both laptops and the VM (`syncthing.service` as a user service on the laptops).
2. Add the VM as a remote device on both laptops. On the laptops, give the VM's static address (`tcp://<VM_IP>:22000`) or leave it `dynamic`.
3. Share each folder from laptop-A to the VM. On the VM, accept it, then share it on to laptop-B. Accept it on laptop-B **at the same path** as on laptop-A.
4. Cloud firewall / security group: open `22000/tcp` and `22000/udp` to the world (encrypted, device-approved). Keep SSH (`22`) limited to your own IPs.

## What to share, and what not

| Share | Don't share |
|---|---|
| `~/Documents`, `~/Downloads`, `~/Pictures` | `~/.ssh`, kubeconfigs, password files |
| `~/.claude/projects` (chats + memory) | The rest of `~/.claude` (credentials, settings, hooks) |
| | `~/.gitconfig*`, personal scripts (keep them in line with a drift check instead) |

A folder shared twice (e.g. `~/Documents` **and** `~/Documents/Work`) is redundant. If a share points at a path that doesn't exist, it shows "Stopped": remove it (that doesn't delete files).

## Opening the VM's web UI

The VM's Syncthing UI listens on `localhost:8384` only. Open it through an SSH tunnel:

```bash
ssh -L 8385:localhost:8384 <VM_USER>@<VM_IP> -N   # then browse http://localhost:8385
```

[`session-scripts/sync-ui-start.sh`](session-scripts/sync-ui-start.sh) wraps this.

## When the tunnel hangs

If SSH is limited to known IPs and the laptop's public IP changed (new network, ISP), the tunnel waits silently while Syncthing keeps working on 22000. Fix: add your current IP ("My IP") to the SSH rule of the VM's security group. Longer term: SSM Session Manager, Tailscale, or an ISP range.

## Conflicts

`*.sync-conflict-*` files mean the same file changed on two machines. Compare with the current file before deleting. For files that one app keeps open (e.g. a chat log), use one machine at a time.
