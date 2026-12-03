# Discover Homebrew on either macOS architecture, or through the existing PATH.
if (( $+commands[brew] )); then
  eval "$(brew shellenv)"
elif [[ -x /opt/homebrew/bin/brew ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
elif [[ -x /usr/local/bin/brew ]]; then
  eval "$(/usr/local/bin/brew shellenv)"
fi

if [[ -n ${HOMEBREW_PREFIX:-} ]]; then
  for dir in "$HOMEBREW_PREFIX/opt/postgresql@15/bin" "$HOMEBREW_PREFIX/opt/make/libexec/gnubin"; do
    [[ ! -d "$dir" ]] || path=("$dir" $path)
  done
  unset dir
fi

# macOS path_helper and Homebrew can reorder PATH after .zshenv.
path=("$HOME/.cargo/bin" "$HOME/.local/bin" $path)
