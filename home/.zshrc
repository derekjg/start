# Managed by the `start` repo. Private/per-machine settings: ~/.config/shell/local.sh

. "$HOME/.config/shell/common.sh"

# ---- History ----
HISTFILE="$HOME/.zsh_history"
HISTSIZE=50000
SAVEHIST=50000
setopt SHARE_HISTORY HIST_IGNORE_ALL_DUPS HIST_IGNORE_SPACE HIST_REDUCE_BLANKS

# ---- Behavior ----
setopt AUTO_CD INTERACTIVE_COMMENTS NO_BEEP
bindkey -e                                    # emacs keybindings (ctrl-a, ctrl-e, ...)
bindkey '^[[A' history-search-backward        # up/down search history by prefix
bindkey '^[[B' history-search-forward

# ---- Completion ----
autoload -Uz compinit && compinit -i
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'   # case-insensitive
zstyle ':completion:*' menu select
command -v uv >/dev/null && eval "$(uv generate-shell-completion zsh)"

# ---- Prompt ----
command -v starship >/dev/null && eval "$(starship init zsh)"
