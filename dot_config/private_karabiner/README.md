**Karabiner-Elements** — `brew install --cask karabiner-elements`, then `chezmoi apply`. Scoped to the Keychron K6 only (the built-in keyboard keeps media keys on its F-row): F1–F12 pass through as real F-keys, so the K6's Fn2 layer works. The K6 identifies as an Apple keyboard, so without this macOS turns its F-keys into media keys. Also swaps Cmd ↔ Option on the K6 (it sends them in the opposite positions).

Don't also swap the K6's modifiers in System Settings → Keyboard → Modifier Keys: Karabiner's virtual keyboard reports the same Apple device ID as the K6, so a macOS swap lands on Karabiner's output too and cancels this one out.

Karabiner rewrites `karabiner.json` when you change settings in its UI — re-ingest with `chezmoi add ~/.config/karabiner/karabiner.json`.
