#!/usr/bin/env bash

# Abort on error
set -e

echo "Checking if Homebrew is already installed..."

if ! command -v brew &>/dev/null; then
  echo "Installing Homebrew..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

  echo "Adding Homebrew to PATH..."
  {
    echo ''
    echo 'eval "$(/opt/homebrew/bin/brew shellenv)"'
  } >> "$HOME/.zprofile"

  eval "$(/opt/homebrew/bin/brew shellenv)"

  echo "✅ Homebrew installed and configured!"
else
  echo "Homebrew already installed!"
fi

BREW_PREFIX=$(brew --prefix)

brew --version

# Prompt to install additional Homebrew packages
read -r -p "Would you like to install additional Homebrew packages? [y/N] " install_more
if [[ "$install_more" =~ ^[Yy]$ ]]; then
  brew update

  # Install DB Browser for SQLite
  brew install --cask db-browser-for-sqlite
fi
