#!/usr/bin/env bash
# Install the starship prompt and a Nerd Font for its powerline-style glyphs.
set -euo pipefail
source "$(dirname "$0")/lib.sh"

FONT="${NERD_FONT:-JetBrainsMono}"                       # release asset name, see https://www.nerdfonts.com/font-downloads
FONT_CASK="${NERD_FONT_CASK:-font-jetbrains-mono-nerd-font}" # Homebrew cask (macOS)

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
    cask="$FONT_CASK"
    if brew list --cask "$cask" >/dev/null 2>&1; then
      info "$FONT Nerd Font already installed"
    else
      info "Installing $FONT Nerd Font"
      brew install --cask "$cask" || warn "could not install $cask"
    fi
    ;;
  linux)
    font_dir="$HOME/.local/share/fonts/${FONT}NerdFont"
    if [ -d "$font_dir" ]; then
      info "$FONT Nerd Font already installed"
    else
      info "Installing $FONT Nerd Font into $font_dir"
      tmp="$(mktemp -d)"
      curl -fsSL -o "$tmp/font.tar.xz" \
        "https://github.com/ryanoasis/nerd-fonts/releases/latest/download/${FONT}.tar.xz"
      mkdir -p "$font_dir"
      tar -xJf "$tmp/font.tar.xz" -C "$font_dir"
      rm -rf "$tmp"
      has fc-cache && fc-cache -f "$font_dir" >/dev/null
    fi
    ;;
  wsl)
    warn "WSL: fonts are rendered by Windows. Install '$FONT Nerd Font' on Windows"
    warn "  (https://www.nerdfonts.com/font-downloads, or: winget install DEVCOM.JetBrainsMonoNerdFont)"
    warn "  then select it in Windows Terminal > Settings > Profile > Appearance."
    ;;
esac

if [ "$OS" != wsl ]; then info "Set your terminal's font to '$FONT Nerd Font' to see prompt icons."; fi
exit 0
