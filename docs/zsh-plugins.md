# Zsh plugins

Install these separately from Stow. Downloaded repositories, update state, prompt
caches and compiled files stay outside this repository. The managed `.zshrc`
expects Oh My Zsh and all three plugins to be installed first.

## Installation

Requires Git and Zsh. These commands are for a **new installation** using the
default locations. If a destination already exists, stop and review its remote,
local changes and revision instead of overwriting it. Do not run the Oh My Zsh
installer: it can replace `.zshrc` or change the login shell.

```sh
git clone https://github.com/ohmyzsh/ohmyzsh.git "$HOME/.oh-my-zsh"
git -C "$HOME/.oh-my-zsh" checkout --detach 6f39351feff2126608ea696ca1ab9ba6b13cb77f

git clone https://github.com/zsh-users/zsh-autosuggestions.git "$HOME/.oh-my-zsh/custom/plugins/zsh-autosuggestions"
git -C "$HOME/.oh-my-zsh/custom/plugins/zsh-autosuggestions" checkout --detach a411ef3e0992d4839f0732ebeb9823024afaaaa8

git clone https://github.com/zsh-users/zsh-syntax-highlighting.git "$HOME/.oh-my-zsh/custom/plugins/zsh-syntax-highlighting"
git -C "$HOME/.oh-my-zsh/custom/plugins/zsh-syntax-highlighting" checkout --detach 122dc464392302114556b53ec01a1390c54f739f

git clone https://github.com/romkatv/powerlevel10k.git "$HOME/.oh-my-zsh/custom/themes/powerlevel10k"
git -C "$HOME/.oh-my-zsh/custom/themes/powerlevel10k" checkout --detach 8091c8a3a8a845c70046684235a01cd500075def
```

The revisions are recorded in [REFERENCES.md](../REFERENCES.md). Shell startup
never installs or updates these Git repositories. Oh My Zsh update checks are
disabled; review upstream changes and select a new revision explicitly to update.
Powerlevel10k's generated caches and gitstatus runtime downloads remain local.

## Startup

The startup follows Oh My Zsh's standard template: select a theme and plugins,
then source the framework once. Local completion paths are registered before
Oh My Zsh runs `compinit` with security checks enabled; the framework prepends
its own completion directories. Powerlevel10k uses the tracked
`.p10k.zsh` and an optional local instant-prompt cache. Aliases and the optional
`.zshrc.secrets` hook follow. Syntax highlighting is sourced last, as upstream
recommends, so it sees all completion and widget definitions.

There is no alternate startup mode for missing dependencies. Install the stack
before applying `zsh`; do not source Oh My Zsh or these plugins again in the
secrets hook.

`NVIM_APPNAME=nvim-config` is managed in `.zshenv`; do not override it in the
secrets hook unless intentionally selecting a different editor profile.
Before applying, carry any still-needed `VD_DIR`, Jira variables, pyenv/GCP
initialization and Snowflake/OrbStack integration into the local
`~/.zshrc.secrets` hook. Otherwise those settings will not survive the migration.
Move the reviewed conflicting `.zshrc`, `.zshenv`, `.zprofile` and `.p10k.zsh`
files to a backup outside this repo, rather than deleting them. Then use
`bash scripts/setup zsh` to preview. Apply only after reconciling conflicts;
Stow never replaces existing files.
Restart Zsh after applying. Use a Nerd Font in your terminal for the tracked
prompt's icons; font installation and terminal preferences remain separate.

The existing wizard-generated `.p10k.zsh` is copied unchanged, not hand-edited.
`p10k configure` can regenerate it through its Stow link, changing this repository;
review the diff afterward. The prompt can show local Git, environment and cloud
context at runtime, but no credentials or account values are stored in this file.
