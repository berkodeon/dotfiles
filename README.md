# Berk's dotfiles

My Pi and portable Zsh configuration, managed as plain files with GNU Stow,
plus a pinned reference to my separate Neovim configuration.
See [components and references](REFERENCES.md) for what each piece does and why it is here.

## Managed configuration

| Package | Contents |
| --- | --- |
| `pi-core` | Preferences, tab spinner, Claude bridge, agent routing, skills and request tracking |
| `pi-ui` | Rosé Pine Moon theme |
| `zsh` | Aliases, completions, tool PATHs, Oh My Zsh plugins and Powerlevel10k configuration |
| `nvim.env` | External Neovim config URL and pinned commit, without copying its files |
| `Brewfile` | macOS CLI tools; see [tool requirements](docs/tools.md) |

## Setup

Install Homebrew and Git first. On an existing machine, review
[tool installation and authentication](docs/tools.md) **before installing anything**:
keep one owner per CLI, especially existing Claude, uv and VisiData installations.
The Brewfile describes a fresh-machine setup, not an automatic migration.

```sh
git clone git@github.com:berkodeon/dotfiles.git ~/Dev/Personal/dotfiles
cd ~/Dev/Personal/dotfiles
brew bundle check --file=Brewfile
```

After reviewing missing tools and installation ownership, a fresh machine can run:

```sh
brew bundle install --no-upgrade --file=Brewfile
node --version
bash scripts/setup pi-core
```

Pi and `tasks-axi` installation are documented in the tool guide.
Authentication always stays separate.
Resolve any Homebrew link conflicts before continuing. Run the test suite after runtime upgrades.

### Configuration links

`scripts/setup` validates packages and the target, rejects `.stowrc` overrides,
and previews Stow operations before applying them.

| Command | Result |
| --- | --- |
| `bash scripts/setup pi-core` | Preview only; nothing is linked |
| `bash scripts/setup --apply pi-core` | Preview, then create individual file links |
| `bash scripts/setup --remove pi-core` | Preview, then unlink managed files |
| `bash scripts/setup --apply pi-ui` | Preview, then link the appearance files |

Set `DOTFILES_TARGET` to an existing directory's absolute path; the default is your home.
Directories are never folded into links. Credentials, sessions and downloads stay local.

### Existing settings

Close Pi first. Back up conflicting files outside this repo, preserving their
permissions. Merge the portable preferences, then move only the reviewed conflicts
to that backup. Preview again before applying. Never use `--adopt` or force links.

After applying `pi-core`, install its declared extensions:

```sh
pi update --extensions
```

Settings may also resolve packages on Pi startup. Restart Pi with a new session,
check `/model`, `/subagents-models` and `/subagents-doctor`, and authenticate each
provider. Codex uses Pi's native `openai-codex` provider; Claude uses `claude-bridge`.
Claude is configured for the Pro plan with Extra Usage and AskClaude disabled.

After applying `pi-ui`, use `/reload` and select `rose-pine-moon` in `/settings`.
Pi can write through its linked settings file, so review the resulting Git diff.

## Zsh

`bash scripts/setup zsh` previews the optional shell package; use `--apply zsh`
only after backing up and reviewing conflicts as described above.

| File | Managed configuration |
| --- | --- |
| `.zshenv` | User-tool PATH entries without duplicates; `NVIM_APPNAME=nvim-config` |
| `.zprofile` | Homebrew environment when installed; existing PostgreSQL 15 and GNU make directories under its prefix; restore user-tool PATH precedence after system login setup |
| `.zshrc` | Neovim aliases (`n`, `vi`, `vim`), `ltr`, `lsl`, semicolon-CSV `vde`, local completions and shell plugins |
| `.p10k.zsh` | Existing wizard-generated Powerlevel10k prompt configuration, copied unchanged |

Aliases require their respective tools; this package does not install them.
The optional readable `~/.zshrc.secrets` hook remains local and runs before syntax highlighting.
`.profile` is not managed: Zsh does not read it, and its portable PATH entries
are covered by `.zshenv`. Local `.zsh/completions/` and `.zfunc/` stay outside
Git: the reviewed CircleCI and Treehouse files are generated completions, and
`_-c` is an invalid command-specific completion. Regenerate wanted completions
with their installed CLI rather than copying generated files into this repo.

