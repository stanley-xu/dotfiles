# Shells

zsh is the login shell and the one scripts and Claude Code run in. fish is optional: Ghostty starts it (`command = /opt/homebrew/bin/fish` in Ghostty's *local* config) while it's still an experiment.

## Where things live

| | zsh | fish |
|---|---|---|
| Shared baseline | `~/.zshrc.root` → `~/.config/zsh/main.zsh` | `~/.config/fish/conf.d/00-root.fish` |
| Aliases and env | `~/.config/zsh/aliases.zsh` | `00-root.fish` |
| Abbreviations | `~/.config/zsh/abbr.zsh` (generated) | `conf.d/10-abbr.fish` (generated) |
| Plugins and tools | `~/.config/zsh/install-tools.zsh` | built in, plus `00-root.fish` |
| Local overrides | `~/.zshrc` | `~/.config/fish/config.fish` |

`install-tools.zsh` installs anything missing (fzf, zinit, zoxide, mise) and activates it, so a deleted tool comes back on the next shell with no `chezmoi apply`. zinit loads the plugins: syntax highlighting, completions, autosuggestions, fzf-tab and zsh-abbr. fish has the first four built in.

Git aliases in `~/.gitconfig.root` work in both shells.

## Abbreviations

Abbreviations expand in place when you press space or enter, so the screen and history show the real command. They only expand as the first word, and ctrl-space inserts a plain space to skip expanding once. fish has them built in; zsh gets them from the zsh-abbr plugin.

Both shells' files are generated from one list, `.chezmoidata/abbr.yaml`. Edit only that file, then `chezmoi apply` and open a new shell (or `exec zsh`).

- **Plain abbreviations** (`abbr`): a name and its expansion, grouped in sections. A `%` marks where the cursor lands, as in `gcm`. Don't use `'` inside an expansion.
- **Flag abbreviations** (`flagAbbr`): a name, a command and one-letter flags. Every order and combination of the flags is generated, so with `l` and `a` you get `l`, `ll`, `la`, `lla` and `lal`. Adding a flag is one line. Keep it to about 4 flags: n flags make 5, 16, 65, 326… names.

`chezmoi apply` stops with an error if a generated name clashes with another abbreviation, or if a flag key is longer than one letter. The combinations are built in `.chezmoitemplates/flag-abbrs`; the two shell templates only format its output.

Git abbreviations are `g` + the matching git alias, so `gd` and `git d` mean the same thing.

Typed on its own, an abbreviation is coloured like a valid command. fish does this itself. In zsh, `abbr.zsh` adds zsh-syntax-highlighting's `regexp` highlighter, built from the loaded abbreviations, because otherwise names like `gst` show in red as unknown commands.

## ls colors

The `l` abbreviations use plain `ls --color=auto`, which colors in a terminal and keeps pipes clean on both macOS and Linux. On macOS, `CLICOLOR=1` is set so the built-in `ls` colors in that mode (and when you type a bare `ls`).

zsh sets `LS_COLORS` from `gdircolors` (coreutils, macOS) or `dircolors` (Linux) for colored completions. macOS `ls` uses its own colors, so the two don't match exactly.

## Porting setup between shells

Installers that append to `~/.zshrc` don't know about fish, so port those lines to `config.fish` by hand. Use `fish_add_path -g`: plain `fish_add_path` saves to `fish_variables` instead of the file.
