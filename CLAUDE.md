# Dotfiles repo (chezmoi source)

This is the chezmoi source directory. Files here are blueprints: `dot_*`, `*.tmpl`, `create_*`, `run_*` render into `$HOME` on `chezmoi apply`. Edit the source here, never the rendered file in `$HOME`.

## Read first

- `docs/shared-and-local-configs.md`: every tool loads a tracked baseline first and the machine's own (untracked) dotfile after it. Don't break that split.
- `docs/shells.md`: zsh/fish layout, abbreviations, ls colors.
- `docs/maintaining.md`: setup scripts, templates, `.chezmoidata`, `.chezmoitemplates`, `.chezmoiremove`, chezmoi commands.

## Rules

- Abbreviations (zsh and fish) are generated from `.chezmoidata/abbr.yaml`. Edit that, not `10-abbr.fish.tmpl` or `abbr.zsh.tmpl`.
- Check a template with `chezmoi execute-template < file.tmpl` and preview with `chezmoi diff` before applying. Apply only the targets you changed (`chezmoi apply ~/.config/...`): a full apply also runs the `run_*` scripts.
- Renaming or removing a deployed file needs its old target path in `.chezmoiremove`.
- zsh is the login shell and the one scripts run in; fish is optional, started by Ghostty. Shell changes usually need both.
- The README is a short overview for a future reader. Put how-it-works and maintenance detail in `docs/`, and keep docs in step with changes.
- To bring a new tool under chezmoi, use the `add-tool-to-cascade` skill.