Install [Oh My Zsh, autosuggestions, syntax highlighting and Powerlevel10k](docs/zsh-plugins.md)
before applying `zsh`. Downloaded repos stay local; only `.p10k.zsh` is tracked.
Oh My Zsh initializes completions once, and syntax highlighting loads last.
Automatic Oh My Zsh update checks are disabled.

Editor-profile selection, Jira settings, pyenv/GCP initialization, OrbStack
integration and Snowflake application paths are not managed. The local
`.zshrc.secrets` hook can hold private variables and machine-specific PATH settings;
do not source Oh My Zsh or these plugins there again.

## Neovim

The main config stays in `github.com/berkodeon/nvim-config`, checked out at
`~/.config/nvim-config`. [`nvim.env`](nvim.env) pins the URL and commit; the Zsh
package selects it with `NVIM_APPNAME=nvim-config`. See [Neovim setup](docs/neovim.md)
for safe fresh-machine setup and the personal sandbox image's build-time plugin install.
Existing local checkouts are never overwritten by Stow.

## Pi workflow

| Piece | Purpose |
| --- | --- |
| Model routing | Codex parent; Luna scout; Sol workers/reviewer; Claude planner, oracle and independent reviewer |
| `quality-cycle` | Evidence-led implementation, meaningful tests, independent reviews and concise feature/QA documents |
| Ponytail | Minimal complete changes; reviewers use its review skill |
| tasks-axi | Private request ledger at `~/.pi/agent/tasks/backlog.md`, outside Git |
| `/requests` | Optional read-only shortcut for request status; ordinary questions work too |
| `pi-tab-spinner` | Packaged tab animation while Pi works; disappears when the run settles; no naming-model calls |

After linking `pi-core`, run `/reload`, then use `/skill:quality-cycle <task or evidence path>`
for the work cycle and concise review/QA handoff.

Private or work-specific skills stay directly in `~/.pi/agent/skills/<name>/`,
outside this repository. Do not copy their contents, internal project names,
service URLs or machine-specific paths into portable settings or documentation.
Stow preserves unrelated local skills when applying or removing `pi-core`.

Project settings can override routing. Child execution uses native missions;
requests track the user's asks. Only delivered messages can be captured, and queued
items do not authorize execution. There is no automatic cross-provider fallback.
For a status view without model tokens, run this directly in your terminal:

```sh
tasks-axi list --file "$HOME/.pi/agent/tasks/backlog.md" --state queued --fields held,hold_reason
```

## Planned work

Configuration and installation candidates from the **2026-10-04** inventory.

| Area | Next step | Status |
| --- | --- | --- |
| Agent installation | [Pi, Claude CLI and tasks-axi installation](docs/tools.md); Codex uses Pi's native provider | Documented |
| Package versions | Pin the four existing unversioned Pi declarations listed in the references | Pending |

<details>
<summary>Later: app configuration and installation candidates</summary>

