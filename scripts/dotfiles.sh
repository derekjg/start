#!/usr/bin/env bash
# Symlink every file under home/ into $HOME at the same relative path.
# Existing files are moved aside to <file>.bak.<timestamp>. Re-running is safe.
set -euo pipefail
source "$(dirname "$0")/lib.sh"

src_root="$START_ROOT/home"
stamp="$(date +%Y%m%d%H%M%S)"

info "Linking dotfiles from $src_root into $HOME"
cd "$src_root"
find . -type f ! -name '.DS_Store' | sed 's|^\./||' | sort | while IFS= read -r rel; do
  src="$src_root/$rel"
  dst="$HOME/$rel"

  if [ -L "$dst" ] && [ "$(readlink "$dst")" = "$src" ]; then
    continue  # already linked
  fi
  if [ -e "$dst" ] || [ -L "$dst" ]; then
    echo "  backup $dst -> $dst.bak.$stamp"
    mv "$dst" "$dst.bak.$stamp"
  fi
  echo "  link   $dst"
  mkdir -p "$(dirname "$dst")"
  ln -s "$src" "$dst"
done

# ssh wants ~/.ssh private
if [ -d "$HOME/.ssh" ]; then chmod 700 "$HOME/.ssh"; fi
