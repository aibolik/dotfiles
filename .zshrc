# -----------------------------------------------------
# OH-MY-ZSH INITIALIZATION
#
# For full list of options(plugins, theme, etc.) visit the oh-my-zsh wiki:
# https://github.com/ohmyzsh/ohmyzsh/wiki
#
# -----------------------------------------------------
export ZSH="$HOME/.oh-my-zsh"

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time Oh My Zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
ZSH_THEME="robbyrussell"

# Plugins
plugins=(
  git
  yarn
  node
  web-search
  macos
)

source $ZSH/oh-my-zsh.sh

# --------------------------
# Keybindings
# --------------------------

# Enable Option/Alt arrow keys for word navigation
bindkey "^[b" backward-word   # Option+Left
bindkey "^[f" forward-word    # Option+Right

# Optional: Ctrl + A/E for line start/end (should already work)
bindkey "^A" beginning-of-line
bindkey "^E" end-of-line
