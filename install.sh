#!/usr/bin/env bash
# Install herdlaunch: Herdr project picker (local ~/Work folders + GitHub).
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "==> Installing herdlaunch script to ~/.local/bin"
mkdir -p "$HOME/.local/bin"
install -m 0755 "$REPO_DIR"/bin/* "$HOME/.local/bin/"

echo "==> Installing menu entry to ~/.local/share/applications"
mkdir -p "$HOME/.local/share/applications"
install -m 0644 "$REPO_DIR"/applications/*.desktop "$HOME/.local/share/applications/"

# Legacy name from before the rename — remove so it doesn't show twice.
rm -f "$HOME/.local/share/applications/Herdr Project.desktop"

update-desktop-database "$HOME/.local/share/applications" 2>/dev/null || true

echo "==> Done. Find 'herdlaunch' with SUPER + SPACE."
