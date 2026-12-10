#!/usr/bin/env bash
# Set up a new machine (macOS, Linux, or WSL).
#
#   ./install.sh                 run every step
#   ./install.sh dotfiles python run only the named steps
#   ./install.sh --list          show steps
set -euo pipefail

cd "$(dirname "$0")"
source scripts/lib.sh

ALL_STEPS="packages dotfiles shell ohmyzsh prompt python"

describe() {
  case "$1" in
    packages) echo "base packages (git, curl, zsh, vim, tmux...) and Homebrew on macOS" ;;
    dotfiles) echo "symlink home/ into \$HOME (backs up existing files)" ;;
    shell)    echo "make zsh the default shell" ;;
    ohmyzsh)  echo "oh-my-zsh + zsh-autosuggestions + zsh-syntax-highlighting" ;;
    prompt)   echo "starship prompt + Nerd Font" ;;
    python)   echo "uv, latest Python, global tools (ruff, ipython, pre-commit)" ;;
  esac
}

if [ "${1:-}" = "--list" ] || [ "${1:-}" = "-h" ] || [ "${1:-}" = "--help" ]; then
  echo "Usage: $0 [step...]"
  for s in $ALL_STEPS; do printf '  %-10s %s\n' "$s" "$(describe "$s")"; done
  exit 0
fi

steps="${*:-$ALL_STEPS}"
for s in $steps; do
  case " $ALL_STEPS " in *" $s "*) ;; *) die "unknown step: $s (see --list)" ;; esac
done

info "Detected OS: $OS${PKG:+ ($PKG)}"
for s in $steps; do
  echo
  info "Step: $s — $(describe "$s")"
  case "$s" in
    dotfiles) bash scripts/dotfiles.sh ;;
    *)        bash "scripts/$s.sh" ;;
  esac
done

echo
info "Done. Open a new terminal (or run: exec zsh) to pick up changes."
info "Private/per-machine shell settings go in ~/.config/shell/local.sh"
