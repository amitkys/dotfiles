export ZSH="$HOME/.oh-my-zsh"

ZSH_THEME="robbyrussell"

plugins=(git zsh-autosuggestions zsh-syntax-highlighting web-search)

source $ZSH/oh-my-zsh.sh

bindkey '^I' autosuggest-accept
bindkey '^[[C' autosuggest-accept
bindkey '^H' backward-kill-word

#Alias name started here
alias status='./status.sh'
alias push='./push.sh'
# Disable autosuggestions
alias aoff='_zsh_autosuggest_disable'
alias pwdc='pwd | xclip -selection clipboard && pwd'

# Enable autosuggestions  
alias aon='exec zsh'
alias cursor="~/Applications/cursor_156399a3096e386a55a7f3a54adcd74c --no-sandbox"


# bun completions
[ -s "/home/kys/.bun/_bun" ] && source "/home/kys/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"
export PATH=$PATH:/usr/local/go/go/bin
export PATH="$PATH:/opt/nvim-linux-x86_64/bin"
export PATH=$PATH:$(go env GOPATH)/bin
export PATH=$PATH:$HOME/go/bin
export PATH="/home/kys/.local/bin:$PATH"

. "$HOME/.local/bin/env"

[[ "$TERM_PROGRAM" == "kiro" ]] && . "$(kiro --locate-shell-integration-path zsh)"



# Auto start tmux
if command -v tmux &> /dev/null && [ -z "$TMUX" ]; then
  tmux attach -t main || tmux new -s main
fi

# Disable scrcpy snap launcher notice
export SNAP_LAUNCHER_NOTICE_ENABLED=false


export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

# >>> grok installer >>>
export PATH="$HOME/.grok/bin:$PATH"
fpath=(~/.grok/completions/zsh $fpath)
autoload -Uz compinit && compinit -C
# <<< grok installer <<<
export PATH="/home/kys/.config/herd-lite/bin:$PATH"
export PHP_INI_SCAN_DIR="/home/kys/.config/herd-lite/bin:$PHP_INI_SCAN_DIR"
