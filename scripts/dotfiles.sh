#!/usr/bin/env bash
# Symlink every file under home/ into $HOME at the same relative path.
# Existing files are moved aside to <file>.bak.<timestamp>. Re-running is safe.
#
#   scripts/dotfiles.sh           link everything
#   scripts/dotfiles.sh -n        dry run: show what would change
set -euo pipefail
source "$(dirname "$0")/lib.sh"

dry=0
[ "${1:-}" = "-n" ] && dry=1

src_root="$START_ROOT/home"
stamp="$(date +%Y%m%d%H%M%S)"

run() { if [ "$dry" -eq 1 ]; then echo "  would: $*"; else "$@"; fi; }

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
    run mv "$dst" "$dst.bak.$stamp"
  fi
  echo "  link   $dst"
  run mkdir -p "$(dirname "$dst")"
  run ln -s "$src" "$dst"
done
