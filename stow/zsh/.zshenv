# User tools are available to every Zsh process; keep PATH entries unique.
typeset -U path
path=("$HOME/.cargo/bin" "$HOME/.local/bin" $path)
export PATH

export NVIM_APPNAME=nvim-config
