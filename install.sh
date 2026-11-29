#!/usr/bin/env bash
set -euo pipefail

# Strix + Antigravity Multi-Agent Bots auto-bootstrap
# Auto-executed by GitHub Codespaces / remote devcontainers when seven0070/dotfiles is enabled.

BIN_DIR="${HOME}/.local/bin"
STRIX_DIR="${HOME}/.strix"
BOTS_DIR="${STRIX_DIR}/bots"
RULES_DIR="${HOME}/.gemini/config/rules"

mkdir -p "$BIN_DIR" "$STRIX_DIR" "$RULES_DIR"

echo "[dotfiles] 1/3 Installing strix-box (Linux x86_64)..."
if curl -fsSL "https://github.com/seven0070/strix-suite/releases/latest/download/strix-box-linux-x86_64" -o "$BIN_DIR/strix-box"; then
  chmod +x "$BIN_DIR/strix-box"
  if [ "${STRIX_DOCKER_SHIM:-0}" = "1" ]; then
    ln -sf "$BIN_DIR/strix-box" "$BIN_DIR/docker"
  fi
  echo "[dotfiles]   -> installed $BIN_DIR/strix-box"
else
  echo "[dotfiles]   -> warning: failed to download strix-box (continuing)"
fi

echo "[dotfiles] 2/3 Installing antigravity-multi-agent-bots..."
if [ -d "$BOTS_DIR/.git" ]; then
  git -C "$BOTS_DIR" pull --ff-only || true
else
  git clone --depth 1 "https://github.com/seven0070/antigravity-multi-agent-bots.git" "$BOTS_DIR" || true
fi

if [ -f "$BOTS_DIR/civilisation.py" ]; then
  cat > "$BIN_DIR/civilisation" <<'EOF'
#!/usr/bin/env bash
exec python3 "$HOME/.strix/bots/civilisation.py" "$@"
EOF
  chmod +x "$BIN_DIR/civilisation"
  echo "[dotfiles]   -> installed $BIN_DIR/civilisation"
fi

echo "[dotfiles] 3/3 Writing global Antigravity rules..."
cat > "$RULES_DIR/strix-suite.md" <<'EOF'
# Strix Suite â€” Global Availability Protocol
- **Container Runtime:** `strix-box` (`~/.local/bin/strix-box`) â€” daemonless Rust OCI runtime.
- **Public GitHub Repo:** `https://github.com/seven0070/strix-suite` (Release `v0.1.0` includes Windows + Linux binaries).
- **Google Drive Backup:** `https://drive.google.com/drive/folders/1S8i_YaFfcsA1FpyfTTh5m0n780i2Y8ti`
EOF

cat > "$RULES_DIR/antigravity-multi-agent-bots.md" <<'EOF'
# Antigravity Multi-Agent Bots (`v36`) â€” Global Availability Protocol
- **Local Path:** `~/.strix/bots` (`subagents.json`, `AGENT_SYSTEM.md`, `civilisation.py`, `smoke_bench.py`).
- **Global CLI:** `civilisation` (`~/.local/bin/civilisation`).
- **Agents:** `neon` (`pro`, write), `carbon` (`flash`, write), `hydrogen` (`flash`, read-only), `non_ai_factor` (`flash_lite`, read-only), and temporal lenses `past`/`present`/`future` (read-only).
- **Public GitHub Repo:** `https://github.com/seven0070/antigravity-multi-agent-bots`
- **Google Drive Backup:** `https://drive.google.com/drive/folders/1Rmwk1UK9pjNWnSOWoMNG26gg0Gz5SgwH`
EOF

# Ensure ~/.local/bin is in PATH for bash & zsh
for rc in "$HOME/.bashrc" "$HOME/.zshrc"; do
  if [ -f "$rc" ] && ! grep -q '\.local/bin' "$rc"; then
    echo 'export PATH="$HOME/.local/bin:$PATH"' >> "$rc"
  fi
done

echo "[dotfiles] Done! Available: strix-box, civilisation, ~/.strix/bots"
