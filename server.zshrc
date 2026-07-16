export ZSH="$HOME/.oh-my-zsh"

# Same theme as your local machine
ZSH_THEME="robbyrussell"

plugins=(
  git
  zsh-autosuggestions
  zsh-syntax-highlighting
)

source $ZSH/oh-my-zsh.sh

# Keybindings
bindkey '^I' autosuggest-accept
bindkey '^[[C' autosuggest-accept
bindkey '^H' backward-kill-word

# Aliases
alias ll='ls -lah'
alias la='ls -A'
alias gs='git status'
alias ga='git add'
alias gc='git commit'
alias gp='git pull'
alias gpush='git push'
alias ..='cd ..'
alias ...='cd ../..'

# Environment
export EDITOR=vim
export VISUAL=vim

# Disable autosuggestions
alias aoff='_zsh_autosuggest_disable'

# Enable autosuggestions
alias aon='exec zsh'

# Local bin
export PATH="$HOME/.local/bin:$PATH"
