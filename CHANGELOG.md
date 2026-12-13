# Changelog

## 0.1.0 (2026-12-12)

First version.

- `pane-colors apply`, `set` and `reset`: recolor the Ghostty pane a Claude Code or Codex session runs in, from chat or by hand. The pane is found from the calling process, never from window focus.
- Any theme that ships with Ghostty by name, with overrides for background, text, cursor and palette slots.
- **Pane colors**, a Claude Code theme that makes Claude's own interface colors part of the look.
- 39 popular dark looks tuned by hand for Claude Code; default rules for every other theme.
- `pane-colors tune`: change any look live in the pane with the arrow keys and save it. `--codex` tunes a separate version of a look for Codex.
- `pane-colors example`: the agent prints every kind of text it draws, so looks can be compared in place.
- `pane-colors info`: which look a pane is wearing, what was changed on top of it, and what follows it.
- `docs/index.html`: every look as Claude Code and Codex draw it.

Known limits: macOS and Ghostty only; no hand-tuned light looks; in Codex the input box and diff fills cannot be tuned separately.
