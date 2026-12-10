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

info "Installing base packages ($OS${PKG:+/$PKG})"
common="git curl zsh vim tmux unzip"
case "$OS:$PKG" in
  mac:*)     pkg_install $common wget ;;
  *:apt)     as_root apt-get update
             pkg_install $common wget build-essential ca-certificates fontconfig ;;
  *:dnf)     pkg_install $common wget gcc gcc-c++ make fontconfig ;;
  *:pacman)  as_root pacman -Sy
             pkg_install $common wget base-devel fontconfig ;;
  *:zypper)  pkg_install $common wget gcc gcc-c++ make fontconfig ;;
esac
