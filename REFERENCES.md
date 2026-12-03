# Components and references

Managed components, versions and licenses. Homebrew follows current formulae;
Pi package versions are specified in `settings.json`.

## Installed components and declarations

| App | Component | Why it is here | Version or reference | License |
| --- | --- | --- | --- | --- |
| Setup | [GNU Stow](https://www.gnu.org/software/stow/manual/stow.html) | Link individual configuration files without copying home directories | `Brewfile`: current formula | GPL-3.0-or-later |
| Pi runtime | [Node.js](https://nodejs.org/) | Run Pi and its JavaScript extensions | `Brewfile`: current `node` formula | MIT and bundled dependency licenses |
| Editor runtime | [Neovim](https://formulae.brew.sh/formula/neovim), [ripgrep](https://formulae.brew.sh/formula/ripgrep), [fd](https://formulae.brew.sh/formula/fd), [fzf](https://formulae.brew.sh/formula/fzf) | Editor and search dependencies | Brewfile current formulae; Linux base/personal packages | See linked formula license metadata |
| Project runtimes | [Git](https://formulae.brew.sh/formula/git), [uv](https://formulae.brew.sh/formula/uv), [pnpm](https://formulae.brew.sh/formula/pnpm) | Source checkouts, Python tools and Node package management | Brewfile current formulae; Linux base/personal packages | See linked formula license metadata |
| Data viewer | [VisiData](https://formulae.brew.sh/formula/visidata) | Neovim CSV viewer and shell alias | Brewfile current formula; Linux uv tool 3.4 | GPL-3.0-or-later |
| Testing | [Python](https://docs.python.org/3/library/unittest.html) | Run behavioral checks with standard-library unittest, tempfile, pathlib and subprocess; no test dependencies | Python 3; installed separately | PSF-2.0 |
| Pi | [Pi coding agent](https://github.com/badlogic/pi-mono) | The agent these settings configure | Checked with 1.0.1; installed separately | MIT |
| Pi | [Tab spinner](https://github.com/ymy88/pi-tab-spinner) | Show activity in the terminal tab title | `pi-tab-spinner@0.1.0` | MIT |
| Pi | [Claude bridge](https://github.com/elidickinson/pi-claude-bridge) | Use Claude through its Agent SDK with account billing safeguards | `pi-claude-bridge@0.9.1` | MIT |
| Pi | [FFF](https://github.com/dmtrKovalenko/fff/tree/main/packages/pi-fff) | File/content search tools | `@ff-labs/pi-fff`, unpinned; local 0.11.0 | MIT |
| Pi | [Subagents](https://github.com/nicobailon/pi-subagents) | Planning, delegated work and independent reviews | `pi-subagents@0.79.2` | MIT |
| Pi | [Web access](https://github.com/nicobailon/pi-web-access) | Search, fetch and source checking for research | `pi-web-access@0.43.0` | MIT |
| Pi | [Ponytail](https://github.com/DietrichGebert/ponytail) | Small complete changes and focused review skills | `@dietrichgebert/ponytail@5.3.2` | MIT |
| Pi | [Supi Context](https://github.com/mrclrchtr/supi/tree/main/packages/supi-context) | Context-management support | `@mrclrchtr/supi-context`, unpinned; local 11.0.0 | MIT |
| Pi | [Intercom](https://www.npmjs.com/package/pi-intercom) | Coordinate existing local Pi sessions | `pi-intercom`, unpinned; local 0.18.0 | MIT |
| Pi | [BTW](https://github.com/dbachelder/pi-btw) | Side conversations without interrupting the main task | `pi-btw`, unpinned; local 0.8.0 | MIT |
| Pi requests | [tasks-axi](https://github.com/kunchenguid/tasks-axi) | Maintain the private request ledger | CLI 0.2.6; npm locally, personal image on Linux | MIT |
| Claude runtime | [Claude Code](https://code.claude.com/docs/en/setup) | Execute Claude-backed Pi agents | macOS Homebrew cask; Linux npm 2.1.325 | Upstream proprietary terms |
| Neovim config | [berkodeon/nvim-config](https://github.com/berkodeon/nvim-config) | Main editor configuration and plugin lockfile | `nvim.env`: pinned external commit | Separate repository; no files copied here |
| Zsh | [Oh My Zsh](https://github.com/ohmyzsh/ohmyzsh) | Completion framework and bundled git plugin | `6f39351feff2126608ea696ca1ab9ba6b13cb77f`; installed separately | MIT |
| Zsh | [Autosuggestions](https://github.com/zsh-users/zsh-autosuggestions) | Suggest commands from local history | `a411ef3e0992d4839f0732ebeb9823024afaaaa8`; installed separately | MIT |
| Zsh | [Syntax highlighting](https://github.com/zsh-users/zsh-syntax-highlighting) | Highlight interactive command input | `122dc464392302114556b53ec01a1390c54f739f`; installed separately | BSD-3-Clause |
| Zsh | [Powerlevel10k](https://github.com/romkatv/powerlevel10k) | Prompt theme | `8091c8a3a8a845c70046684235a01cd500075def`; installed separately | MIT |

“Local” versions identify installed releases of unpinned declarations.
Codex uses Pi's native `openai-codex` provider.

## Managed files

| App | Files | Why | Reference and license |
| --- | --- | --- | --- |
| Pi appearance | `pi-ui` theme | Rosé Pine Moon colors | Unchanged theme from [kunchenguid/dotfiles](https://github.com/kunchenguid/dotfiles/tree/9a4a6387d0dd6f4bf9b8a5a732b406916bbbf95d/home/.pi/agent), commit `9a4a6387d0dd6f4bf9b8a5a732b406916bbbf95d`; [MIT-0](https://github.com/kunchenguid/dotfiles/blob/9a4a6387d0dd6f4bf9b8a5a732b406916bbbf95d/LICENSE) |
| Pi preferences | `pi-core` settings | Portable UI preferences and explicit model routing | General UI preferences adapted from the same MIT-0 reference; routing/custom agents configured locally |
| Pi requests | `skills/tasks-axi/` | Make the request CLI discoverable as a skill | Copied unchanged from installed tasks-axi 0.2.6, `skills/tasks-axi/SKILL.md`; MIT license retained beside it |
| Pi workflow | `quality-cycle`, `/requests`, parent policy and custom agents | Evidence-led work, concise feature/QA documents, request status and bounded delegation | Repository-maintained workflow and document-format instructions |
| Zsh | `zsh` startup files | Aliases, completions, tool PATHs, `NVIM_APPNAME=nvim-config` and installed shell plugins | Adapted from locally maintained startup files; no third-party completion files or plugin repos copied |
| Zsh prompt | `zsh/.p10k.zsh` | Preserve the existing prompt | Copied unchanged from local `~/.p10k.zsh`, generated from Powerlevel10k's `config/p10k-classic.zsh` (header checksum `32663`); MIT license retained in `licenses/powerlevel10k.txt`. SHA-256: `d1db7665152e7f47366a8757a40d09ce44b5bd3de4e1095b287d20468d46cf0d` |

## Further reading

| Reference | What it informed |
| --- | --- |
| [Homebrew Bundle](https://docs.brew.sh/Brew-Bundle-and-Brewfile) | Prerequisite installation |
| [Oh My Zsh template](https://github.com/ohmyzsh/ohmyzsh/blob/6f39351feff2126608ea696ca1ab9ba6b13cb77f/templates/zshrc.zsh-template) | Explicit theme/plugins, one framework load and aliases afterward |
| [Syntax highlighting installation](https://github.com/zsh-users/zsh-syntax-highlighting/blob/122dc464392302114556b53ec01a1390c54f739f/INSTALL.md) | Source highlighting after all completion and widget definitions |
| [Wesley Schwengle: GNU Stow](https://medium.com/@waterkip/managing-my-dotfiles-with-gnu-stow-262d2540a866) | App-sized Stow packages |
| [Alex Cloudstar: dotfiles](https://medium.com/@alexcloudstar/dotfiles-the-secret-weapon-for-effortless-configuration-management-c8354f02fbe1) | Small modules and an explicit Git workflow |
| [vdpm tests](https://github.com/berkodeon/vdpm/tree/cc7f7a947d30b536d148b3f6e4f275f667cd6c7e/tests) | Behavior-named Given/When/Then scenarios, temporary environments and real CLI checks |
