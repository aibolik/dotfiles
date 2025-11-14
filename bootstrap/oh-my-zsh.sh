#!/usr/bin/env bash
set -e

# Ensure zsh exists
if ! command -v zsh &>/dev/null; then
  echo "⚙️  Installing zsh first..."
  if [ "$(uname -s)" = "Darwin" ]; then
    brew install zsh
  elif [ -f /etc/debian_version ]; then
    sudo apt update && sudo apt install -y zsh
  else
    echo "❌ Unsupported OS. Please install zsh manually."
    exit 1
  fi
fi

# Install oh-my-zsh if not already installed
if [ ! -d "$HOME/.oh-my-zsh" ]; then
  echo "⚙️  Installing Oh My Zsh..."
  # Official installer runs interactively, so we make it non-interactive:
  RUNZSH=no CHSH=no KEEP_ZSHRC=yes \
    sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
  echo "✅ Oh My Zsh installed."
else
  echo "✅ Oh My Zsh already installed. Skipping."
fi

# Optional: Set Zsh as default shell
if [ "$SHELL" != "$(command -v zsh)" ]; then
  echo "🔄 Changing default shell to zsh..."
  chsh -s "$(command -v zsh)"
fi