| Area | Next step | Status |
| --- | --- | --- |
| Herdr and iTerm | Record installation; export portable settings, profiles and keybindings, not sessions or private plists | Later |
| Git and GitHub CLI | Review aliases, ignores and preferences; separate identity, URL rewrites, machine paths and authentication | Later |
| Neovim | External config and lockfile stay in their own repo; URL/commit in `nvim.env`, selected by `NVIM_APPNAME` | Configured |
| VS Code and Cursor | Review settings, snippets, keybindings and MCP secrets; record 43/34 observed extension IDs; confirm Cursor is still used | Later |
| IntelliJ and Sublime | Export selected settings and IdeaVim; decide IDE sync; exclude Sublime's user CA bundle | Later |
| Window management | Review AeroSpace rules and generated launch agent; decide whether Amethyst is also wanted | Later |
| Font | Declare JetBrains Mono Nerd Font if keeping it | Later |
| Shared AI instructions | Review `~/AGENTS.md`, shared skills and skill lockfile; do not import workspace-specific policy blindly | Later |
| Claude Code and Codex | Review portable settings, rules and skills; record plugins, not caches, credentials or project trust history | Later |
| Pi skills | Record the desired `find-skills` source and install method | Later |
| OpenCode and other agents | Review OpenCode settings/package declarations; confirm Treehouse and other tools are still used before adding them | Later |
| Global JavaScript tools | Review Codex, Corepack, Neovim provider, Prettier, ts-node, TypeScript, Yarn and legacy PhantomJS before declaring them | Later |
| Python | Choose pyenv/pipx/uv strategy and required versions; record applications such as Ruff and VisiData, not virtual environments | Decision needed |
| Rust and Go | Record installation routes and wanted toolchains | Later |
| R and RStudio | Choose R/Rig declarations; review Makevars and editor preferences, not `.Renviron` or history | Later |
| Data tools | Review VisiData, vdpm, Gobang and Harlequin settings/plugins without database secrets | Later |
| Other shell tools | Check whether Fish, Tele and Yarn preferences are still wanted | Later |
| SSH and private services | Use reviewed templates or local includes for SSH, AWS, Kubernetes, Google Cloud and CircleCI; keep keys and credentials local | Later |
| Database clients and VPN | Export only safe UI preferences; keep connections and VPN profiles local | Later |

### Installation candidates

These came from the same inventory. Review active use and installation channels
before adding declarations; do not uninstall duplicates just because they appear here.

| Group | Candidates |
| --- | --- |
| Everyday CLI | Git, gh, ripgrep, fd, fzf, jq, tree, wget, watch, ncdu, lazygit |
| Editors and build tools | Neovim, Vim, CMake, GCC, Make, pkg-config/pkgconf, LuaRocks, tree-sitter; Perl only if needed |
| Python quality tools | pyenv, pipx, Ruff, isort, py-spy |
| Cloud and CI | AWS CLI, AWS IAM Authenticator, CircleCI, kubectl, Helm, Kustomize; choose between the observed Google Cloud casks |
| Data and diagnostics | PostgreSQL 15, golang-migrate, parquet-cli, usql, Gobang, vdpm, k6, Graphviz, Ghostscript, VHS, Tele, OpenCode |
| Desktop utilities | AeroSpace, Amethyst, Jumpcut, OrbStack, JetBrains Mono Nerd Font; review portable OrbStack preferences separately from VM/container data |
| Development apps | iTerm, VS Code, IntelliJ IDEA, Sublime Text, Bruno, DBeaver, FileZilla, Xcode |
| Daily apps | 1Password, Vivaldi, Slack, Telegram, Amphetamine |
| Machine-specific apps | OpenVPN Connect, Brother iPrint&Scan, OnyX |
| R | R, R.app and Rig; choose the intended combination |

</details>

## Checks and everyday changes

```sh
python3 -m unittest discover -s tests -v
```

| Check | What it proves |
| --- | --- |
| Setup | Preview, repeated apply, individual links, conflict refusal, runtime preservation and unlinking in temporary directories |
| Neovim/Zsh | External reference shape, preview preservation, editor-profile selection in noninteractive Zsh/clean Neovim and shell conflict refusal |

Tests require Python 3, Bash, Zsh, Neovim and GNU Stow. They use the Python standard library
and temporary homes and targets. No Pi installation, downloaded extensions or
model requests are needed.

Review `git status`, `git diff` and staged files before committing. On another machine,
close Pi, pull into a clean working tree with `git pull --ff-only`, review changes,
then preview/apply affected packages and reconcile extensions. Linked files change
as soon as Git updates them. Unlinking does not uninstall packages or sign out accounts;
restore backed-up settings before reopening Pi if rolling back.

Never track tokens, authentication stores, private keys, cloud/VPN credentials,
sessions, histories, logs, sockets, caches, downloaded packages, virtual environments,
browser profiles, VM/container data or backups. Ignore rules are not a secret scanner.
See [AGENTS.md](AGENTS.md) for editing rules.
