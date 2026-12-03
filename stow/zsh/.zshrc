# Keep instant prompt near the top; its cache stays local.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME='powerlevel10k/powerlevel10k'
plugins=(git zsh-autosuggestions)
zstyle ':omz:update' mode disabled

# Oh My Zsh runs compinit, so register local completions first.
fpath=("$HOME/.zsh/completions" "$HOME/.zfunc" $fpath)
source "$ZSH/oh-my-zsh.sh"
source "$HOME/.p10k.zsh"

alias n=nvim
alias vi=nvim
alias vim=nvim
alias ltr='ls -latrh'
alias lsl='ls -t | head -n 5'
alias vde="vd --csv-delimiter=';'"

if [[ -r "$HOME/.zshrc.secrets" ]]; then
  source "$HOME/.zshrc.secrets"
fi

# Syntax highlighting must follow completion and widget definitions.
source "${ZSH_CUSTOM:-$ZSH/custom}/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
