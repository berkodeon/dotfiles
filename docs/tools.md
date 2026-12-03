# Portable tool requirements

Dotfiles own configuration and source references, not credentials or installed
binaries. Homebrew supplies macOS tools; the private sandbox Dockerfiles supply
Linux tools. Stow only links configuration and never installs software.

## Required tools

| Tool | Purpose | macOS | Linux sandbox |
| --- | --- | --- | --- |
| Git, GNU Stow | Fetch sources and link settings | Brewfile | Base Git, personal Stow |
| Node, pnpm | Pi/extensions and JavaScript projects | Brewfile | Base Node, personal pnpm |
| Pi | Agent runtime | Existing Pi installer or npm below | Base image |
| Claude CLI | Pi's Claude bridge and Claude-backed agents | Brewfile `claude-code` cask | Personal image, npm version 2.1.325 |
| tasks-axi | Private request ledger | npm version 0.2.6 | Personal image, same version |
| Neovim, rg, fd, fzf | Editor and file/text search | Brewfile | Base Neovim/rg/fd, personal fzf |
| uv | Managed Python environments | Brewfile | Base image, Python 3.10/3.11 |
| VisiData (`vd`) | Neovim CSV viewer and `vde` alias | Brewfile | Personal image, uv tool 3.4 on Python 3.11 |
| Zsh | Optional configured shell | macOS system `/bin/zsh` | Personal image; shell package not applied |
| unzip, C compiler | Editor plugin/native tool setup | System tools and Xcode command-line tools | Personal unzip, base build-essential |

Claude 2.1.325 and tasks-axi 0.2.6 match the inspected local CLI versions. The
Homebrew cask follows upstream releases, so it does not enforce the same Claude
version. Other Brewfile tools and the inherited base image also float; this is
configuration parity, not a byte-identical toolchain.

## macOS installation

Review the Brewfile and your existing installation ownership first:

```sh
type -a pi claude uv vd
brew bundle check --file=Brewfile
```

A failed check lists missing Homebrew-managed tools; it does not mean you must
replace an existing installation. After reconciling ownership, a fresh machine can
install the bundle without upgrading existing tools:

```sh
brew bundle install --no-upgrade --file=Brewfile
```

This installs tools, not shell links, editor configuration or authentication.
Existing Pi, Claude or uv installations may already be managed by their own
installers. Keep one installation owner per CLI; do not blindly add a second copy
or remove working installations. Keep your existing installer if you prefer it.

Pi's existing installer remains valid. On a fresh machine, npm is an alternative:

```sh
npm install -g @earendil-works/pi-coding-agent
```

Do not run that if Pi is already installed. Install the private-ledger CLI with:

```sh
npm install -g tasks-axi@0.2.6
```

After applying `pi-core`, keep the normal Pi extension command:

```sh
pi update --extensions
```

It skips exact-version packages; missing pinned packages can resolve on first Pi
startup. No custom extension-install script is required.

For the optional Zsh package, install the pinned framework/plugins using
[Zsh plugins](zsh-plugins.md) before applying it. The sandbox installs the Zsh
binary but does not apply the shell package or install its framework/plugins.

## Linux image and authentication

The shared image already supplies Pi, Node, Git, managed Python and build tools.
The personal image installs Claude CLI, tasks-axi, pnpm, GNU Stow, Zsh, fzf,
unzip and VisiData, then installs the [pinned Neovim config](neovim.md) and plugins.
VisiData 3.4 matches the inspected local version. The image exposes its per-user
`uv` tool executable through `/home/node/.local/bin` on `PATH`. Optional Arrow
readers such as `pyarrow` and local VisiData plugins are not installed here;
CSV works with the core package, while Arrow files require that extra setup.
No host home directory or credential cache is sent to the build.

The existing read-only `/pi-auth` and `/git-auth` Secret mounts remain unchanged.
Pi authentication is separate from Claude CLI authentication: the Claude bridge
still needs a separately authenticated Claude CLI at runtime. Use interactive
subscription login inside the running sandbox or separately provision approved
runtime credentials; this change adds no Claude Secret or credentials. Do not
assume that installing the CLI authenticates it. Do not enable API billing,
Extra Usage or priority mode to work around missing subscription access.

`~/.pi/agent/tasks/backlog.md`, sessions and authentication stay runtime-only.
Container-home edits and CLI logins are not durable across container replacement;
keep private state in an explicitly approved runtime storage mechanism if needed.

## Verify after installation

```sh
pi --version
claude --version
tasks-axi --version
nvim --version
pnpm --version
uv --version
vd --version
```

Then use `/subagents-doctor` in Pi and run `:checkhealth` in Neovim. Authenticate
providers separately before testing calls that spend subscription usage. This
setup does not add Codex CLI: Pi uses its native `openai-codex` provider.
Herdr and other desktop/data tools remain outside this minimal shared toolchain.

References: [Claude setup](https://code.claude.com/docs/en/setup),
[Claude Homebrew cask](https://formulae.brew.sh/cask/claude-code),
[Pi](https://pi.dev/), [tasks-axi](https://www.npmjs.com/package/tasks-axi).
