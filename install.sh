#!/usr/bin/env bash
# Set up a new machine (macOS, Linux, or WSL). Runs every step.
set -euo pipefail

cd "$(dirname "$0")"
source scripts/lib.sh

STEPS="packages dotfiles shell ohmyzsh prompt python"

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

info "Detected OS: $OS"
info "Steps:"
for s in $STEPS; do printf '  %-10s %s\n' "$s" "$(describe "$s")"; done

for s in $STEPS; do
  echo
  info "Step: $s — $(describe "$s")"
  bash "scripts/$s.sh"
done

echo
info "Done. Open a new terminal (or run: exec zsh) to pick up changes."
info "Private/per-machine shell settings go in ~/.config/shell/local.sh"
