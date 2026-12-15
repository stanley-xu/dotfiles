# Shared and local configs

Each tool's shared config is tracked by chezmoi and loads **first**. Your machine's own config loads **after** it, stays out of chezmoi's control, and wins.

```
              | |
Shared config --> Local config
              | |
```

This way, there are no conflicts every time you (or your tooling) make edits to your dotfiles. You own your dotfiles. _Your work machine's config will not bleed into your other machines!_

The merge is **additive**: the shared baseline applies first, your local edits override only what they explicitly set, and everything else stays. The exact merge differs by tool but the result is the same.

## Contents

| Tool | Shared baseline (chezmoi) | Local config (yours + tooling) | How the baseline loads |
|---|---|---|---|
| zsh | `~/.zshrc.root` | `~/.zshrc` | [`create_` stub](#create_-stub-zsh-git-and-vim) with `source` |
| git | `~/.gitconfig.root` | `~/.gitconfig` | [`create_` stub](#create_-stub-zsh-git-and-vim) with `[include]` |
| fish | `~/.config/fish/conf.d/00-root.fish` | `~/.config/fish/config.fish` | [load order](#fish): `conf.d/` before `config.fish` |
| Ghostty | `~/.config/ghostty/config.ghostty` | `~/Library/Application Support/com.mitchellh.ghostty/config.ghostty` | [load order](#ghostty): XDG config before the macOS one |
| mise | `~/.config/mise/config.toml` | `~/.config/mise/config.local.toml` | [load order](#mise): `config.local.toml` after `config.toml` |
| vim | `~/.vimrc.root` | `~/.vimrc` | [`create_` stub](#create_-stub-zsh-git-and-vim) with `source` |

Other sections:

- [Extracting into the shared config](#extracting-into-the-shared-config)
- [Not in the cascade](#not-in-the-cascade)
- [Adding a tool](#adding-a-tool)

## Extracting into the shared config

Treat edits to your local config as a per-machine working copy. The shared baseline is like `git`'s main branch — when you want a change everywhere, "merge it back upstream" by moving it into the tracked baseline.

## `create_` stub: zsh, git and vim

zsh, git and vim each read one main file, but can include another from it. So the local file is a `create_` stub (`create_dot_zshrc`, `create_dot_gitconfig`, `create_dot_vimrc`): chezmoi writes it once on a fresh machine, with the include line at the top, then never touches it again. Your edits and your tooling's go below the include, so they win.

```sh
# ~/.zshrc — created once, then yours to edit
source ~/.zshrc.root          # tracked baseline
# anything below overrides it
```

```ini
# ~/.gitconfig — created once, then yours to edit
[include]
	path = ~/.gitconfig.root  # tracked baseline
# anything below overrides it
```

### What if I already have a dotfile?

On a fresh machine the stubs are written automatically. If you or your tooling created the file first, `create_` won't touch it, so migrate it by hand, once per machine. Split the existing config line by line:

- **shared across all machines** → move into `~/.<tool>.root` (tracked, via chezmoi).
- **machine-specific, or unsure** → leave it in the everyday dotfile (it overrides the baseline).

Then add the `source`/`[include]` line to the top of the everyday file. You don't have to remember to do this: `run_after_check-overrides.sh` runs (read-only) after every `chezmoi apply` and warns you until the machine is migrated.

## Load order: fish, Ghostty and mise

Some tools already load several config files in a fixed order, so the shared baseline just goes in the slot that loads **first** and the local file stays entirely yours. No `create_` stub, no migration, and no entry in `run_after_check-overrides.sh`: an existing local file already loads after the baseline.

### fish

fish sources every `conf.d/*.fish` before `config.fish`. The `00-` prefix makes the baseline run before any other `conf.d` snippet, so those override it too. Templating and per-OS branches go in the baseline's source file (`dot_config/fish/conf.d/00-root.fish.tmpl`), same as `dot_zshrc.root.tmpl`.

Aliases are per shell: zsh sources `~/.config/zsh/aliases.zsh`; fish defines `ls` in `00-root.fish`. Git abbreviations (`g` + the gitconfig alias name, e.g. `gd` → `git diff`) are shared: both shells' files are generated from `.chezmoidata/abbr.yaml`, as `conf.d/10-git-abbr.fish` for fish and `~/.config/zsh/abbr.zsh` for zsh (via the zsh-abbr plugin). Git aliases in `~/.gitconfig.root` work in both. Installers that append to `~/.zshrc` don't know about fish, so port those lines into `config.fish` by hand (use `fish_add_path -g`, not plain `fish_add_path`, which persists to `fish_variables` instead of the file).

fish runs inside Ghostty only (`command = /opt/homebrew/bin/fish` in Ghostty's *local* config, while fish is still an experiment); the login shell stays zsh.

### Ghostty

Ghostty loads its XDG config before the macOS one. Its `config-file =` include can't be used for a stub instead: included files are processed at the *end* of the including file, so the includer can't override them.

### mise

mise loads `~/.config/mise/config.local.toml` after `config.toml`, so the local file wins. One catch: `mise use -g` writes to `config.toml`, the tracked baseline, so a tool added that way shows up in `chezmoi diff`. Either keep it (it's now shared) or move it into `config.local.toml`.

## Not in the cascade

starship (`~/.config/starship.toml`), Oh My Posh (`~/.config/ohmyposh/prompt.toml`) and Karabiner each read a single config file, so chezmoi tracks the whole file. A local edit to one shows up in `chezmoi diff`, and the next `chezmoi apply` overwrites it.

## Adding a tool

To bring another tool into the cascade, see the [`add-tool-to-cascade` skill](../.claude/skills/add-tool-to-cascade/SKILL.md).

There's deliberately no generic script driving this: each tool's mechanism is one or two explicit files, which is simpler and lower-risk than a table-and-loop engine.
