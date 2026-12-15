# welcome to my dotfiles 😶‍🌫️

My dotfiles don't bite!

My shell, git, terminal and tool setup, kept in sync across machines with [chezmoi](https://www.chezmoi.io). Your machine's own config always gets the last word.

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

This installs Homebrew and the packages in the `Brewfile`, plus `mise` (for dev tooling). Missing shell tools install themselves the next time you open zsh.

## What you get

- **zsh** with syntax highlighting, autosuggestions, fuzzy completion (fzf), smarter `cd` (zoxide) and, on macOS, a starship prompt.
- **fish**, as an optional shell inside Ghostty. zsh stays the login shell.
- **Abbreviations** that expand as you type, the same in zsh and fish: `ll` → `ls --color=auto -l`, `gst` → `git status --short`, `gcm` → `git commit --message "…"`.
- **git aliases** (`git d`, `git lg`, …) and defaults.
- Config for **Ghostty**, **mise**, **vim** and **starship**, plus Karabiner if you install it.

## Your local config wins

Each tool loads my shared config first and your machine's own file after it, so anything you (or an installer) put in `~/.zshrc`, `~/.gitconfig` and friends overrides mine, and chezmoi never touches it.

## Everyday use

```sh
chezmoi edit ~/.zshrc.root   # edit a shared file
chezmoi diff                 # preview
chezmoi apply                # write to $HOME
chezmoi update               # pull the latest and apply
```

The source lives in `~/.local/share/chezmoi`, also linked at `~/dotfiles`. It's an ordinary git repo, so feel free to fork it.

## Docs

- [Shared and local configs](docs/shared-and-local-configs.md): how each tool loads the shared baseline, and what to do if a machine already has a dotfile.
- [Shells](docs/shells.md): zsh and fish setup, and how to add an abbreviation.
- [Maintaining this repo](docs/maintaining.md): setup scripts, per-OS and opt-in config, and a chezmoi cheatsheet.

## Shoutouts

- CLI tools
  - [zinit](https://github.com/zdharma-continuum/zinit) for zsh plugins
  - [zsh-abbr](https://github.com/olets/zsh-abbr) for fish-style abbreviations in zsh
  - [zoxide](https://github.com/ajeetdsouza/zoxide) for better `cd`
  - [fzf](https://github.com/junegunn/fzf) for fuzzy finding
- [Oh my Posh](https://ohmyposh.dev/) for prompt customization
- [Mise](https://github.com/jdx/mise) for dev tooling
