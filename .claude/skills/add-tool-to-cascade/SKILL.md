---
name: add-tool-to-cascade
description: Bring a tool's config into this chezmoi repo's shared-then-local cascade, where a tracked baseline loads first and the machine's own dotfile overrides it. Use when the user wants to manage a new tool's dotfile (tmux, vim, a terminal, a shell…) with chezmoi, or asks to add a tool to the `.root` pattern.
---

# Add a tool to the cascade

The design is in `docs/shared-and-local-configs.md`; read it first. The rule: the shared baseline (tracked by chezmoi) loads **first**, and the everyday dotfile (never tracked, owned by the user and their tooling) loads **after** it and wins.

## 1. Pick the mechanism

Find out how the tool loads its config, from its docs or `man` page, not from memory.

- **It loads several files in a fixed order** (like fish's `conf.d/*.fish` before `config.fish`, or Ghostty's XDG config before the macOS one): use **load order**, section 2a.
- **It can include another file from its main config** (`source`, `[include]`, `source-file`…), and later values override earlier ones: use **a stub**, section 2b.
- **Neither**: stop and tell the user. Don't track the everyday file directly, not even with a `~/.<x>.local` sourced at its end: every machine's file should be its own, and chezmoi would fight any edit tooling makes.

Check that the include is processed **where it appears**, not deferred. Ghostty's `config-file =` is processed at the end of the including file, so the includer can't override it, and Ghostty uses load order instead.

## 2a. Load order

1. Put the baseline in the slot that loads first, e.g. `dot_config/<tool>/<file>`. Add `.tmpl` if it needs templating or per-OS branches. Start it with a comment naming its source file and saying which local file overrides it (see `dot_config/fish/conf.d/00-root.fish.tmpl`).
2. Don't create a stub, a migration, or an entry in `run_after_check-overrides.sh`: an existing everyday file already loads after the baseline.

## 2b. Stub

1. **`dot_<x>.root`**: move the shared config here (add `.tmpl` if needed).
2. **`create_dot_<x>`**: the stub chezmoi writes once on a fresh machine and never touches again. It pulls in the baseline at the **top**, using the tool's own syntax, with a comment explaining why (see `create_dot_zshrc`):
   - zsh: `source ~/.zshrc.root`
   - git: `[include]` / `path = ~/.gitconfig.root`
   - tmux: `source-file ~/.tmux.conf.root`
   - vim: `source ~/.vimrc.root`
3. **`run_after_check-overrides.sh`**: add a `check` line, so machines whose file already existed get warned until they're migrated:
   ```sh
   check "$HOME/.<x>" '.<x>.root' '<include line>'
   ```
4. **This machine**: if `~/.<x>` already exists, `create_` won't write it. Don't migrate it yourself: which lines are shared and which are machine-specific is the user's call. Show them the existing file and ask, or leave it to the check script's warning.

## 3. Wire it up

- If the tool needs installing on macOS, add it to `Brewfile`.
- If its config should only deploy where the app is installed (opt-in), gate it in `.chezmoiignore`, like Karabiner.
- Add a row for the tool to the Contents table in `docs/shared-and-local-configs.md`, linking to the section for its mechanism.

## 4. Verify

```sh
chezmoi diff                 # only the files you meant to change
chezmoi apply --dry-run -v
```

Then confirm the tool actually loads the baseline first and the local file second, e.g. set the same option in both and check that the local value wins. Report what you checked.
