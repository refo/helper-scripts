#!/usr/bin/env bash
set -euo pipefail

REPO_BASE="https://raw.githubusercontent.com/refo/helper-scripts/main/scripts"
INSTALL_DIR="$HOME/.local/bin"

echo "================================================================"
echo "  DISCLAIMER: These scripts are provided as-is, with no"
echo "  warranty. You are responsible for reviewing and understanding"
echo "  any script before installing it. Use at your own risk."
echo "================================================================"
echo ""
read -rp "Continue? [y/N] " confirm </dev/tty
if [[ ! "$confirm" =~ ^[Yy]$ ]]; then
  echo "Aborted."
  exit 0
fi
echo ""

usage() {
  echo "Usage: install.sh <script-name> [script-name ...]"
  echo ""
  echo "Available scripts:"
  echo "  claude-hub  - Launch Claude Code with a custom API endpoint"
  echo ""
  echo "Example:"
  echo "  curl -fsSL https://raw.githubusercontent.com/refo/helper-scripts/main/install.sh | bash -s -- claude-hub"
}

if [[ $# -eq 0 ]]; then
  usage
  exit 1
fi

mkdir -p "$INSTALL_DIR"

for script in "$@"; do
  echo "Installing $script..."
  if curl -fsSL "$REPO_BASE/$script" -o "$INSTALL_DIR/$script"; then
    chmod +x "$INSTALL_DIR/$script"
    echo "  Installed to $INSTALL_DIR/$script"
  else
    echo "  Error: Failed to download '$script'. Check the script name."
    exit 1
  fi
done

# Ensure install dir is in PATH
if [[ ":$PATH:" != *":$INSTALL_DIR:"* ]]; then
  echo ""
  echo "$INSTALL_DIR is not in your PATH."

  # Detect shell rc file
  case "$(basename "${SHELL:-/bin/bash}")" in
    zsh)  RC_FILE="$HOME/.zshrc" ;;
    bash)
      if [[ -f "$HOME/.bash_profile" ]]; then
        RC_FILE="$HOME/.bash_profile"
      else
        RC_FILE="$HOME/.bashrc"
      fi
      ;;
    *)    RC_FILE="$HOME/.profile" ;;
  esac

  EXPORT_LINE='export PATH="$HOME/.local/bin:$PATH"'

  # Check if already in rc file (but not yet active in current session)
  if grep -qF '.local/bin' "$RC_FILE" 2>/dev/null; then
    echo "Already in $RC_FILE but not active in current session."
    echo "Restart your shell or run: source $RC_FILE"
  else
    read -rp "Add to $RC_FILE? [Y/n] " answer </dev/tty
    answer="${answer:-Y}"
    if [[ "$answer" =~ ^[Yy]$ ]]; then
      echo "" >> "$RC_FILE"
      echo "$EXPORT_LINE" >> "$RC_FILE"
      echo "Added to $RC_FILE. Restart your shell or run: source $RC_FILE"
    else
      echo "Skipped. Add manually:"
      echo "  $EXPORT_LINE"
    fi
  fi
fi

echo ""
echo "Done!"
