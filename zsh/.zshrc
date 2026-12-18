[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

export PATH="$HOME/bin:$PATH"
export PATH="$PATH:/Users/guidooffermans/.dotnet/tools"
export PATH="$HOME/.composer/vendor/bin:$PATH"
export PATH="$HOME/.local/bin:$PATH"
export PATH="$PATH:$HOME/go/bin:$HOME/Library/pnpm"

if [[ -f "/opt/homebrew/bin/brew" ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi

export EDITOR='nvim'
export SHELL='/bin/zsh'

export SSH_AUTH_SOCK=~/Library/Group\ Containers/2BUA8C4S2C.com.1password/t/agent.sock

 export NVM_DIR="$HOME/.nvm"
  [ -s "/opt/homebrew/opt/nvm/nvm.sh" ] && \. "/opt/homebrew/opt/nvm/nvm.sh"  # This loads nvm
  [ -s "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm" ] && \. "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm"  # This loads nvm bash_completion

# Set the directory we want to store zinit and plugins
ZINIT_HOME="${XDG_DATA_HOME:-${HOME}/.local/share}/zinit/zinit.git"

# Download Zinit, if it's not there yet
if [ ! -d "$ZINIT_HOME" ]; then
   mkdir -p "$(dirname $ZINIT_HOME)"
   git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"
fi

# Source/Load zinit
source "${ZINIT_HOME}/zinit.zsh"

## Add in zsh plugins
zinit light zsh-users/zsh-syntax-highlighting
zinit light zsh-users/zsh-completions
zinit light zsh-users/zsh-autosuggestions
# The default fg=8 is white in Dracula Pro Alucard (light); this purple-grey reads on both light and dark
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=#7970A9'
zinit light Aloxaf/fzf-tab

# Load completions
autoload -Uz compinit && compinit

zinit cdreplay -q

# Keybindings
bindkey -e
bindkey '^p' history-search-backward
bindkey '^n' history-search-forward
bindkey '^[w' kill-region

# History
HISTSIZE=10000
HISTFILE=~/.zsh_history
SAVEHIST=$HISTSIZE
HISTDUP=erase
setopt appendhistory
setopt sharehistory
setopt hist_ignore_space
setopt hist_ignore_all_dups
setopt hist_save_no_dups
setopt hist_ignore_dups
setopt hist_find_no_dups

# Completion styling
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*' menu yes
zstyle ':fzf-tab:complete:cd:*' fzf-preview 'ls --color $realpath'
zstyle ':fzf-tab:complete:__zoxide_z:*' fzf-preview 'ls --color $realpath'

# Aliases
alias gco='git checkout'
alias gst='git status'
alias gcm='git checkout main'

alias ls='lsd'
alias l='ls -l'
alias lsa='ls -a'
alias lla='ls -la'
alias lt='ls --tree'

alias lg='lazygit'

alias findnm='find . -name "node_modules" -type d -prune -print | xargs du -chs'
alias deletenm='find . -name 'node_modules' -type d -prune -print -exec trash-put '{}' \;'

alias vim=nvim

# zsh parameter completion for the dotnet CLI

_dotnet_zsh_complete()
{
  local completions=("$(dotnet complete "$words")")

  # If the completion list is empty, just continue with filename selection
  if [ -z "$completions" ]
  then
    _arguments '*::arguments: _normal'
    return
  fi

  # This is not a variable assignment, don't remove spaces!
  _values = "${(ps:\n:)completions}"
}

compdef _dotnet_zsh_complete dotnet

# devvm VMs don't know Ghostty's terminal type (xterm-ghostty), so clear, less
# and TUIs fail there. Run this in a project folder to copy Ghostty's own
# terminfo into that folder's VM (into the VM user's ~/.terminfo, no root).
function devvm-terminfo() {
  local host terminfo="${GHOSTTY_RESOURCES_DIR:-/Applications/Ghostty.app/Contents/Resources}/terminfo"
  host=$(command devvm host 2>&1 | sed -n 's/^Connect with ssh \([^ ,]*\).*/\1/p')
  if [[ -z $host ]]; then
    echo "devvm-terminfo: this folder has no devvm VM" >&2
    return 1
  fi
  TERMINFO=$terminfo infocmp -x xterm-ghostty \
    | ssh -F ~/.local/share/devvm/ssh_config "$host" 'tic -x - 2>/dev/null' \
    && echo "Installed Ghostty's terminfo in $host"
}

# Shell integrations
eval "$(fzf --zsh)"
eval "$(zoxide init zsh)"
eval "$(oh-my-posh init zsh --config ~/.mytheme.omp.toml)"
eval "$(devbox global shellenv)"

export SOPS_AGE_KEY_FILE=~/.config/sops/age/keys.txt
export PATH="/opt/homebrew/opt/llvm/bin:$PATH"
export PATH="/Users/guidooffermans/Games/Odin:$PATH"

# direnv (per-project dev shells)
eval "$(direnv hook zsh)"
