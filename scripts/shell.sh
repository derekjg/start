#!/usr/bin/env bash
# Make zsh the default login shell.
set -euo pipefail
source "$(dirname "$0")/lib.sh"

has zsh || die "zsh not installed; run scripts/packages.sh first"
zsh_path="$(command -v zsh)"

current="$(
  if [ "$OS" = mac ]; then dscl . -read "/Users/$USER" UserShell | awk '{print $2}'
  else getent passwd "$USER" | cut -d: -f7; fi
)"

if [ "$current" = "$zsh_path" ]; then
  info "Default shell is already $zsh_path"
  exit 0
fi

if ! grep -qx "$zsh_path" /etc/shells; then
  info "Adding $zsh_path to /etc/shells"
  echo "$zsh_path" | as_root tee -a /etc/shells >/dev/null
fi

info "Changing default shell to $zsh_path (may ask for your password)"
chsh -s "$zsh_path" || warn "chsh failed; run manually: chsh -s $zsh_path"
