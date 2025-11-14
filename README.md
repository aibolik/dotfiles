# aibolik dotfiles

## Init script

`boostrap/init.sh` does

- Install `homebrew` if not installed
- Set up `oh-my-zsh` if not set up
- Copies dotfiles and sources them:
  - .zshrc
- Applies some macos defaults (`.macos`)


# Manual steps

## iTerm2 key bindings

- Open iTerm Preferences -> Profiles -> Keys -> Key Bindings
- Import presets
- Select `manual/key-bindings.itermkeymap` file

### Keeping it in sync

Whenever key bindings are updated, just export it and upsert the file `manual/key-bindings.itermkeymap`