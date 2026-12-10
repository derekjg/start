#!/usr/bin/env bash
# Install uv, a uv-managed Python, and global CLI tools.
set -euo pipefail
source "$(dirname "$0")/lib.sh"

# Global tools installed with `uv tool install` (each gets its own isolated venv).
UV_TOOLS="ruff ipython pre-commit"

if has uv; then
  info "uv already installed; updating"
  uv self update 2>/dev/null || true   # no-op/fails if uv came from a package manager
else
  info "Installing uv into $LOCAL_BIN"
  # Our shell config already puts ~/.local/bin on PATH, so don't let the installer edit rc files.
  curl -LsSf https://astral.sh/uv/install.sh | env UV_INSTALL_DIR="$LOCAL_BIN" UV_NO_MODIFY_PATH=1 sh
fi

info "Installing latest Python via uv"
# --default also puts `python` and `python3` shims in ~/.local/bin
uv python install --default 2>/dev/null \
  || uv python install --preview --default 2>/dev/null \
  || uv python install

for tool in $UV_TOOLS; do
  info "uv tool install $tool"
  uv tool install --upgrade "$tool"
done

info "Python ready: $(uv run --no-project python --version)"
