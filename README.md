# welcome to my dotfiles 😶‍🌫️

My dotfiles don't bite!

Some tools like `zsh` support an "inherited config". Your machine's `.zshrc` simply `source`s mine at the beginning. Since my baseline `.zshrc.root` runs first, and your `.zshrc` merges on top, your **local config always wins**.

These dotfiles will install `mise` (for tooling) and `chezmoi` (for dotfile management).

## Install

```sh
curl -fsSL stanleyxu.me/dotfiles | sh
```

```sh
sh -c "$(curl -fsLS get.chezmoi.io)" -- init --apply "stanley-xu"
```

```sh
brew install chezmoi && chezmoi init --apply "stanley-xu"
```

## What does it do?

| Script | When | What it does | Why |
|---|---|---|---|
| chezmoi scripts (`run_*.sh`) | `chezmoi apply` (incl. first-time setup) | Installs Homebrew and the `Brewfile` packages, symlinks `~/dotfiles`, warns about unmigrated dotfiles | Machine setup that only needs to happen when the config changes: `run_once_` runs once per machine, `run_onchange_` re-runs when the script's content changes (e.g. editing the `Brewfile`) |
| `install-tools.zsh` | every zsh session | Installs missing tools (`fzf`, `zinit`, `zoxide`, `mise`), then activates them for the session | The shell heals itself: a tool that's missing or was deleted comes back on the next shell, with no `chezmoi apply` needed |

---

## What are all these `dot` files?

These are [chezmoi files](https://www.chezmoi.io). Think of these as blueprints that the `chezmoi` CLI tool will use to generate your actual dotfiles (like `.zshrc`). These blueprints lets `chezmoi` tailor the dotfile to your specific machine, if you'd like. Every file in this repo is "managed" by `chezmoi`.

It's still just an ordinary `git` repo, so feel free to fork and maintain your own. [Tips for using chezmoi below](#chezmoi-cheatsheet).

## Per-OS configs

Chezmoi uses templating which allows you to write your own config, per OS. For example, `dot_zshrc.root.tmpl` inlines `dot_zshrc.darwin` only on macOS. See [chezmoi templates](https://www.chezmoi.io/user-guide/templating/).

## Opt-in configs

Some config only deploys once you've installed the app yourself — nothing installs it for you. The gate lives in `.chezmoiignore`. (e.g. Karabiner-Elements)

## Shared and local configs

Each tool's shared baseline is tracked by chezmoi and loads first; your machine's own dotfile loads after it, stays out of chezmoi, and wins. See [docs/shared-and-local-configs.md](docs/shared-and-local-configs.md) for how it works per tool (zsh, git, fish, Ghostty, mise, vim) and what to do if you already have a dotfile.

---

## Chezmoi cheatsheet

Common flow:

```sh
chezmoi edit ~/.zshrc     # edit a managed file
chezmoi diff              # preview target-side changes
chezmoi apply             # write to $HOME
git commit -am "..."      # commit source (then `git push`)
```

Getting around:

- `chezmoi cd` — jump to the source dir (also symlinked at `~/dotfiles`)
- `chezmoi source-path` — absolute path to the source dir (default: `~/.local/share/chezmoi`)
- `chezmoi managed` — list files chezmoi tracks
- `chezmoi status` — summary of what `apply` would change

Adding (`chezmoi add <file>`):

- `--template` — add as a Go template (source file becomes `*.tmpl`)
- `--follow` — resolve symlinks to the real file

Editing source files:

- `chezmoi edit` — open the source dir in `$EDITOR`
- `chezmoi edit <file>` — open just that file's source
- `chezmoi edit --apply <file>` — apply changes after editor exits
- `chezmoi edit --watch <file>` — apply on every save

Syncing:

- `chezmoi update` — `git pull` this repo + `apply`
- Edited the real file in `$HOME` by mistake? `chezmoi add <file>` to re-ingest, or `chezmoi merge <file>` to reconcile.

See [chezmoi FAQ](https://www.chezmoi.io/user-guide/frequently-asked-questions/usage/) for more.

---

## Shoutouts

- CLI tools
  - [zinit](https://github.com/zdharma-continuum/zinit) for zsh plugins
  - [zoxide](https://github.com/ajeetdsouza/zoxide) for better `cd`
  - [fzf](https://github.com/junegunn/fzf) for fuzzy finding
- [Oh my Posh](https://ohmyposh.dev/) for prompt customization
- [Mise](https://github.com/jdx/mise) for dev tooling
