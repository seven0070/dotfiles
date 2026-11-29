# Sanath's Remote Workspace Dotfiles (`strix-suite` + `antigravity-multi-agent-bots`)

Automatically provisions every new remote Linux workspace (GitHub Codespaces, devcontainers, SSH VMs) with:
- **`strix-box`** (`~/.local/bin/strix-box`) — daemonless Rust OCI container engine from [`seven0070/strix-suite`](https://github.com/seven0070/strix-suite)
- **`antigravity-multi-agent-bots`** (`~/.strix/bots` + `~/.local/bin/civilisation`) — `v36` 2-bot cell multi-agent system from [`seven0070/antigravity-multi-agent-bots`](https://github.com/seven0070/antigravity-multi-agent-bots)
- **Global Antigravity Rules** (`~/.gemini/config/rules/strix-suite.md` and `antigravity-multi-agent-bots.md`)

## Automatic Setup on GitHub Codespaces
1. Open https://github.com/settings/codespaces
2. Check **Automatically install dotfiles**
3. Select **`seven0070/dotfiles`**

Every new remote workspace (including `gt` or any future repo) will run `install.sh` automatically on creation.

## Manual One-Line Bootstrap
- **Linux / Codespaces / WSL2:**
  ```bash
  curl -fsSL https://raw.githubusercontent.com/seven0070/dotfiles/main/install.sh | bash
  ```
- **Windows (PowerShell):**
  ```powershell
  irm https://raw.githubusercontent.com/seven0070/dotfiles/main/bootstrap.ps1 | iex
  ```
