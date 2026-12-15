# Maintaining this repo

## Setup scripts

| Script | When | What it does |
|---|---|---|
| chezmoi scripts (`run_*.sh`) | `chezmoi apply`, including first-time setup | Installs Homebrew and the `Brewfile` packages, symlinks `~/dotfiles`, warns about dotfiles that predate the shared/local split |
| `install-tools.zsh` | every zsh session | Installs missing shell tools, then activates them |

`run_once_` scripts run once per machine. `run_onchange_` scripts run again whenever their content changes, so editing the `Brewfile` reinstalls on the next apply.

## Per-OS config

Files ending in `.tmpl` are [chezmoi templates](https://www.chezmoi.io/user-guide/templating/), so one file can branch per OS. For example, `dot_zshrc.root.tmpl` inlines `dot_zshrc.darwin` only on macOS.

Shared data for templates lives in `.chezmoidata/` (such as the abbreviation list), and reusable template pieces in `.chezmoitemplates/`.

## Opt-in config

Some config only deploys once you've installed the app yourself, such as Karabiner-Elements. The gate lives in `.chezmoiignore`.

## Renaming or removing a deployed file

chezmoi doesn't delete a file it used to deploy. Add the old target path to `.chezmoiremove` so every machine drops it on the next apply.

## Docs stay in the repo

Every `*.md` file and `docs/` are ignored by chezmoi (`.chezmoiignore`), so they're never copied into `$HOME`. The exception is `.claude/`, where `.md` files are config.

## Chezmoi cheatsheet

Getting around:

- `chezmoi cd`: jump to the source dir (also linked at `~/dotfiles`)
- `chezmoi managed`: list the files chezmoi tracks
- `chezmoi status`: summary of what `apply` would change

Adding (`chezmoi add <file>`):

- `--template`: add as a template (the source file becomes `*.tmpl`)
- `--follow`: resolve symlinks to the real file

Editing:

- `chezmoi edit <file>`: open that file's source
- `chezmoi edit --apply <file>`: apply after the editor exits
- `chezmoi edit --watch <file>`: apply on every save
- `chezmoi execute-template < file.tmpl`: render a template to check it

Syncing:

- `chezmoi update`: `git pull` this repo, then apply
- Edited the real file in `$HOME` by mistake? `chezmoi add <file>` to take it back in, or `chezmoi merge <file>` to reconcile.

See the [chezmoi FAQ](https://www.chezmoi.io/user-guide/frequently-asked-questions/usage/) for more.
