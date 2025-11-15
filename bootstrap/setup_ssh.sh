#!/bin/bash

set -e

# SSH key setup script
SSH_DIR="$HOME/.ssh"
KEY_NAME="id_ed25519"
KEY_PATH="$SSH_DIR/$KEY_NAME"

# Create .ssh directory if it doesn't exist
mkdir -p "$SSH_DIR"
chmod 700 "$SSH_DIR"

# Generate SSH key if it doesn't exist
if [ -f "$KEY_PATH" ] && [ -f "$KEY_PATH.pub" ]; then
    echo "✅ SSH key pair already exists. Public key location: $KEY_PATH.pub"
    pbcopy < "$KEY_PATH.pub"
    echo "✅ Public key copied to clipboard."
else
    echo "⚙️ Generating new SSH key..."
    ssh-keygen -t ed25519 -f "$KEY_PATH" -N "" -C "kairkanuly@gmail.com"
    echo "SSH key generated successfully"

    # Set correct permissions
    chmod 600 "$KEY_PATH"
    chmod 644 "$KEY_PATH.pub"

    # Start SSH agent and add key
    eval "$(ssh-agent -s)"
    ssh-add "$KEY_PATH"

    echo "✅ SSH setup complete!"
    echo "Public key location: $KEY_PATH.pub"
    pbcopy < "$KEY_PATH.pub"
    echo "✅ Public key copied to clipboard."
fi
