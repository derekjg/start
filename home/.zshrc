# Managed by the `start` repo. Private/per-machine settings: ~/.config/shell/local.sh

# ---- oh-my-zsh (installed by scripts/ohmyzsh.sh) ----
export ZSH="$HOME/.oh-my-zsh"
if [ -f "$ZSH/oh-my-zsh.sh" ]; then
  ZSH_THEME=""                                # starship draws the prompt
  zstyle ':omz:update' mode reminder          # update with `omz update`
  CASE_SENSITIVE="false"
  HYPHEN_INSENSITIVE="true"
  # zsh-syntax-highlighting must be last
  plugins=(git uv zsh-autosuggestions zsh-syntax-highlighting)
  . "$ZSH/oh-my-zsh.sh"                       # also runs compinit and sets key bindings
else
  autoload -Uz compinit && compinit -i
  zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
  zstyle ':completion:*' menu select
  bindkey -e
fi

# Shared bash/zsh config. Loaded after oh-my-zsh so our aliases win over its
# defaults (e.g. its git plugin's `gl` = git pull).
. "$HOME/.config/shell/common.sh"

# ---- History ----
HISTFILE="$HOME/.zsh_history"
HISTSIZE=50000
SAVEHIST=50000
setopt SHARE_HISTORY HIST_IGNORE_ALL_DUPS HIST_IGNORE_SPACE HIST_REDUCE_BLANKS

# ---- Behavior ----
setopt AUTO_CD INTERACTIVE_COMMENTS NO_BEEP
ZSH_AUTOSUGGEST_STRATEGY=(history completion)   # → or ctrl-e accepts a suggestion

# ---- Prompt ----
command -v starship >/dev/null && eval "$(starship init zsh)"
