# Neovim

The configuration stays in its own repository:
<https://github.com/berkodeon/nvim-config>.
[`nvim.env`](../nvim.env) records its public clone URL and reviewed full commit SHA.
The external repository owns `init.lua`, Lua modules and `lazy-lock.json`; do not
copy them into dotfiles or add a Git submodule.

## Existing local installation

Keep `~/.config/nvim-config` as-is. The currently recorded revision matches the
reviewed local checkout. Do not reclone over an existing directory or reset local
changes to match a pin.

The `zsh` Stow package exports `NVIM_APPNAME=nvim-config` in `.zshenv`, so Neovim
uses this directory even from a non-interactive Zsh process. Preview and reconcile
existing shell files before applying `zsh`; see [Zsh plugins](zsh-plugins.md).
No setup command changes the real home automatically.

## Fresh machine

Install Neovim and its runtime tools as described in [tools](tools.md). From the
dotfiles repository, after confirming the destination does not already exist:

```sh
(
  set -eu
  . ./nvim.env
  test ! -e "$HOME/.config/nvim-config"
  test ! -L "$HOME/.config/nvim-config"
  mkdir -p "$HOME/.config"
  git clone "$NVIM_CONFIG_URL" "$HOME/.config/nvim-config"
  git -C "$HOME/.config/nvim-config" checkout --detach "$NVIM_CONFIG_COMMIT"
  test "$(git -C "$HOME/.config/nvim-config" rev-parse HEAD)" = "$NVIM_CONFIG_COMMIT"
)
```

After applying the reviewed shell configuration, start a new shell and verify:

```sh
printenv NVIM_APPNAME
nvim --headless '+lua print(vim.fn.stdpath("config"))' +qa
```

Expected: `nvim-config` and `$HOME/.config/nvim-config`. Start Neovim normally to
install plugins from the config's lockfile, then run `:checkhealth`.

## Personal sandbox image

The personal sandbox image's Dockerfile reads `nvim.env` from its pinned dotfiles
checkout. It clones the external revision into
`/home/node/.config/nvim-config` as UID 1000, sets `NVIM_APPNAME` at image level
(not just in Zsh), restores plugins from `lazy-lock.json` in headless mode, and
fails on plugin errors or a changed lockfile. A timeout bounds bootstrap failures.

The image must be built with a **published dotfiles commit containing `nvim.env`**.
Publish reviewed dotfiles changes first, then pass that commit SHA to the image
build helper. An older dotfiles commit without this file cannot build this image.

Plugin sources and build products are baked in; external language servers,
formatters, debuggers and runtime caches are not guaranteed to be installed by
Lazy. These may need additional downloads or project-specific setup. Terminal
fonts and desktop clipboard integration stay host-specific.

## Updating

Review and push Neovim changes in the separate config repository. Update
`NVIM_CONFIG_COMMIT` in dotfiles to a published commit, review/push dotfiles, then
rebuild the personal image using that new dotfiles commit and a fresh image tag.
A local config change alone does not update a running sandbox.
