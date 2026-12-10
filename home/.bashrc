# Managed by the `start` repo. Private/per-machine settings: ~/.config/shell/local.sh

# Only for interactive shells
case $- in *i*) ;; *) return ;; esac

. "$HOME/.config/shell/common.sh"

# ---- History ----
HISTSIZE=50000
HISTFILESIZE=50000
HISTCONTROL=ignoreboth:erasedups
shopt -s histappend checkwinsize

# ---- Completion ----
if [ -f /usr/share/bash-completion/bash_completion ]; then
  . /usr/share/bash-completion/bash_completion
elif [ -n "${HOMEBREW_PREFIX:-}" ] && [ -f "$HOMEBREW_PREFIX/etc/profile.d/bash_completion.sh" ]; then
  . "$HOMEBREW_PREFIX/etc/profile.d/bash_completion.sh"
fi
command -v uv >/dev/null && eval "$(uv generate-shell-completion bash)"

# ---- Prompt ----
command -v starship >/dev/null && eval "$(starship init bash)"
