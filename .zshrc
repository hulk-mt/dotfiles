# ~/.zshrc
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="robbyrussell"
plugins=(git z zsh-autosuggestions zsh-syntax-highlighting)
source $ZSH/oh-my-zsh.sh

export PATH="/usr/local/bin:$HOME/.local/bin:$PATH"
export LANG=en_US.UTF-8
export EDITOR=vim

# aliases
alias gs="git status"
alias gp="git push"
alias gl="git lg"
alias ll="ls -lah"
alias ..="cd .."
alias ...="cd ../.."

# pyenv
export PYENV_ROOT="$HOME/.pyenv"
[ -d "$PYENV_ROOT" ] && export PATH="$PYENV_ROOT/bin:$PATH" && eval "$(pyenv init -)"

# nvm
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && . "$NVM_DIR/nvm.sh"


# fzf
[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh
export FZF_DEFAULT_COMMAND='rg --files --hidden --follow --glob "!.git/*"'
export FZF_DEFAULT_OPTS='--height 40% --layout=reverse --border'

# eza alias (ls replacement)
alias ls="eza --icons"
alias ll="eza -lah --icons --git"
alias lt="eza --tree --level=2 --icons"

# bat alias (cat replacement)
alias cat="bat --paging=never"
