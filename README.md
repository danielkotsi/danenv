# danenv — danielkotsi's developer environment

A self-contained Fedora-based container environment with Neovim, tmux, yazi, opencode, and your personal configs — all wired together for a seamless terminal-first dev experience.

## Quick start

```bash
git clone <your-dotfiles-repo> ~/danenv
cd ~/danenv
./run.sh
```

## What's inside

| Tool | Purpose |
|------|---------|
| Neovim v0.11.4 | Editor, with your personal config mounted at `~/.config/nvim` |
| tmux | Terminal multiplexer, config from `~/.tmux` |
| yazi | Terminal file manager, config from `~/.config/yazi` |
| opencode-ai | AI coding assistant, config from `~/.config/opencode/` |
| git, node, npm, go, lua | Language runtimes & tooling |
| docker (host socket) | Build and run containers from inside the container |
| psql, redis, sqlite | Database clients |
| wget, unzip | General utilities |

## Volumes

| Host path | Container path | Purpose |
|-----------|----------------|---------|
| `~/danenv/config/` | `/root/config/` | Entrypoint & shared scripts |
| `~/danenv/config/nvim/` | `/root/.config/nvim/` | Neovim config |
| `~/danenv/config/yazi/` | `/root/.config/yazi/` | Yazi config |
| `~/danenv/config/tmux/` | `/root/.tmux/` | tmux config |
| `/var/run/docker.sock` | `/var/run/docker.sock` | Docker-outside-of-Docker |
| `~/danenv/config/opencode.json` | `/root/.config/opencode/opencode.json` | opencode settings |
| `~/danenv/config/AGENTS.md` | `/root/.config/opencode/AGENTS.md` | opencode agents config |
| `~/danenv/pdf/` | `/root/Projects/pdf/` | Project directory (example) |

## Build & run

```bash
podman build -t docker.io/danielkotsi/danenvbase:latest .
podman push docker.io/danielkotsi/danenvbase:latest   # optional
./run.sh
```

The entrypoint at `/root/config/entrypoint.sh` runs on container start. Edit it on your host at `~/danenv/config/entrypoint.sh` to set up your shell, environment variables, or startup programs.

## Notes

- `--network=host` gives the container direct access to the host network (useful for database clients and local servers).
- `--security-opt label=disable` avoids SELinux label conflicts on mounted volumes.
- The container runs as root by default — your host UID mapping is handled through the volume mounts.
