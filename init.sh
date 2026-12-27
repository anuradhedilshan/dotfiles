#!/usr/bin/env bash

set -euo pipefail

LOG_FILE="arch-init.log"
PACKAGES=(
  git
  base-devel
  curl
  wget
  vim
  nvim
  tree-sitter-cli
  mpv
  zathura
  zathura-pdf-poppler 
  btop
  thermald
)

SETUP_SCRIPT="./.config/anuradhe_arch/setup-patches.sh"

exec > >(tee -a "$LOG_FILE") 2>&1

echo "=== Arch Initialization Started ==="

# Ensure running as root
if [[ "$EUID" -ne 0 ]]; then
  echo "Error: This script must be run as root."
  exit 1
fi

# Sync and update system
echo "Updating system..."
pacman -Syu --noconfirm

# Install required packages
echo "Installing packages..."
pacman -S --needed --noconfirm "${PACKAGES[@]}"

# Validate installations
echo "Validating installed packages..."
for pkg in "${PACKAGES[@]}"; do
  if ! pacman -Qi "$pkg" >/dev/null 2>&1; then
    echo "Package installation failed: $pkg"
    exit 1
  fi
done

echo "All packages installed successfully."

# Symlink universal AI agent rules (~/.agents/AGENTS.md) to all agents
TARGET_USER="${SUDO_USER:-$USER}"
TARGET_HOME="$(getent passwd "$TARGET_USER" | cut -d: -f6)"
UNIVERSAL_RULES="$TARGET_HOME/.agents/AGENTS.md"
AGENT_RULE_TARGETS=(
  "$TARGET_HOME/.claude/CLAUDE.md"
  "$TARGET_HOME/.codex/AGENTS.md"
  "$TARGET_HOME/.config/opencode/AGENTS.md"
  "$TARGET_HOME/.gemini/config/AGENTS.md"
)

if [[ -f "$UNIVERSAL_RULES" ]]; then
  echo "Symlinking universal AI agent rules..."
  for target in "${AGENT_RULE_TARGETS[@]}"; do
    runuser -u "$TARGET_USER" -- mkdir -p "$(dirname "$target")"
    runuser -u "$TARGET_USER" -- ln -sfn "$UNIVERSAL_RULES" "$target"
    echo "  Linked $target -> $UNIVERSAL_RULES"
  done
else
  echo "Warning: Universal rules file not found at $UNIVERSAL_RULES; skipping agent symlinks."
fi

# Run setup script
if [[ -f "$SETUP_SCRIPT" ]]; then
  echo "Executing setup-patches.sh..."
  chmod +x "$SETUP_SCRIPT"
  "$SETUP_SCRIPT"
else
  echo "Error: setup-patches.sh not found."
  exit 1
fi

echo "=== Arch Initialization Completed Successfully ==="
