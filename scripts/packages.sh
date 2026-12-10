#!/usr/bin/env bash
# Install base packages (and Homebrew on macOS).
set -euo pipefail
source "$(dirname "$0")/lib.sh"

if [ "$OS" = mac ]; then
  if ! xcode-select -p >/dev/null 2>&1; then
    info "Installing Xcode Command Line Tools (finish the GUI prompt, then re-run)"
    xcode-select --install || true
    exit 1
  fi
  if ! has brew; then
    info "Installing Homebrew"
    NONINTERACTIVE=1 /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    load_brew || die "Homebrew installed but not found"
  fi
  brew update
fi

info "Installing base packages ($OS)"
common="git curl wget zsh vim tmux unzip"
if [ "$OS" = mac ]; then
  brew install $common
else
  as_root apt-get update
  as_root apt-get upgrade -y
  as_root apt-get install -y $common build-essential ca-certificates fontconfig xz-utils
fi
