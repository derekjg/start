# Shared helpers for the setup scripts. Source this; don't execute it.
# Must stay compatible with bash 3.2 (macOS default).

START_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

if [ -t 1 ]; then
  _c_blue=$'\033[1;34m'; _c_yellow=$'\033[1;33m'; _c_red=$'\033[1;31m'; _c_off=$'\033[0m'
else
  _c_blue=''; _c_yellow=''; _c_red=''; _c_off=''
fi

info() { printf '%s==>%s %s\n' "$_c_blue" "$_c_off" "$*"; }
warn() { printf '%swarn:%s %s\n' "$_c_yellow" "$_c_off" "$*" >&2; }
die()  { printf '%serror:%s %s\n' "$_c_red" "$_c_off" "$*" >&2; exit 1; }

has() { command -v "$1" >/dev/null 2>&1; }

# OS detection: sets OS to one of mac | linux | wsl
detect_os() {
  case "$(uname -s)" in
    Darwin) OS=mac ;;
    Linux)
      if grep -qi microsoft /proc/version 2>/dev/null; then OS=wsl; else OS=linux; fi ;;
    *) die "unsupported OS: $(uname -s)" ;;
  esac
  export OS
}

# Linux package manager: sets PKG to apt | dnf | pacman | zypper (empty on mac)
detect_pkg() {
  PKG=''
  if [ "$OS" = mac ]; then return; fi
  for p in apt-get dnf pacman zypper; do
    if has "$p"; then PKG="${p%-get}"; break; fi
  done
  [ -n "$PKG" ] || die "no supported package manager found (apt, dnf, pacman, zypper)"
  export PKG
}

# Run as root when needed
as_root() {
  if [ "$(id -u)" -eq 0 ]; then "$@"; else sudo "$@"; fi
}

# Put Homebrew on PATH for this process if it's installed but not yet on PATH
load_brew() {
  local b
  for b in /opt/homebrew/bin/brew /usr/local/bin/brew; do
    if [ -x "$b" ]; then eval "$("$b" shellenv)"; return 0; fi
  done
  return 1
}

# Install packages with the native package manager.
# Usage: pkg_install <pkg>...
pkg_install() {
  case "$OS:$PKG" in
    mac:*)      brew install "$@" ;;
    *:apt)      as_root apt-get install -y "$@" ;;
    *:dnf)      as_root dnf install -y "$@" ;;
    *:pacman)   as_root pacman -S --needed --noconfirm "$@" ;;
    *:zypper)   as_root zypper install -y "$@" ;;
  esac
}

export LOCAL_BIN="$HOME/.local/bin"
mkdir -p "$LOCAL_BIN"
case ":$PATH:" in *":$LOCAL_BIN:"*) ;; *) PATH="$LOCAL_BIN:$PATH" ;; esac

detect_os
detect_pkg
if [ "$OS" = mac ]; then load_brew || true; fi
