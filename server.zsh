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

# Editor
export EDITOR=vim
export VISUAL=vim

# Local binaries
export PATH="$HOME/.local/bin:$PATH"

# Autosuggestions
alias aoff='_zsh_autosuggest_disable'
alias aon='exec zsh'