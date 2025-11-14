#!/usr/bin/env bash

# Go to the script's directory
cd "$HOME/.dotfiles" || exit

set -e

# echo "→ Updating dotfiles repo…"
# git pull origin main

function doIt() {
    echo "→ Syncing dotfiles to your home directory…"

    rsync --exclude ".git/" \
          --exclude ".DS_Store" \
          --exclude "bootstrap/" \
          --exclude "manual/" \
          --exclude "README.md" \
          --exclude "LICENSE" \
          --exclude ".macos" \
          -avh --no-perms . ~

    echo "✅ Synced dotfiles"
    echo "→ Reloading shell configuration…"
    # Reload depending on your shell
    if [ -n "$ZSH_VERSION" ]; then
        source ~/.zshrc
    fi

    echo "✅ Done!"
}


# Install homebrew
source ./bootstrap/brew.sh

# Install oh-my-zsh
source ./bootstrap/oh-my-zsh.sh


# Sync files (prompt safely)
if [[ "$1" == "--force" || "$1" == "-f" ]]; then
    doIt
else
    read -rp "⚠️  This may overwrite files in your home directory. Continue? (y/n) " -n 1 REPLY
    echo ""
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        doIt
    else
        echo "Canceled."
    fi
fi

unset doIt


# MacOS settings

echo "→ MacOS settings"
source ./bootstrap/.macos
echo "✅ MacOS settings applied"
