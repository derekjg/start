#!/usr/bin/env bash
# Create a new uv-based Python project from templates/python.
#
#   scripts/new-python-project.sh ~/code/my-tool
set -euo pipefail
source "$(dirname "$0")/lib.sh"

[ $# -eq 1 ] || die "usage: $0 <project-dir>"
dest="$1"
name="$(basename "$dest")"
pkg="$(echo "$name" | tr '[:upper:]-' '[:lower:]_')"

[ -e "$dest" ] && die "$dest already exists"
has uv || die "uv not installed; run: ./install.sh python"

info "Creating $dest (project: $name, package: $pkg)"
cp -R "$START_ROOT/templates/python" "$dest"
mv "$dest/src/__PKG__" "$dest/src/$pkg"

# Fill placeholders (portable in-place edit: works with BSD and GNU sed)
grep -rl '__NAME__\|__PKG__' "$dest" | while IFS= read -r f; do
  sed -e "s/__NAME__/$name/g" -e "s/__PKG__/$pkg/g" "$f" > "$f.tmp" && mv "$f.tmp" "$f"
done

cd "$dest"
git init -q
uv sync
info "Ready: cd $dest && uv run $name"
