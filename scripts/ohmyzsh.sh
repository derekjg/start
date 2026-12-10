#!/usr/bin/env bash
# Install (or update) oh-my-zsh plus the autosuggestions and syntax-highlighting plugins.
# Plain git clones, so re-running just pulls the latest.
set -euo pipefail
source "$(dirname "$0")/lib.sh"

ZSH_DIR="$HOME/.oh-my-zsh"   # .zshrc loads it from here
PLUGINS="$ZSH_DIR/custom/plugins"

clone_or_pull() {  # <repo-url> <dir>
  if [ -d "$2/.git" ]; then
    info "Updating $(basename "$2")"
    git -C "$2" pull --ff-only -q || warn "could not update $2"
  else
    info "Cloning $(basename "$2")"
    git clone -q --depth 1 "$1" "$2"
  fi
}

# Clone directly rather than running the oh-my-zsh installer, which would
# rewrite ~/.zshrc and try to chsh; our .zshrc and shell.sh handle those.
clone_or_pull https://github.com/ohmyzsh/ohmyzsh.git "$ZSH_DIR"
clone_or_pull https://github.com/zsh-users/zsh-autosuggestions.git "$PLUGINS/zsh-autosuggestions"
clone_or_pull https://github.com/zsh-users/zsh-syntax-highlighting.git "$PLUGINS/zsh-syntax-highlighting"
