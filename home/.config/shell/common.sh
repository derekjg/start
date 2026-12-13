# Shared config for bash and zsh. Sourced from ~/.bashrc and ~/.zshrc.
# Managed by the `start` repo; put machine-specific or private settings in
# ~/.config/shell/local.sh (not tracked).

# ---- PATH ----
path_prepend() {
  [ -d "$1" ] || return 0
  case ":$PATH:" in *":$1:"*) ;; *) PATH="$1:$PATH" ;; esac
}

# Homebrew (macOS Apple Silicon / Intel)
if [ -z "${HOMEBREW_PREFIX:-}" ]; then
  for _b in /opt/homebrew/bin/brew /usr/local/bin/brew; do
    if [ -x "$_b" ]; then eval "$("$_b" shellenv)"; break; fi
  done
  unset _b
fi

path_prepend "$HOME/.local/bin"   # uv, uv tools
export PATH

# ---- Environment ----
export EDITOR=vim
export VISUAL=vim
export PAGER=less
export LESS='-R -F -X'
export UV_PYTHON_PREFERENCE=managed

# ---- Aliases ----
if ls --color=auto / >/dev/null 2>&1; then
  alias ls='ls --color=auto'
else
  export CLICOLOR=1   # BSD ls (macOS)
fi
alias ll='ls -lAh'
alias la='ls -A'
alias ..='cd ..'
alias ...='cd ../..'
alias grep='grep --color=auto'
alias gs='git status'
alias gd='git diff'
alias gl='git log --oneline --graph --decorate -20'

# Activate the nearest .venv in this directory or a parent
venv() {
  local d="$PWD"
  while [ "$d" != "/" ]; do
    if [ -f "$d/.venv/bin/activate" ]; then . "$d/.venv/bin/activate"; return; fi
    d="$(dirname "$d")"
  done
  echo "no .venv found" >&2; return 1
}

# Start Open WebUI (http://localhost:8080). Open WebUI keeps its data inside its
# install folder and its secret key in the current folder; keep both in
# ~/.robot so upgrades and cd don't lose them. Listens only on this machine
# unless given --host. Arguments go to `open-webui serve`.
# Document search uses an Ollama model (nomic-embed-text, pulled by hand)
# instead of a model Open WebUI would otherwise download on first start.
robot() {
  local dir="$HOME/.robot"
  mkdir -p "$dir"
  (cd "$dir" && DATA_DIR="$dir" \
    RAG_EMBEDDING_ENGINE=ollama RAG_EMBEDDING_MODEL=nomic-embed-text \
    open-webui serve --host 127.0.0.1 "$@")
}

# ---- ssh-agent ----
# macOS runs an agent via launchd already. Elsewhere (Linux/WSL), share one
# agent across shells through a stable socket path.
if [ "$(uname -s)" != Darwin ]; then
  _sock="$HOME/.ssh/agent.sock"
  export SSH_AUTH_SOCK="$_sock"
  ssh-add -l >/dev/null 2>&1
  if [ $? -eq 2 ]; then   # 2 = can't reach an agent
    mkdir -p "$HOME/.ssh" && chmod 700 "$HOME/.ssh"
    rm -f "$_sock"
    eval "$(ssh-agent -a "$_sock" -s)" >/dev/null
  fi
  unset _sock
fi

# ---- Local overrides (private, per-machine) ----
[ -f "$HOME/.config/shell/local.sh" ] && . "$HOME/.config/shell/local.sh"
