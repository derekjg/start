#!/usr/bin/env bash
# Install the starship prompt and JetBrainsMono Nerd Font for its powerline-style glyphs.
set -euo pipefail
source "$(dirname "$0")/lib.sh"

# --- starship ---
if has starship; then
  info "starship already installed ($(starship --version | head -1))"
elif [ "$OS" = mac ]; then
  info "Installing starship"
  brew install starship
else
  info "Installing starship into $LOCAL_BIN"
  curl -fsSL https://starship.rs/install.sh | sh -s -- --yes --bin-dir "$LOCAL_BIN"
fi

# --- Nerd Font ---
case "$OS" in
  mac)
    if brew list --cask font-jetbrains-mono-nerd-font >/dev/null 2>&1; then
      info "JetBrainsMono Nerd Font already installed"
    else
      info "Installing JetBrainsMono Nerd Font"
      brew install --cask font-jetbrains-mono-nerd-font || warn "could not install JetBrainsMono Nerd Font"
    fi
    ;;
  linux)
    font_dir="$HOME/.local/share/fonts/JetBrainsMonoNerdFont"
    if [ -d "$font_dir" ]; then
      info "JetBrainsMono Nerd Font already installed"
    else
      info "Installing JetBrainsMono Nerd Font into $font_dir"
      tmp="$(mktemp -d)"
      curl -fsSL -o "$tmp/font.tar.xz" \
        https://github.com/ryanoasis/nerd-fonts/releases/latest/download/JetBrainsMono.tar.xz
      mkdir -p "$font_dir"
      tar -xJf "$tmp/font.tar.xz" -C "$font_dir"
      rm -rf "$tmp"
      fc-cache -f "$font_dir" >/dev/null
    fi
    ;;
  wsl)
    warn "WSL: install JetBrainsMono Nerd Font on Windows (see README)."
    ;;
esac
