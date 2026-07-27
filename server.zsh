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

# Fallback plugin loader
ZSH_CUSTOM="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"
if [ -f "$ZSH_CUSTOM/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh" ]; then
    source "$ZSH_CUSTOM/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh" 2>/dev/null
fi
if [ -f "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh" ]; then
    source "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh" 2>/dev/null
fi